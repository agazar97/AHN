# F09.8.3 debugger additions (protocol version 1)

The framing, CRC-16/CCITT-FALSE, baud 115200 8N1, sequence, and status
codes in F09_8_2_PROTOCOL.md remain unchanged. INFO reports build
09.8.3; its capabilities byte remains FF. Hosts check the build tuple
before sending the new commands. All older commands retain their formats.

| Request | Request data | Successful response payload (including status) |
| --- | --- | --- |
| 05 RESET | 00 (warm reset only) | 00 |
| 12 READ_MMU | empty | 00, raw bank, flags |

RESET mode other than 00 returns 09. RESET requires a persistent halt
with a healthy initialized core at a confirmed boundary, no STEP, no
reset already pending and no active SD transfer. Otherwise status 08.
Malformed length/CRC/direction follows the existing framing behavior.
ACK accepts a single reset pulse, not confirmation of completion.
Never automatically retry a lost RESET acknowledgement. There is no
reset token/deduplication once a completed reset is no longer busy.
Keep one active debugger client. Query READ_MMU/STATUS after uncertainty.

READ_MMU flags:
* bit 0: MMU overlay enabled.
* bits 2:1: last remote reset state (0 none/aborted, 1 accepted/draining,
  2 guest reset observed/restarting, 3 fresh boundary confirmed).
* bits 7:3: zero.

Bank is the raw 8-bit MMU selector, not a physical page count. The
current hardware supports banks 0..127; 128..255 are reported raw,
not remapped. Bank and overlay are sampled together at validated
request completion. Inspection is allowed while running, but a
separate register snapshot may not correspond to the same instruction:
halt first for a stable combined view. Inspection has no MMIO effects.

While remote reset is pending, RESUME, new STEP dispatch, READ_REGS,
READ_MEM, WRITE_MEM, WRITE_REG and breakpoint configuration are denied.
Duplicate STEP acknowledgement semantics are unchanged. HALT and
read-only status queries remain available. Warm reset clears armed/hit
breakpoint state; the address remains readable. Reset resets the MMU
selector and overlay to 0; after the fresh CPU boundary, hold remains
latched. Phase 3 is the last remote completion, not a continuous
assertion about current CPU state; STATUS must also confirm halt.
System/cold reset clears remote-reset history. A fault during reset
clears pending phase; the existing reset controller may require cold
reset recovery after a persistent hardware fault.
