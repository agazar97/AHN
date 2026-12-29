# F09.8.0 — Expansion UART candidate

## Routed baseline
F09.7.7a is the rollback point, with bitstream generated and zero
violated endpoints: logic 8096/8640, CLS 4226/4320 (94 free), registers
3491/6771, BSRAM 25/26, DSP 7.5/10, I/O 42/71. Worst setup +0.207 ns,
hold +0.570 ns, recovery +0.524 ns, removal +1.134 ns. See
validation/F0980/baseline_route.log. These are **not F09.8.0 results**.

## Implementation and capacity trade-off
Independent full duplex, fixed 8N1, LSB first, programmable 16-bit
divisor, active TX shifter and single-byte RX holding register with
overrun/framing/rejected-write flags. Exact proposed FB00..FB07 register
layout from baseline/AHN-8_Hardware_Architecture_v1.0.md section 8.5.
No changes to frozen Studio, BIOS, existing CPU, timers/PIC, SD,
debug UART, RP2040 link, APU, video, GPIO/I2C or expansion SPI semantics.
Default ENABLE_UART=0 in shared RTL; Tang production top enables it.
No IRQ, no 16-byte FIFOs, no TX queue, parity, flow control or DMA:
the proposed larger FIFOs and UART IRQ are intentionally deferred.
All 8 existing PIC sources are allocated (including reserved GPIO IRQ7).

The full 16-bit divisor and independent TX/RX start phases are retained.
Both 20-bit bit-time counters share one existing-style ALU54D
combinational wrapper, with a guard bit between the decrement lanes.
Only this new UART instantiation adds a DSP; existing DSP instances
unchanged. Expected on the prior DSP accounting: 8.5/10; actual resource
mapping and timing are not measured. No additional BSRAM requested.
No new clocks or SDC exceptions. RX uses two system-domain synchronizer
FFs then samples the middle of start, each data bit, and stop.
TX returns high when idle. RX waits for idle high after reset/disable or
break. There is intentionally no majority oversampling (single center
sample); qualify noisy links and actual baud mismatch on hardware.

## MMIO
All offsets not listed (FB08..FBFF) return FF and ignore writes.
Reads/updates obey the existing MMU capture and commit protocol.

| Address | Register | Read | Write |
| --- | --- | --- | --- |
| FB00 | CTRL | bit0 enable | enable bit0; set only when both shifters idle |
| FB01 | STATUS | bit0 TX busy, bit1 RX available, bit2 sticky error, bit3 TX space (enabled and idle); others zero | W1C bit2 clears all error flags; others ignored |
| FB02 | DIV_LOW | staged low byte | stage low byte only when both shifters idle |
| FB03 | DIV_HIGH | active high byte | commit high + staged low, clamp 0 to 1; both shifters idle |
| FB04 | TX | FF | start byte if enabled and idle; else rejected |
| FB05 | RX | oldest received byte or 00 if empty; pop at commit only | ignored |
| FB06 | RX_COUNT | 0 or 1 | ignored |
| FB07 | ERROR | bit0 receive overrun, bit1 framing error, bit2 rejected TX/config write; others zero | ignored |

A new error event takes priority over an overlapping W1C.
Unread RX retained on overrun, newer byte dropped. RX pop and a valid
new byte on the same edge replace the consumed byte without overrun.
An empty read captured before RX arrival does not pop the new byte even
if the CPU stalls before retiring that read. A full captured read
returns the original byte across a stall; new input while full is
dropped and overrun sticky. RX reads are destructive only at commit;
status/count reads are nondestructive. Read DIV_LOW returns the staged
byte, not necessarily the active low byte.

Reset disables UART, sets divisor and staged low to 176, TX high, RX
empty, errors zero. Warm/cold reset aborts ongoing frames. Disable is
accepted only while both shifters are idle; it leaves an unread byte and
error flags intact (software can pop and clear them). Configuration/TX
rejections leave the old configuration/ongoing transfer unchanged.
RX start detection also counts as RX busy for configuration, although
STATUS bit0 describes TX only. Configure when peer idle, then enable.
Wait until TX space before every write; no queued bytes.

Baud = 27,000,000 / (16 * divisor).
| Requested baud | Divisor | Actual baud | Error |
| --- | ---: | ---: | ---: |
| 9600 (reset) | 176 | 9588.07 | -0.124% |
| 19200 | 88 | 19176.14 | -0.124% |
| 38400 | 44 | 38352.27 | -0.124% |
| 57600 | 29 | 58189.66 | +1.024% |
| 115200 | 15 | 112500 | -2.344% |
The integer divider has theoretical range 25.75 to 1,687,500 baud.
Start at 9600. 115200 and fast rates require board-level qualification;
actual tolerance depends on both endpoints, synchronization and jitter.

## A25 physical binding
Verified against A25 KiCad PCB J3/J13/U19 pad nets, Expansion_pinout.csv,
architecture pin table and F09.7.7a PnR pin report (54 and 55 unused,
bank 1 at 3.3 V).
| Signal | QN88 / Sipeed pin | A25 J3 | Expansion J13 | Direction |
| --- | --- | --- | --- | --- |
| UART TX | P54 | 19 | 21 | output |
| UART RX | P55 | 20 | 22 | input |
Common ground J13 pin 23 or 24. Use 3.3 V logic only, **not RS-232 or
5 V TTL**. Both pins are multiplexed configuration pins; retain
Use SSPI as regular IO and verify pin function in the post-route report.
Keep all old board pin and clock assignments. No actual board test.

First bench test: with no other target attached, connect TX to RX
(P54 to P55 OR J13.21 to J13.22). Enable, transmit A5, verify received
A5. A USB-to-3.3V UART adapter may be used instead (cross TX/RX and
common GND; no power connection needed). Do not connect two outputs
together. Use a finite polling timeout and check sticky error.
C-style pseudocode:
    write8(0xFB00,0);
    write8(0xFB02,176);
    write8(0xFB03,0);
    write8(0xFB01,4);
    write8(0xFB00,1);
    // Wait with a finite timeout until STATUS & 8, then:
    write8(0xFB04,0xA5);
    // Wait with a finite timeout until STATUS & 2, then:
    received=read8(0xFB05);
    // Expect A5 in loopback and STATUS & 4 == 0.
The existing demo ROM is unchanged; exercise via firmware or an
appropriate committed MMIO path, not a side-effect-free debugger peek.

## Local validation / release gate
- tools/uart_subset0980.py runs source-derived two-state cycle tests of
  the new UART control and actual packed arithmetic expression,
  substituting documented addition for the vendor primitive. It is
  intentionally a restricted Verilog-to-C++ translator, not a standard RTL
  simulator, full SoC test or vendor primitive simulation.
- tools/run_uart0980.sh runs the same test harness against Verilator.
- tools/run_uart_mmu0980.sh runs dedicated integration tests against real
  MMU RTL: alias immunity, stalled TX and RX, destructive-read commit,
  simultaneous other peripherals, warm/cold reset. Both conventional RTL
  scripts supplied but not executed here (simulator unavailable).
- See validation/F0980/RESULTS.txt and logs. Existing CPU, APU and timer
  source-derived arithmetic regressions rerun.
- In Gowin open AHN8_F09_8_0.gprj. Keep device/options including SSPI
  regular IO, Clean & Rerun All. Confirm all 40 SDC active, no new
  unconstrained internal interclock paths, all existing clock placement,
  no violated endpoints, bitstream generated, new UART I/O P54/P55 bank 1
  directions and voltage correct. Check area against baseline; target
  fit and timing closure, not any fixed estimated LUT savings. Use
  tools/check_route.py against the new PnR report ZIP.
- If fit or timing fails, retain F09.7.7a and optimize; do not remove
  any existing feature or weaken timing constraints to claim closure.
