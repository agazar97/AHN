#!/usr/bin/env python3
"""AHN-8 USB-UART debugger with F09.8.3 warm reset and MMU inspection."""
import argparse
import binascii
import time

SYNC = b"\x55\xaa"
VERSION = 1

def encode(command, sequence, payload=b""):
    if not (0 <= command <= 127 and 0 <= sequence <= 255 and len(payload) <= 256):
        raise ValueError("invalid request")
    data = bytes((VERSION, command, sequence)) + len(payload).to_bytes(2, "little") + payload
    return SYNC + data + binascii.crc_hqx(data, 0xffff).to_bytes(2, "little")

def response(port, command, sequence, timeout=1.0):
    """Read fragmented frames with resynchronization and CRC/sequence checks."""
    deadline = time.monotonic() + timeout
    buffer = bytearray()
    while time.monotonic() < deadline:
        buffer.extend(port.read(1))
        start = buffer.find(SYNC)
        if start < 0:
            buffer[:] = buffer[-1:] if buffer[-1:] == SYNC[:1] else b""
            continue
        del buffer[:start]
        if len(buffer) < 7:
            continue
        size = int.from_bytes(buffer[5:7], "little")
        if buffer[2] != VERSION or not (1 <= size <= 256):
            del buffer[0]
            continue
        total = 9 + size
        if len(buffer) < total:
            continue
        data = bytes(buffer[2:total-2])
        if binascii.crc_hqx(data, 0xffff) != int.from_bytes(buffer[total-2:total], "little"):
            del buffer[0]
            continue
        del buffer[:total]
        if data[1] == (command | 128) and data[2] == sequence:
            if data[5]:
                raise RuntimeError(f"FPGA returned status {data[5]}")
            return data[6:]
    raise TimeoutError("No matching CRC-valid AHN-8 reply")

def query(port, command, seq, payload=b"", *, attempts=3):
    if command in (0x05, 0x0F, 0x10):
        attempts = 1  # destructive request: never automatically replay
    for attempt in range(attempts):
        time.sleep(0.002)  # allow the FPGA to finish the final stop bit
        port.reset_input_buffer()
        port.write(encode(command, seq, payload))
        port.flush()
        try:
            return response(port, command, seq)
        except TimeoutError:
            if attempt == attempts - 1:
                raise
            time.sleep(0.15)

def identify(data):
    if len(data) != 9 or data[:4] != b"AHN8":
        raise RuntimeError(f"Unexpected INFO payload: {data.hex()}")
    major, minor, patch, caps, banks = data[4:]
    return f"AHN-8 F{major:02d}.{minor}.{patch} | protocol 1 | {banks} banks | capabilities 0x{caps:02X}"

def show_status(data):
    if len(data) != 1:
        raise RuntimeError(f"Unexpected STATUS payload: {data.hex()}")
    v = data[0]
    mode = ("run", "guest HALT", "illegal", "reserved")[(v >> 4) & 3]
    return (f"Memory initialized={bool(v & 1)} | fault={bool(v & 2)} | "
            f"guest reset={bool(v & 4)} | SD ready={bool(v & 8)} | CPU mode={mode} | "
            f"debug hold requested={bool(v & 64)} | debug halted={bool(v & 128)}")

def set_execution(port, halt, seq, timeout=5.0, allow_breakpoint=False):
    """Set desired hold state; verify it with STATUS, not merely command ACK."""
    if query(port, 2 if halt else 3, seq):
        raise RuntimeError("Unexpected execution-control reply payload")
    deadline = time.monotonic() + timeout
    while True:
        seq = (seq + 1) & 255
        data = query(port, 11, seq)
        if len(data) != 1:
            raise RuntimeError("Invalid execution STATUS payload")
        flags = data[0]
        if halt and flags & 0xC0 == 0xC0:
            return data, seq
        if not halt and not flags & 0xC0:
            return data, seq
        # A nearby armed breakpoint can stop the CPU before the first
        # STATUS poll. This is a successful resume followed by a stop.
        if not halt and allow_breakpoint and flags & 0xC0 == 0xC0:
            seq = (seq + 1) & 255
            if breakpoint_status(port, seq)["hit"]:
                return data, seq
        if halt and flags & 2:
            raise RuntimeError("HALT requested, but memory/core fault prevents confirmation; request remains latched")
        if time.monotonic() >= deadline:
            raise TimeoutError("Execution control not confirmed; inspect status or explicitly resume")
        time.sleep(0.05)

def step_status(port, seq):
    data = query(port, 0x0C, seq)
    if len(data) != 2 or data[1] > 3:
        raise RuntimeError("Invalid STEP status")
    return data[0], data[1]

def single_step(port, seq, timeout=5.0):
    """Use a server-supplied token. Retries reuse it, never a new token."""
    token, result = step_status(port, seq)
    if result == 1:
        raise RuntimeError("Previous STEP still in progress")
    try:
        if query(port, 4, token):
            raise RuntimeError("Unexpected STEP ACK payload")
    except TimeoutError as e:
        raise TimeoutError("STEP acknowledgement uncertain; use --step-status before another STEP") from e
    deadline = time.monotonic() + timeout
    while True:
        seq = (seq + 1) & 255
        next_token, result = step_status(port, seq)
        if next_token != (token + 1) & 255:
            raise RuntimeError("STEP token changed unexpectedly; inspect status (reset or another client)")
        if result == 3:
            raise RuntimeError("STEP aborted by reset/fault or unavailable boundary; token consumed")
        if result == 2:
            seq = (seq + 1) & 255
            data = query(port, 11, seq)
            if len(data) != 1 or data[0] & 0xC0 != 0xC0:
                raise RuntimeError("STEP ended, but CPU halt no longer confirmed; inspect status")
            return data, seq
        if time.monotonic() >= deadline:
            raise TimeoutError("STEP not confirmed; inspect --step-status, do not blindly step again")
        time.sleep(0.05)

def decode_registers(data):
    if len(data) != 14:
        raise RuntimeError("Unexpected READ_REGS payload length")
    if data[13] != 1:
        raise RuntimeError("Register read invalidated by loss of halt; halt again and retry")
    if data[12] & 0x80:
        raise RuntimeError("Unexpected reserved register flag bit")
    return {"r": list(data[:8]), "pc": int.from_bytes(data[8:10], "little"),
            "sp": int.from_bytes(data[10:12], "little"),
            "flags": data[12] & 31, "mode": (data[12] >> 5) & 3}

def show_registers(data):
    r = decode_registers(data)
    flags = " ".join(f"{n}={int(bool(r['flags'] & (1 << i)))}" for i,n in enumerate("ZCNVI"))
    mode = ("run", "guest HALT", "illegal", "reserved")[r["mode"]]
    return (" ".join(f"R{i}={v:02X}" for i,v in enumerate(r["r"])) +
            f" | PC={r['pc']:04X} SP={r['sp']:04X} | {flags} | mode={mode}")

def memory_range(address, count):
    if not (0 <= address < 0x800000 and 1 <= count <= 4096 and address + count <= 0x800000):
        raise ValueError("Physical PSRAM range must be within 0x000000..0x7FFFFF, count 1..4096")

def read_memory_byte(port, address, seq):
    memory_range(address, 1)
    data = query(port, 0x0E, seq, address.to_bytes(3, "little"))
    if len(data) != 1:
        raise RuntimeError("Unexpected READ_MEM payload length")
    return data[0]

def write_memory_byte(port, address, value, seq):
    """Send exactly one WRITE_MEM and separately verify with READ_MEM."""
    memory_range(address, 1)
    if not 0 <= value <= 255:
        raise ValueError("Write value must be one byte (0x00..0xFF)")
    try:
        data = query(port, 0x0F, seq, address.to_bytes(3, "little") + bytes((value,)), attempts=1)
    except (OSError, RuntimeError, TimeoutError) as e:
        raise RuntimeError(f"WRITE_MEM outcome may be uncertain ({e}); inspect while halted, no write retry sent") from e
    if data:
        raise RuntimeError("Unexpected WRITE_MEM reply payload; outcome uncertain, do not blindly retry")
    try:
        actual = read_memory_byte(port, address, (seq + 1) & 255)
    except (OSError, RuntimeError, TimeoutError) as e:
        raise RuntimeError(f"WRITE_MEM acknowledged but read-back failed ({e}); no write retry sent") from e
    if actual != value:
        raise RuntimeError(f"WRITE_MEM acknowledged but read-back is {actual:02X}, expected {value:02X}; no write retry sent")
    return actual

REGISTER_NAMES = tuple(f"R{i}" for i in range(8)) + ("PC", "SP", "FLAGS")

def register_write_args(name, value):
    name = name.upper()
    if name not in REGISTER_NAMES:
        raise ValueError("Register must be R0..R7, PC, SP or FLAGS")
    index = REGISTER_NAMES.index(name)
    maximum = 255 if index < 8 else 31 if index == 10 else 65535
    if not 0 <= value <= maximum:
        raise ValueError(f"{name} value must be 0..0x{maximum:X}")
    return index

def write_register(port, name, value, seq):
    """Send exactly one WRITE_REG; verify with a coherent READ_REGS response."""
    index = register_write_args(name, value)
    try:
        data = query(port, 0x10, seq, value.to_bytes(2, "little") + bytes((index,)), attempts=1)
    except (OSError, RuntimeError, TimeoutError) as e:
        raise RuntimeError(f"WRITE_REG outcome may be uncertain ({e}); inspect while halted, no write retry sent") from e
    if data:
        raise RuntimeError("Unexpected WRITE_REG reply payload; outcome uncertain, do not blindly retry")
    try:
        snapshot = decode_registers(query(port, 0x0D, (seq + 1) & 255))
        actual = snapshot["r"][index] if index < 8 else snapshot[name.lower()]
    except (OSError, RuntimeError, TimeoutError) as e:
        raise RuntimeError(f"WRITE_REG acknowledged but read-back failed ({e}); no write retry sent") from e
    if actual != value:
        raise RuntimeError(f"WRITE_REG acknowledged but read-back is {actual:X}, expected {value:X}; no write retry sent")
    return actual

def supports_breakpoint(info):
    return len(info) == 9 and info[:4] == b"AHN8" and tuple(info[4:7]) >= (9, 8, 2)

def breakpoint_status(port, seq):
    data = query(port, 0x11, seq)
    if len(data) != 3 or data[0] not in (0, 1, 2):
        raise RuntimeError("Invalid breakpoint status")
    return {"address": int.from_bytes(data[1:], "little"),
            "armed": bool(data[0] & 1), "hit": bool(data[0] & 2)}

def configure_breakpoint(port, address, armed, seq):
    if not 0 <= address <= 65535:
        raise ValueError("Logical PC breakpoint must be 0..0xFFFF")
    # Configuration is idempotent while the CPU is explicitly halted.
    if query(port, 0x0A, seq, bytes((int(armed),)) + address.to_bytes(2, "little")):
        raise RuntimeError("Unexpected breakpoint configuration ACK")
    actual = breakpoint_status(port, (seq + 1) & 255)
    if actual != {"address": address, "armed": armed, "hit": False}:
        raise RuntimeError("Breakpoint read-back differs; inspect debugger state")
    return actual

def show_breakpoint(state):
    return f"PC breakpoint 0x{state['address']:04X} | {'HIT (disarmed)' if state['hit'] else 'armed' if state['armed'] else 'disabled'}"

RESET_PHASES = ("none/aborted", "accepted/draining", "reset/restarting", "completed")

def supports_reset_mmu(info):
    return len(info) == 9 and info[:4] == b"AHN8" and tuple(info[4:7]) >= (9, 8, 3)

def read_mmu(port, seq):
    data = query(port, 0x12, seq)
    if len(data) != 2 or data[1] & 0xF8:
        raise RuntimeError("Invalid READ_MMU payload")
    return {"bank": data[0], "overlay": bool(data[1] & 1), "reset_phase": data[1] >> 1}

def show_mmu(state):
    return (f"MMU bank=0x{state['bank']:02X} | overlay={'ON' if state['overlay'] else 'OFF'}"
            f" | last remote reset={RESET_PHASES[state['reset_phase']]}")

def warm_reset(port, seq, timeout=5.0):
    """Issue one reset; observe completion without ever replaying it."""
    try:
        if query(port, 0x05, seq, b"\x00", attempts=1):
            raise RuntimeError("Unexpected RESET ACK")
    except (OSError, RuntimeError, TimeoutError) as e:
        raise RuntimeError(f"RESET not confirmed ({e}); inspect --mmu and STATUS; no retry sent") from e
    deadline = time.monotonic() + timeout
    while True:
        seq = (seq + 1) & 255
        state = read_mmu(port, seq)
        if state["reset_phase"] == 0:
            raise RuntimeError("Remote reset aborted; inspect status, do not blindly retry")
        if state["reset_phase"] == 3:
            seq = (seq + 1) & 255
            status = query(port, 11, seq)
            if len(status) != 1 or status[0] & 0xC7 != 0xC1 or state["bank"] or state["overlay"]:
                raise RuntimeError("Reset reported complete but reset-state MMU/healthy halt not confirmed")
            return state, seq
        if time.monotonic() >= deadline:
            raise TimeoutError("Reset still pending; inspect --mmu and STATUS; no retry sent")
        time.sleep(0.05)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--list", action="store_true", help="list COM/serial ports")
    parser.add_argument("--port", help="COM port, e.g. COM5")
    parser.add_argument("--watch", action="store_true", help="poll status once per second")
    actions = parser.add_mutually_exclusive_group()
    actions.add_argument("--halt", action="store_true", help="request and confirm a CPU boundary halt")
    actions.add_argument("--resume", action="store_true", help="clear debug hold; guest HALT/fault is unaffected")
    actions.add_argument("--step", action="store_true", help="execute one boundary operation while debug-halted")
    actions.add_argument("--step-status", action="store_true", help="read next step token and previous result without executing")
    actions.add_argument("--regs", action="store_true", help="read coherent CPU registers while debugger-halted")
    actions.add_argument("--mem", type=lambda s: int(s, 0), metavar="ADDRESS",
                         help="read physical PSRAM at ADDRESS (e.g. 0x010000); requires confirmed halt")
    actions.add_argument("--write", nargs=2, type=lambda s: int(s, 0), metavar=("ADDRESS", "VALUE"),
                         help="write one physical PSRAM byte and verify it; requires explicit confirmed halt")
    actions.add_argument("--set-reg", nargs=2, metavar=("REGISTER", "VALUE"),
                         help="set R0..R7, PC, SP or FLAGS and verify; requires explicit confirmed halt")
    actions.add_argument("--breakpoint", type=lambda s: int(s, 0), metavar="PC",
                         help="arm one-shot logical-PC breakpoint while debugger-halted")
    actions.add_argument("--clear-breakpoint", action="store_true", help="clear breakpoint while debugger-halted")
    actions.add_argument("--break-status", action="store_true", help="inspect breakpoint address/armed/hit state")
    actions.add_argument("--warm-reset", action="store_true", help="warm reset after explicit halt; flush/unmount storage first; stays halted")
    actions.add_argument("--mmu", action="store_true", help="inspect current MMU bank, overlay and last remote reset state")
    parser.add_argument("--count", type=int, default=16, help="byte count for --mem (default 16)")
    args = parser.parse_args()
    if args.warm_reset and args.watch:
        parser.error("--warm-reset does not support --watch")
    if args.mem is not None:
        if args.watch:
            parser.error("--mem does not support --watch")
        try:
            memory_range(args.mem, args.count)
        except ValueError as e:
            parser.error(str(e))
    if args.write is not None:
        if args.watch:
            parser.error("--write does not support --watch")
        try:
            memory_range(args.write[0], 1)
            if not 0 <= args.write[1] <= 255:
                raise ValueError("Write value must be one byte (0x00..0xFF)")
        except ValueError as e:
            parser.error(str(e))
    if args.set_reg is not None:
        if args.watch:
            parser.error("--set-reg does not support --watch")
        try:
            name, raw = args.set_reg
            reg_value = int(raw, 0)
            register_write_args(name, reg_value)
        except ValueError as e:
            parser.error(str(e))
    if args.breakpoint is not None and not 0 <= args.breakpoint <= 65535:
        parser.error("Breakpoint must be a logical PC in 0x0000..0xFFFF")
    if args.watch and (args.breakpoint is not None or args.clear_breakpoint):
        parser.error("Use --break-status --watch instead of watching configuration")
    try:
        import serial
        from serial.tools import list_ports
    except ImportError:
        parser.exit(1, "Install pyserial with python -m pip install pyserial\n")
    if args.list:
        for p in list_ports.comports():
            print(p.device, p.description, p.hwid)
        return
    if not args.port:
        parser.error("--port is required unless --list is specified")
    try:
        with serial.Serial(args.port, 115200, timeout=0.05, write_timeout=1,
                           bytesize=8, parity="N", stopbits=1,
                           rtscts=False, dsrdtr=False, xonxoff=False) as port:
            # One request at a time; allow the previous client/parser to time out.
            time.sleep(0.15)
            info = query(port, 1, 0)
            print(identify(info))
            seq = 1
            if args.warm_reset or args.mmu:
                if not supports_reset_mmu(info):
                    raise RuntimeError("This FPGA does not advertise F09.8.3 warm reset/MMU support")
                if args.warm_reset:
                    status = query(port, 11, seq)
                    if len(status) != 1 or status[0] & 0xC7 != 0xC1:
                        raise RuntimeError("Warm reset requires confirmed healthy debugger halt; flush/unmount storage and use --halt first")
                    state, seq = warm_reset(port, (seq + 1) & 255)
                    print("Warm reset completed; CPU remains held. Use --resume to boot.")
                    print(show_mmu(state), flush=True)
                    return
                while True:
                    print(show_mmu(read_mmu(port, seq)), flush=True)
                    if not args.watch:
                        return
                    seq = (seq + 1) & 255
                    time.sleep(1)
            if args.breakpoint is not None or args.clear_breakpoint or args.break_status:
                if not supports_breakpoint(info):
                    raise RuntimeError("This FPGA does not advertise F09.8.2 breakpoint support")
                if args.break_status:
                    while True:
                        print(show_breakpoint(breakpoint_status(port, seq)), flush=True)
                        if not args.watch:
                            return
                        seq = (seq + 1) & 255
                        time.sleep(1)
                status = query(port, 11, seq)
                if len(status) != 1 or status[0] & 0xC7 != 0xC1:
                    raise RuntimeError("Breakpoint configuration requires confirmed healthy debugger halt; use --halt first")
                state = configure_breakpoint(port, args.breakpoint if args.breakpoint is not None else 0,
                                             not args.clear_breakpoint, (seq + 1) & 255)
                print(show_breakpoint(state), flush=True)
                return
            if args.set_reg is not None:
                if not info[7] & 128:
                    raise RuntimeError("This FPGA does not advertise WRITE_REG")
                status = query(port, 11, seq)
                if len(status) != 1 or status[0] & 0xC7 != 0xC1:
                    raise RuntimeError("WRITE_REG requires initialized, healthy PSRAM and confirmed debugger halt; use --halt first")
                actual = write_register(port, name, reg_value, (seq + 1) & 255)
                print(f"{name.upper()}=0x{actual:X} (write acknowledged, read-back verified)", flush=True)
                return
            if args.write is not None:
                if not info[7] & 64:
                    raise RuntimeError("This FPGA does not advertise WRITE_MEM")
                status = query(port, 11, seq)
                if len(status) != 1 or status[0] & 0xC7 != 0xC1:
                    raise RuntimeError("WRITE_MEM requires initialized, healthy PSRAM and confirmed debugger halt; use --halt first")
                address, value = args.write
                actual = write_memory_byte(port, address, value, (seq + 1) & 255)
                print(f"{address:06X}: {actual:02X} (write acknowledged, read-back verified)", flush=True)
                return
            if args.mem is not None:
                if not info[7] & 32:
                    raise RuntimeError("This FPGA does not advertise READ_MEM")
                for offset in range(0, args.count, 16):
                    addr = args.mem + offset
                    values = []
                    for i in range(min(16, args.count - offset)):
                        values.append(read_memory_byte(port, addr + i, seq))
                        seq = (seq + 1) & 255
                    print(f"{addr:06X}: " + " ".join(f"{v:02X}" for v in values), flush=True)
                return
            if args.regs:
                if not info[7] & 16:
                    raise RuntimeError("This FPGA does not advertise READ_REGS")
                while True:
                    print(show_registers(query(port, 0x0D, seq)), flush=True)
                    if not args.watch:
                        return
                    time.sleep(1)
                    seq = (seq + 1) & 255
            if args.step or args.step_status:
                if not info[7] & 8:
                    raise RuntimeError("This FPGA does not advertise STEP")
                if args.step:
                    data, seq = single_step(port, seq)
                    print("STEP boundary confirmed")
                    print(show_status(data), flush=True)
                else:
                    token, result = step_status(port, seq)
                    print(f"Next STEP token={token} | last result={('none','running','complete','aborted')[result]}")
                if not args.watch:
                    return
                seq = (seq + 1) & 255
            if args.halt or args.resume:
                if not info[7] & 4:
                    raise RuntimeError("This FPGA does not advertise execution control")
                allow_breakpoint = False
                if args.resume and supports_breakpoint(info):
                    allow_breakpoint = breakpoint_status(port, seq)["armed"]
                    seq = (seq + 1) & 255
                data, seq = set_execution(port, args.halt, seq, allow_breakpoint=allow_breakpoint)
                print("DEBUG HALT confirmed" if args.halt else
                      "DEBUG resumed and breakpoint reached" if data[0] & 0xC0 == 0xC0 else "DEBUG hold released")
                print(show_status(data), flush=True)
                if not args.watch:
                    return
                seq = (seq + 1) & 255
            while True:
                print(show_status(query(port, 11, seq)), flush=True)
                if not args.watch:
                    break
                time.sleep(1)
                seq = (seq + 1) & 255
    except KeyboardInterrupt:
        pass
    except (OSError, RuntimeError, TimeoutError, serial.SerialException) as e:
        parser.exit(1, f"{e}\n")

if __name__ == "__main__":
    main()
