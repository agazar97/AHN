# F09.8.2 — Debug protocol 1 breakpoint extension

Transport and prior command layouts unchanged: BL702 USB-UART
115200 8N1, 55 AA sync, version 01, command, sequence, u16 LE
payload length, payload, CRC16-CCITT-FALSE little endian covering
version through payload. Reply command OR 80, same sequence,
first payload byte status. One client, one outstanding packet.

| Command hex | Request | Success reply payload |
| --- | --- | --- |
| 01 INFO | empty | 00 41 48 4E 38 09 08 02 FF 80 |
| 0A BREAKPOINT | enabled_u8, PC_lo, PC_hi | 00 |
| 11 READ_BREAKPOINT | empty | 00 state PC_lo PC_hi |

Command 0A and payload match the originally reserved architecture
proposal; command 11 is the new read-back extension (previously
unsupported). Enabled exactly 00 (disabled) or 01 (armed); other
values rejected. PC is logical u16, any value 0000..FFFF. Disable
sets address to supplied PC; CLI supplies zero. Set or disable clears
hit. State bits: 0 armed, 1 sticky hit, others 0. Legal state bytes:
00 disabled, 01 armed, 02 hit/disarmed. Read is nondestructive;
state snapshot is captured at command acceptance. Address remains
stable through reply (system reset aborts replies). A hit during a
reply appears in the next query.

BREAKPOINT requires confirmed persistent debug halt, initialized
healthy core and no in-flight STEP or warm-reset quiesce. Invalid
enable -> status 09, denied hold -> 08. CRC/length/direction errors
do not dispatch. No bus transaction or CPU architectural edit.
Config is idempotent while debugger-held; the host checks read-back.

INFO build tuple is now (9,8,2); capability byte FF remains unchanged
(all eight prior capability bits are reserved/used). New CLI recognizes
the breakpoint capability by build tuple >=9.8.2 for AHN-8 protocol 1.
Earlier firmware remains compatible with prior CLI commands. Do not
send 0A/11 to older versions (they return unsupported or reject length).

One-shot is an intentional resource trade-off: hit sets the existing
hold, disarms the comparator, and leaves sticky hit for host inspection.
No automatic re-arm or silent skip. The comparator is masked while
persistently held (including STEP). No bank condition. See candidate
notes for reset and immediate-resume-hit semantics.
