# F09.3.0 USB-UART monitor protocol 1

All previous framing, timing, sequence, status, HALT/RESUME and STEP
semantics are unchanged (see F09_2_0_PROTOCOL.md). The UART remains
115200 baud 8N1 with CRC16-CCITT-FALSE. Request length must be zero.

## New INFO and READ_REGS

| Command | Successful reply payload (including status) |
| --- | --- |
| 01 INFO | 00 41 48 4E 38 09 03 00 1F 80 |
| 0D READ_REGS | 00 R0 R1 R2 R3 R4 R5 R6 R7 PClo PChi SPlo SPhi flags_mode valid |

All byte values above are hexadecimal. INFO capability bit 4 advertises
READ_REGS (0x10). INFO length remains ten. READ_REGS success length is
15 bytes including status. If the CPU is not confirmed debugger-held or
a STEP remains pending, return status 08 with length one (no register data).
READ_REGS is read-only and idempotent for ordered retries. No automatic HALT,
RESUME or STEP is issued; explicitly halt first. Guest HALT and illegal
architectural modes are readable when debugger-held.

Each Rn is an unsigned byte; PC and SP are little-endian 16-bit. flags_mode
bits: 0 Z, 1 C, 2 N, 3 V, 4 I (interrupt enable), 6:5 mode
(0 run, 1 guest HALT, 2 illegal, 3 reserved), 7 reserved zero.
The last payload byte is validity: 01 means the CPU remained debugger-held
through the register data, 00 means the hold was invalidated during reply.
Discard the entire register data on 00 or on a malformed frame/CRC. A
subsequent read following a confirmed halt can succeed normally. This is
not a snapshot of peripheral state or a guarantee that the CPU will remain
held after the response. A warm reset or fault occurring after data capture
can change the CPU before the client receives the packet.

Implementation streams directly from existing architectural registers using
the UART byte selector; no 104-bit snapshot buffer or new BSRAM.
The half-duplex monitor accepts no command while transmitting the reply,
so an in-band RESUME/STEP cannot interleave. A sticky validity bit clears
if debugger halt confirmation drops at any time before the validity byte
is loaded. A warm reset/fault can therefore invalidate a response even if
the CPU is halted again before the final byte. Cold system reset aborts
the entire packet/parser; a partial frame will time out or fail CRC.
Normal interrupt pending updates do not modify the inspected registers.

CLI: --regs (optionally --watch). It requires capability 0x10, checks CRC,
length, reserved bit and validity before displaying. The reported mode is
architectural mode, not the debug halt state. Register writing, memory
access and breakpoints remain future work.
