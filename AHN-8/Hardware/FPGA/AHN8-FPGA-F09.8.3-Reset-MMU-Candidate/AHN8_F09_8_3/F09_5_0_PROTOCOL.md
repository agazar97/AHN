# F09.5.0 — USB-UART debug protocol 1, WRITE_REG

Framing remains 115200 baud 8N1 with CRC16-CCITT-FALSE; prior commands,
lengths and semantics unchanged except INFO version/capabilities.
See F09_4_1_PROTOCOL.md for existing memory and control commands.

| Command (hex) | Request payload | Success reply payload |
| --- | --- | --- |
| 01 INFO | empty | 00 41 48 4E 38 09 05 00 FF 80 |
| 0D READ_REGS | empty | 00 R0..R7 PClo PChi SPlo SPhi flags/mode valid |
| 10 WRITE_REG | value_lo value_hi selector | 00 |

The three payload bytes are ordered value low, value high, selector.
This reuses the existing 24-bit address shift register. Capability bit
7 (0x80) advertises WRITE_REG. All byte values hexadecimal.

| Selector | Register | Valid value |
| --- | --- | --- |
| 00–07 | R0–R7 | 0000–00FF |
| 08 | PC | 0000–FFFF |
| 09 | SP | 0000–FFFF |
| 0A | FLAGS | 0000–001F |

FLAGS bits 0–4 are Z,C,N,V,I respectively. This command changes only
architectural flags, not mode, pending interrupts, internal nesting or
retirement/event state. No mode-clear or wake from guest HALT/illegal
mode is provided. PC/SP have no MMU address validation; host must choose
appropriate values for the test program. An interrupt may be taken on
a subsequent step/resume as dictated by existing interrupt semantics.

Error status 08 indicates halt/reset/fault/step/quiesce qualification
failure before commit; 09 invalid selector or value. Unsupported opcode
status remains 06; malformed length, CRC, framing or direction produces
no dispatch. Range is checked before halt qualification on this command.

Exactly one commit edge occurs before success ACK. Hardware verifies
the hold again on the commit edge; the CPU itself rejects writes outside
BOUND or while it is not held. Cold reset wins. PC/SP update both bytes
on the same edge. An ACK refers to the commit edge, not to the CPU state
at host receipt. A reset/lost reply can make outcome uncertain; inspect
with READ_REGS before deciding what to do. Raw retransmissions are new
writes. There is no token-based deduplication for WRITE_REG.

## CLI example
With Python and pyserial installed and a disposable test program:
```sh
python tools/ahn8_debug.py --port COM5 --halt
python tools/ahn8_debug.py --port COM5 --regs
python tools/ahn8_debug.py --port COM5 --set-reg R3 0xA7
python tools/ahn8_debug.py --port COM5 --set-reg PC 0x8400
python tools/ahn8_debug.py --port COM5 --set-reg SP 0xD000
python tools/ahn8_debug.py --port COM5 --set-reg FLAGS 0x01
python tools/ahn8_debug.py --port COM5 --regs
```

PC and SP values above are illustrative, not arbitrary safe locations
on the real system. Store original state and restore when appropriate.
--set-reg checks INFO and STATUS, sends one WRITE_REG and verifies
a separate READ_REGS. It never silently retries WRITE_REG, auto-halts
or resumes. No --watch for writes. Step or resume explicitly only
after confirming the desired state.
