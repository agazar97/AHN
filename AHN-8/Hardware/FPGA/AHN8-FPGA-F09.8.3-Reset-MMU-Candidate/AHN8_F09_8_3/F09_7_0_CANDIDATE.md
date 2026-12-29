# F09.7.0 — Expansion SPI master

## Routed baseline
F09.6.5: 8251/8640 logic (389 free), 4272/4320 CLS (48 free),
3418/6771 registers, 25/26 BSRAM, 1.5/10 DSP, 38/71 ports.
Setup +1.032 ns, hold +0.562 ns, recovery +0.524 ns,
removal +1.279 ns, 40 active SDC commands, no violated endpoints.
F09.7.0 is a **candidate**, not a routed result.

## Interface
Independent polled SPI master on F900..F906 (architecture v1.0).
Eight-bit full-duplex transfers, all four SPI modes, MSB/LSB first,
16-bit staged integer divider, manual active-low chip select. No FIFO,
DMA, slave mode, automatic CS or IRQ. SD has its own shifter, CS and pins.
No new clocks; SCK is an output from the 27 MHz system domain.

| Address | Register | Read | Write |
| --- | --- | --- | --- |
| F900 | CTRL | bit0 enable, bit1 CPOL, bit2 CPHA, bit3 LSB-first, bit4 assert CS, bits7:5 zero | Set while idle |
| F901 | STATUS | bit0 BUSY, bit1 DONE, bit2 ERROR, bits7:3 zero | W1C DONE (bit1) and ERROR/code (bit2); BUSY read-only |
| F902 | DIV_LOW | staged low byte | stage low byte only while idle |
| F903 | DIV_HIGH | active high byte | commit high + staged low while idle, clamp combined value to >=2 |
| F904 | TX | FF | start byte if enabled and idle |
| F905 | RX | last completed receive byte, preserved during next transfer | ignored |
| F906 | ERROR | 0 none, 1 TX disabled, 2 configuration/TX write while busy | ignored (clear at STATUS) |

F907..F9FF read FF, writes ignored. F8 GPIO and FA I2C retain their
existing mappings. No MMIO aliases, no change to CPU bus wait/commit.
Writes occur exactly once on MMU commit. Status is captured like other
MMU peripherals; poll with a new read rather than holding a response.
A successful TX clears DONE, not sticky ERROR. Completion sets DONE
even if software clears DONE on that same edge. Last error code remains
until cleared or a later rejected write updates it. CTRL/divisor/TX writes
while active are rejected, set error code 2, and do not alter the byte.
STATUS may be cleared while busy. TX while disabled sets code 1.

Reset: disabled, SCK low, MOSI high, CS high, RX=0, status=0,
staged and active divisor=135. Reset aborts an in-flight byte, returns
pins to these idle values. Internal count/shift/sample need no reset
because start initializes count/shift/bit number and the first CPHA=0
leading edge samples before consuming; CPHA=1 uses MISO on trailing edge.

SCK = 27 MHz / (2 * active divisor). Divisor 2 -> 6.75 MHz nominal,
135 -> 100 kHz (reset), 65535 -> approximately 206 Hz. Each transfer
has sixteen half-periods, starts at CPOL and returns to CPOL.
The low byte read is the *staged* byte, not necessarily the active low
byte before high-byte commit or when the value 0/1 is clamped. Configure
with CS high, then assert CS separately; don't change mode with a selected
target. Deassert CS only after BUSY clears. CS can remain low for any
number of bytes. Software owns CS, including for transfers with CS high.

MISO is sampled directly by system-clocked logic at the programmed sample
edge, not via a second fabric clock. The SPI target must meet setup/hold
for that sample after board round-trip propagation; local logic simulation
does not qualify external I/O timing. Start at the default 100 kHz and
verify with a scope/logic analyzer before increasing speed. The 6.75 MHz
rate is the logical maximum, not a measured board-level limit. No new
timing exceptions; existing SDC unchanged.

## Physical A25 mapping (actual connector CSV, not provisional architecture header)
Verified in AHN-8_RevA_A25_KiCad.zip netlist + Expansion_pinout.csv and
the F09.6.5 report (all unused, bank 2 at 3.3V).

| Signal | QN88 / Sipeed pin | A25 J3 | Expansion J13 | Direction |
| --- | --- | --- | --- | --- |
| SCK | P35 | 14 | 14 | out |
| MOSI | P40 | 13 | 15 | out |
| MISO | P41 | 15 | 16 | in |
| CSn | P42 | 16 | 17 | out |

Use 3.3 V only and a common ground (J13 pin 13 or 18). The A25 uses
U19 isolation and series resistors for these four lines. Keep previous
SD pin assignments P36..39, GPIO/I2C, debug UART and flash configuration.
The physical header numbers differ from some provisional early architecture
tables; do not confuse FPGA package pin labels with connector positions.
For a first bench test connect MOSI to MISO (P40 to P41, or J13 15 to 16)
with no target attached. Send 0xA5, poll until DONE, verify RX==0xA5.
External device connection and fast timing remain to be tested.

## Firmware example (C-style pseudocode)
Use byte-wide hardware MMIO accesses and finite polling timeouts.
The production ROM remains unchanged.

    write8(0xF900, 0x01);  // mode 0, enable, CS high
    write8(0xF902, 135);
    write8(0xF903, 0);
    write8(0xF901, 6);     // clear done/error
    write8(0xF900, 0x11);  // assert CS
    write8(0xF904, 0xA5);
    while (timeout_remaining && (read8(0xF901) & 1)) { --timeout_remaining; }
    if (!timeout_remaining || (read8(0xF901)&4) || !(read8(0xF901)&2)) {
        // report error; on timeout, reset/recover before reconfiguring
    } else {
        received = read8(0xF905);
        write8(0xF901,2);
        write8(0xF900,1); // CS high
    }

No changes to Studio/BIOS/SDK in this release; raw guest MMIO is available
on the hardware candidate. Future hardware UART port remains separate.

## Validation / capacity
ENABLE_SPI is default 0 in shared RTL for legacy configurations; production
Tang top enables it with ENABLE_EXT_IO. New source module, four hierarchy
port extensions and four pin constraints. CPU, storage, debugger, APU,
VDP, interrupt controller, PSRAM, existing pins, clocks and vendor IP unchanged.

Isolated Yosys SPI narrow mapping: 130 LUT, 19 ALU/carry, 71 FF;
wide mapping: 134 LUT, 19 ALU/carry, 71 FF, 11 wide mux cells. This excludes
MMU decode and routing and does not predict actual CLS packing.
Full architecture (all modes, LSB, 16-bit staged divider) was retained
despite tight physical margins; if Gowin fails to fit, keep F09.6.5 and
optimize or negotiate a reduced SPI feature set rather than silently
remove any system function.

Gowin gate: open new project, keep same part/options/SSPI regular IO,
Clean & Rerun All. Confirm four new pin directions/voltage, all old pins,
all 40 SDC active, bitstream and zero setup/hold/recovery/removal violations.
Check resource report relative to 8251 logic / 4272 CLS; 48 CLS free is
not the same as 389 free logic. No board test or Gowin build claimed.
