# F09.0.1 USB-UART monitor protocol 1

27 MHz fabric, 115200 8N1, no hardware or software flow control.
FPGA TX P17, RX P18. Separate from Pico's 1 Mbaud UART.

Packet: 55 AA | 01 | command | sequence | length L H | payload | CRC L H.
All numbers in this frame description are hexadecimal bytes. Length is
unsigned little-endian. CRC16-CCITT-FALSE (poly 1021, initial FFFF,
nonreflected, xorout 0000) covers version through last payload byte. Store
CRC little-endian; standard check vector ASCII 123456789 gives 29B1.
Header sync is excluded. Packet direction uses command bit 7. Responses
echo sequence and command OR 80. The first reply payload byte is status.

F09.0.1 accepts only zero-length request frames. Commands 00..7F other than
01 and 0B receive a one-byte error payload 06. Invalid CRC is silently
discarded. Nonzero length or wrong protocol version discards until about
100–101 ms of idle-high interbyte gap; allow 110 ms before retrying. Partial
frames expire after 100–101 ms of idle-high gap (the guest warm reset can briefly restart the timer phase). A framing error drops
a partial valid frame, and the UART waits for high after break.
One outstanding request only. Leave at least one byte time after the last
response stop bit before sending a request. No unsolicited messages.

| Command | Reply payload (including status) |
| --- | --- |
| 01 INFO | 00 41 48 4E 38 09 00 01 03 80 |
| 0B STATUS | 00 flags |
| other | 06 |

INFO magic ASCII AHN8, build major/minor/patch unsigned bytes, capabilities
byte (bit0 INFO, bit1 STATUS, other bits zero), bank count unsigned byte
(128 decimal). The memory capacity is not inferred solely from bank count.

STATUS flag bit meanings:
- Bit 0: memory/core initialized.
- Bit 1: core MMU or CDC fault.
- Bit 2: guest warm reset active.
- Bit 3: SD controller ready.
- Bits 5:4: CPU architectural mode, 0 run, 1 guest HALT, 2 illegal, 3 reserved.
- Bits 7:6: zero.

Status is sampled at the validated request completion edge. INFO and STATUS
are read-only and idempotent. Retrying may return newer status, and there is
no response cache in this milestone. Stateful command replay protection
must be implemented before enabling write/control commands. No HALT, STEP,
RESET, register edits, MMIO or memory access is implemented yet.

The CLI decodes INFO and STATUS, validates CRC, command and sequence, waits for
a reply and retries read-only requests on timeout. No protocol handshake
depends on guest BIOS execution. Electrical operation is unverified.
