# F09.4.1 USB-UART debug protocol 1 — WRITE_MEM

Existing framing (115200 baud, 8N1, CRC16-CCITT-FALSE) and commands
INFO, STATUS, HALT/RESUME, STEP, READ_REGS, READ_MEM retain their
semantics. See F09_4_0_PROTOCOL.md and previous protocol documents.
Only INFO version/capabilities and the additional write command change.

| Command (hex) | Request payload | Success reply payload |
| --- | --- | --- |
| 01 INFO | empty | 00 41 48 4E 38 09 04 01 7F 80 |
| 0E READ_MEM | addr_lo addr_mid addr_hi | 00 byte |
| 0F WRITE_MEM | addr_lo addr_mid addr_hi value | 00 |

Capability bit 6 (0x40) advertises WRITE_MEM. The address is a
little-endian physical PSRAM byte address, 0x000000–0x7FFFFF
(inclusive); addr_hi bit 7 must be zero. The data byte can be
0x00–0xFF. WRITE_MEM requires exactly four request payload bytes,
READ_MEM exactly three. CRC includes the entire payload.

An error response has one status byte:
- 08: CPU not confirmed debugger-held, STEP pending, reset/quiesce or
  loss of halt qualification during the memory operation.
- 09: address outside the physical range, grant timeout, or backend
  error (including timeout/fault).

Invalid length, CRC, version or direction does not dispatch. One
request may be outstanding. Success requires an owner-qualified
backend response; backend error takes precedence over halt loss.
The grant timeout is approximately 100–101 ms. An accepted operation
is not canceled if halt qualification drops. Cold reset can abort a
packet or transaction. In particular, an error or missing reply after
grant does NOT prove that a write did not happen. No rollback is
provided, and the same raw request repeated can write again.
Do not automatically retry writes; inspect the address first.

The byte write uses the existing masked burst and coherence paths;
it does not alter neighboring bytes. This does not address CPU
logical RAM, local RAM, boot ROM, register file, or MMIO. Video,
audio and timers continue while the CPU is held. Neither a readback
nor a multi-byte host sequence is an atomic system-wide snapshot.

## Host CLI

With Python and pyserial installed:
```sh
python tools/ahn8_debug.py --port COM5 --halt
python tools/ahn8_debug.py --port COM5 --mem 0x010000 --count 1
python tools/ahn8_debug.py --port COM5 --write 0x010000 0xA5
python tools/ahn8_debug.py --port COM5 --resume
```

The example address is illustrative; choose a confirmed safe scratch
address, save the original byte first, and restore it if necessary.
The host checks INFO and STATUS, sends one WRITE_MEM and separately
reads back. It does not automatically halt/resume or permit --watch
for memory commands, and never retransmits a WRITE_MEM on failure.
If verification fails, the CPU is left held unless independently
resumed/reset; inspect the target before deciding what to do next.
