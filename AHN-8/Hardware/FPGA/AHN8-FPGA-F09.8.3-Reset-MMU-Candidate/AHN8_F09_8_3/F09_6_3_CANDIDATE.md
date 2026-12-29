# F09.6.3: Direct GPIO and manual I2C

Baseline: F09.6.2a passed Gowin (8253/8640 logic, 4276/4320 CLS,
3401/6771 registers, 25/26 BSRAM; setup +0.633 ns, hold +0.479 ns,
recovery +0.524 ns, removal +1.359 ns; zero violated endpoints).
The resource margin is tight; the new candidate is not yet a routed build.

## MMIO contract
All registers are byte-wide and accessed through the existing CPU MMU
read/capture/commit handshake. No bus timing, ISA or debugger changes.
The original architecture's GPIO polling register locations are retained.
The manual I2C extensions use unused offsets within the planned FA00 page
so the future byte controller can retain its planned FA00..FA07 register map.

| Address | Name | Read | Write |
| --- | --- | --- | --- |
| F800 | GPIO_PIN | Synchronized actual pin levels | ignored |
| F801 | GPIO_OUT | Output latch | 8-bit output latch |
| F802 | GPIO_DIR | Direction latch | bit=1 output, bit=0 high-Z input |
| FA08 | I2C_LOW | Drive-low mask (bits 1:0) | bit0 SDA low, bit1 SCL low; 0 releases |
| FA09 | I2C_PIN | Actual synchronized SDA bit0 and SCL bit1 | ignored |

All other addresses within F8 and FA return FF and ignore writes, including
the unimplemented GPIO edge/IRQ7 and planned I2C byte-engine registers.
F9, FB and other reserved addresses are unchanged.
GPIO output and direction reset to zero, so pins become high-Z. Load OUT
before changing DIR to avoid output glitches. I2C never drives a high level;
external pull-ups are required, and both lines release on warm/cold reset.
The two-stage synchronizers run at 27 MHz; pin reads observe actual pins
rather than the output latch. Asynchronous input pulses shorter than the
sampling interval may not be observed; no IRQ, debounce or edge latching.
A GPIO input without external drive/pull can float. Read-only writes and
uncommitted/stalled/faulted bus requests have no pin side effects.

I2C is single-master software-timed, not a byte engine. For START, release
both lines and confirm SCL/SDA high; drive SDA low with SCL high, then SCL
low. Change SDA while SCL low; release SCL and poll I2C_PIN bit1 with a
finite timeout before sampling SDA, and maintain timing delays. Release SDA
for a target ACK or read bit. For STOP keep SDA low, release SCL and confirm
it is high, then release SDA. Firmware must handle timeouts, NACK, recovery,
suitable high/low periods, and bus ownership (RTC and EEPROM share the bus).
No RTC/EEPROM firmware or Studio emulator additions in this release.

## Verified carrier mapping
Source: AHN-8_RevA_A25_KiCad.zip, AHN-8_RevA/AHN-8_RevA_netlist.xml;
same nets cross-checked against Expansion_pinout.csv and F09.6.2a pin report
(unassigned pins, 3.3V bank voltage). Header position is not FPGA pin number.

| Signal | Gowin FPGA pin | A25 J3 | Expansion J13 |
| --- | ---: | ---: | ---: |
| GPIO0 | 25 | 5 | 5 |
| GPIO1 | 26 | 6 | 6 |
| GPIO2 | 27 | 7 | 7 |
| GPIO3 | 28 | 8 | 8 |
| GPIO4 | 29 | 9 | 9 |
| GPIO5 | 30 | 10 | 10 |
| GPIO6 | 33 | 11 | 11 |
| GPIO7 | 34 | 12 | 12 |
| SDA | 51 | 17 | 19 |
| SCL | 53 | 18 | 20 |

The motherboard uses U18/U19 isolation switches, series resistors and ESD
protection on J13, and R46/R47 pull-ups to NANO_3V3_REF on SDA/SCL.
The switches are carrier-power controlled (not an FPGA register).
For bare-module I2C, add external 3.3 V pull-ups when attaching a bus;
do not expose any of these pins to 5 V. Pin 53 is a dual-purpose
DOUT/WE_N pin; retain the established SSPI regular-IO setting and verify
the actual I/O assignment in Gowin. Do not change flash-programming
configuration indiscriminately to make a pin fit.

## LED test
Connect GPIO0 (A25 J13 pin 5) -> 1 kOhm series resistor -> LED anode;
LED cathode -> GND (e.g. J13 pin 3). Use 3.3 V logic only and do not connect
an LED directly without a resistor. On bare Tang Nano use the module
pad labeled P25, not a connector position numbered 25.
Set F801=01 then F802=01 to illuminate; F801=00 to turn off; F802=00
to release. demo/gpio-led-test.asm is an assembler example, not built or
installed into the production ROM. Production remains the known audio/sprite
demo, with I/O enabled. To run guest tests, assemble/load using the
appropriate Studio/boot workflow after hardware bring-up.

## Implementation and validation
Four RTL files changed (MMU, memory system, SoC, top), plus ten new pin
constraints. All clock constraints, prior pin constraints, vendor IP,
CPU, audio, video, storage and debugger implementations remain unchanged.
ENABLE_EXT_IO is explicitly set to 1 in the board top; default 0 in shared
modules preserves legacy test configurations and unimplemented addresses.
No new clocks, RAM arrays or DSP blocks. Isolated resource estimate is not
a whole-chip Gowin measurement; consult validation logs.

Gowin acceptance: use same project/device settings, Clean & Rerun All.
Require correct GPIO/I2C bidirectional pin/voltage mapping, all previous
constraints active, zero timing violations and bitstream generation.
Compare logic/CLS against F09.6.2a; if placement fails, keep F09.6.2a
as the routed fallback and optimize resources before adding more devices.
No local simulation can validate board wiring, config-pin multiplexing,
I2C rise time, target electrical behavior, or physical timing closure.
