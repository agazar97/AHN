# F09.1.0 USB-UART monitor protocol 1

27 MHz fabric, 115200 baud 8N1, no hardware or software flow control.
FPGA TX P17, RX P18, separate from the Pico input UART.

Frame: 55 AA | 01 | command | sequence | length L H | payload | CRC L H.
All numbers in this frame description are hexadecimal bytes. Length and CRC
are unsigned little-endian. CRC16-CCITT-FALSE (poly 1021, initial FFFF,
nonreflected, xorout 0000) covers version through last payload byte. Standard
check vector ASCII 123456789 gives 29B1. Sync is excluded. Request command bit
7 must be zero; responses echo sequence and command OR 80. The first reply
payload byte is status.

Requests must have zero payload length. Invalid CRC is silently discarded.
Wrong direction frames are ignored, and nonzero length or wrong protocol
version discards until about 100–101 ms of idle-high interbyte gap; allow
150 ms before retrying. Partial frame and framing-error treatment is unchanged.
One outstanding request only. Leave at least one byte time after the last
response stop bit before sending another request. No unsolicited messages.

| Command | Reply payload (including status) |
| --- | --- |
| 01 INFO | 00 41 48 4E 38 09 01 00 07 80 |
| 02 HALT | 00 |
| 03 RESUME | 00 |
| 0B STATUS | 00 flags |
| other | 06 |

INFO magic ASCII AHN8, build major/minor/patch unsigned bytes, capabilities
byte (bit0 INFO, bit1 STATUS, bit2 execution-control, other bits zero), bank
count unsigned byte (128 decimal). The memory capacity is not inferred solely
from bank count. The protocol version remains 1; old clients retain INFO and
STATUS framing and the definitions of status bits 0 through 5.

STATUS bits:
- Bit 0: memory/core initialized.
- Bit 1: core MMU or CDC fault.
- Bit 2: guest warm reset active.
- Bit 3: SD controller ready.
- Bits 5:4: CPU architectural mode, 0 run, 1 guest HALT, 2 illegal, 3 reserved.
- Bit 6: debugger hold requested (latched).
- Bit 7: debugger hold confirmed at instruction boundary while initialized,
  no core fault and no active guest or system reset.

## Execution control

HALT and RESUME are absolute level setters, with no request payload.
The change is applied only after a valid CRC and final UART stop bit.
A successful command response acknowledges the desired level, not completion.
Poll STATUS until bits 7:6 are both one (HALT), or both zero (RESUME).
A pending halt (bit 6 set, bit 7 clear) means the CPU has not yet reached
an available boundary, e.g. because of startup, outstanding memory transfer,
fault or reset. Fault prevents confirmation; there is no forced abort.

At the boundary the CPU stops before dispatching the next instruction or
interrupt. Already-started instructions and interrupt-entry sequences finish;
no outstanding transaction is cancelled. CPU PC/SP/registers/flags and
retirement are stable after halt. Peripheral time, DMA/VDP, SD, input, audio
and UART continue. Interrupts raised while paused are handled according to the
existing PIC/NMI pending semantics after release; repeated events may coalesce.
RESUME only clears debugger hold, so it does not wake the guest HALT instruction
by itself, clear illegal mode or repair a memory fault.

Cold system reset clears the requested level and parser. Button warm reset
is independent, and preserves the requested level: a halted guest restarts
through its reset vector and stops at the first available boundary before its
first instruction after reset. A button or fault can invalidate a previously
confirmed halt; query STATUS again if synchronization matters.

INFO, STATUS and absolute HALT/RESUME are idempotent for immediate retries of
the same request, including lost acknowledgements. STATUS reflects the current
state and is sampled at validated request completion. No persistent replay
cache exists; delayed commands replayed after an opposite command can change the
hold level. Use a single exclusive client and one outstanding request. This
trusted local USB-UART link is not authenticated. Non-idempotent operations
(single-step, writes, reset) require explicit duplicate handling before they
are implemented. No STEP, register edits, MMIO or memory access yet.

The CLI supports --port COMx --halt and --port COMx --resume. It validates INFO
capability, ACK, then polls STATUS. On timeout it leaves the requested level
unchanged; explicitly resume if needed. No automatic release on disconnect.
