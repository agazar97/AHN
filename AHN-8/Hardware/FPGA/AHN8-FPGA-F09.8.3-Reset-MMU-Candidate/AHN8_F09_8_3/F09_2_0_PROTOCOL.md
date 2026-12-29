# F09.2.0 USB-UART monitor protocol 1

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
| 01 INFO | 00 41 48 4E 38 09 02 00 0F 80 |
| 02 HALT | 00 |
| 03 RESUME | 00, or 08 if step active |
| 04 STEP | 00, 07 stale/out-of-order token, 08 not ready |
| 0B STATUS | 00 flags |
| 0C STEP_STATUS | 00 next_token last_result |
| other | 06 |

INFO magic ASCII AHN8, build major/minor/patch unsigned bytes, capabilities
byte (bit0 INFO, bit1 STATUS, bit2 execution-control, bit3 STEP), bank
count unsigned byte (128 decimal). The protocol version remains 1.
STATUS bits and HALT/RESUME semantics from F09_1_0_PROTOCOL.md are
unchanged except that RESUME is refused while STEP is in flight.
STATUS bit 6 remains set throughout stepping; bit 7 is clear during
dispatch and instruction/interrupt entry, and becomes true again when held.

## STEP_STATUS

Reads the next acceptable STEP token and previous result:
0 no step since system reset; 1 in progress; 2 boundary reached; 3 aborted.
The response snapshots both fields at validated request completion.
This command's sequence ID is an ordinary request ID, not a STEP token.
The first STEP token is 0 after cold system reset.

## STEP

Requires confirmed debugger halt, initialized/no-fault/no-reset, architectural
RUN mode, and no outstanding STEP or warm-reset drain. It releases the
existing boundary hold for exactly one system clock edge. Since the CPU's
BOUND dispatch does not require cpu_slot, once this edge is admitted the CPU
leaves BOUND; the hold is reasserted immediately and the operation finishes
normally. No clock gating or bus cancellation. The next BOUND is held.
If an instruction is executed, it completes before stopping. If an IRQ/NMI
is eligible, interrupt entry (stack writes and vector fetch) is the single
boundary operation; execution stops before the first handler instruction.
An illegal instruction or HALT instruction can end a step in the respective
architectural mode. Subsequent STEP requests in guest HALT/illegal mode are
refused. Use RESUME if appropriate; it cannot clear architectural HALT/fault.

STEP uses the frame sequence byte as an 8-bit server-provided token. Read
STEP_STATUS first. Only the next expected token is eligible for dispatch.
After CRC validation and acceptance the token is consumed, next increments
modulo 256. Repeating the latest accepted token returns the same success ACK
without another dispatch, even while busy or after a warm reset; older or
out-of-order tokens return 07. The initial token 255 is not considered a
duplicate. A rejected new command does not consume its token.
With one exclusive serial client, ordered frames and one outstanding request,
this protects immediate retries of a lost ACK. A delayed replay after a full
256-token wrap or across cold reset cannot be distinguished. No authentication
or permanent replay history; do not use multiple concurrent clients.

ACK 00 means accepted or replay of the most recent accepted command.
Poll STEP_STATUS for next_token == (sent_token+1) mod 256 and result 2,
then STATUS for confirmed halt. If reset/fault prevents dispatch or interrupts
the operation, result is 3 and the token remains consumed. A later warm reset
can invalidate a previously completed step; STATUS reflects current state.
Cold system reset clears token/result and persistent halt. Button warm reset
preserves the halt and token. No automatic release on disconnect.
If no ACK after retries or confirmation times out, inspect STEP_STATUS and
STATUS before issuing any new STEP. The client never retries with a new token
automatically. HALT is idempotent while STEP is active. RESUME returns 08
while STEP is active; a fault can abort pending execution but no forced
transaction cancellation is offered.

Register and memory access, breakpoints and Studio integration are not part
of this milestone.
