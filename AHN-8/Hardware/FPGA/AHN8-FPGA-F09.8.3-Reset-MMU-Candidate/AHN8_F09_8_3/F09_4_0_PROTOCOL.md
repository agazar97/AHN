# F09.4.0 USB-UART debug protocol 1 — READ_MEM

Previous INFO, STATUS, HALT/RESUME, STEP and READ_REGS semantics are
unchanged except for the build/capability values in INFO. See
F09_3_0_PROTOCOL.md and earlier protocol documents. UART is 115200 baud
8N1 with CRC16-CCITT-FALSE. Requests remain zero length except READ_MEM,
which has exactly three payload bytes.

| Command | Request payload | Successful reply payload (including status) |
| --- | --- | --- |
| 01 INFO | empty | 00 41 48 4E 38 09 04 00 3F 80 |
| 0E READ_MEM | addr_lo addr_mid addr_hi | 00 byte |

All values hexadecimal. Capability bit 5 (0x20) advertises READ_MEM.
Address is unsigned little-endian 23-bit physical PSRAM byte address
(0x000000–0x7FFFFF); bit 7 of addr_hi must be zero. This does not map
CPU logical addresses through the MMU or read local RAM, boot ROM or MMIO.
The request and response use the same frame and CRC as earlier commands,
including all payload bytes in the CRC. Success length is 2. Error length
is 1, without data:

- 08: CPU not confirmed debugger-held, STEP pending, reset/quiesce or
  loss of halt qualification before the memory response.
- 09: address out of range, no grant within approximately 100–101 ms,
  or error from the memory backend (including backend timeout/fault).

Invalid length, CRC, version or direction does not dispatch. A single
request may be outstanding. The monitor waits for the arbiter to accept
the request, then waits for its owner-qualified response; it does not
cancel an accepted transaction even if halt qualification drops. The
existing backend handles transfer timeout/fault. Qualification loss is
sticky until completion; if backend error is also reported, 09 takes
precedence. Cold system reset aborts the transaction and packet.
The returned byte is captured only when the debugger's response is
valid. It is the value at completion, not a guarantee of CPU state when
the host receives the packet. No new incoming request is accepted while
a request is pending or the response transmits. The host must serialize
requests. Retrying a read is side-effect-free but may observe new data.

The board debugger master can only issue reads. No debugger-driven
PSRAM modification, MMIO write, register write or breakpoint is added.
CPU and debugger share one byte extraction mux using the accepted
arbiter address; VDP keeps its full 128-bit response. Normal video/
audio/timers continue during hold, so the CLI's multi-byte dump is
not an atomic system snapshot.

CLI: --mem 0x010000 --count 16 (explicit --halt first).
Count must be 1..4096, with the entire range inside PSRAM.
No auto halt, auto resume, or --watch for memory.
