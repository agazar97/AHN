# F09.8.1 — Dedicated diagnostics ROM

## Baseline and delta

The F09.8.0 routed build supplied by the user passed the report checks
(see validation/F0981/baseline_route.log). Logic 8249/8640, CLS 4268/4320,
registers 3596/6771, BSRAM 25/26, DSP 8.5/10, I/O 44/71. Worst setup
+0.142 ns, hold +0.479 ns, recovery +0.524 ns, removal +1.515 ns;
40 active SDC commands and bitstream generation completed.

F09.8.1 reuses the active demo ROM's existing module name, memory
geometry, port and hierarchy. New firmware occupies 3365 of 4096 bytes
(731 free). No additional RTL logic, DSP, memory block, clock, pin or
SDC exception is intentionally requested. Actual synthesis mapping and
timing are not guaranteed identical merely because the ROM contents
changed. The normal BIOS image and original demo assembly/binary remain
in the project; the latter also has a simulation-only ROM copy for
the historic audio/sprite integration regression. No new debugger
hardware in this candidate.

## Diagnostic boot

LED logical six-bit codes (physical LEDs active low):
* 0x1A running, after hardware initialization/BIST
* 0x2B all 14 software tests PASS
* 0x2A one or more CHECK, no FAIL
* 0x15 at least one FAIL
* Alternating pre-init LEDs or all flashing retain original hardware
  initialization/fault interpretation. A stall may prevent completion.

HDMI displays one row per check, green PASS, amber CHECK, red FAIL.
A CHECK is an unconfirmed external test, not evidence that the hardware
is working; it may indicate a missing fixture, wiring or device fault.

| Test/address | Scope |
|---|---|
| 8000 CPU and stack | ADD carry/overflow, INC16, PUSH16/POP16, XOR |
| 8001 Program RAM | All 4096 bytes of resident program RAM, address-derived pattern |
| 8002 Fixed PSRAM | Four byte signatures at 2000, 7FFF, 9000, D000 (upper program overlay enabled for first two) |
| 8003 Banks | First and last byte of all 128 banks, distinct signatures, invalid bank reads FF |
| 8004 Video RAM | Two bytes at FC00, incremented address readback |
| 8005 Timer IRQ | Timer0 one-shot and PIC priority, acknowledge, interrupt return and bounded timeout |
| 8006 SD buffer | Boundary bytes F600/F6FF/F700/F7FF |
| 8007 SD read | CMD1 init, CMD2 LBA0 read; checks controller status (CRC checked by controller), no media content comparison or filesystem test |
| 8008 GPIO0 | Pin readback low/high, brief high pulse, then return to input |
| 8009 SPI | 100 kHz mode 0, A5 exchange, CS remains deasserted |
| 800A UART | 9588 baud (nominal 9600), 8N1, A5 exchange |
| 800B RTC/EEPROM | Address-only I2C probes at 0x68 and 0x50, no payload writes |
| 800C USB input | RP2040 keyboard connected flag and no overflow/bridge error |
| 800D APU | Voice 0 active status after key-on, brief test tone then hard-stop/mute |

The status area is at logical AND physical 0x008000..0x00801F.
Codes 0 not yet run, 1 PASS, 2 CHECK, 3 FAIL. Detail 8010 = SD error
(or 80 software polling timeout); 8011 SPI received, 8012 UART received
(if available); 8013/8014 RTC/EEPROM probe result (0 ACK, 1 NACK,
2 bus fault); 801E timer ISR flag; 801F final logical LED code.
The debugger already supports reading physical PSRAM while halted:
    python tools/ahn8_debug.py --port COM5 --halt
    python tools/ahn8_debug.py --port COM5 --mem 0x008000 --count 32
    python tools/ahn8_debug.py --port COM5 --regs
    python tools/ahn8_debug.py --port COM5 --resume
Use the actual debugger port, not expansion UART. Diagnostic firmware
ends in an idle loop. Reset to repeat. Status codes are meaningful
after completion; 801F is zero until the end.

## Bench fixtures and limitations

Begin with only the Nano, HDMI display, USB programming link and no
external expansion targets. This test is intentionally destructive to
volatile RAM; do not boot it expecting an existing RAM program to survive.
Use a spare compatible SDHC card for the read-only storage test; no image
format is required. Never attach 5 V or RS-232 signals to 3.3 V FPGA pins.
Power off before changing connections. Disconnect other devices before
installing loopbacks, and never connect two outputs together.

* SPI: P40 (MOSI) to P41 (MISO), or A25 J13.15 to J13.16.
* UART: P54 TX to P55 RX, or A25 J13.21 to J13.22.
* GPIO0: P25 / A25 J13.5. Optional LED with series resistor to ground;
  a bare pin suffices for internal pad readback, pulse may be brief.
* I2C: SDA P51, SCL P53 / A25 J13.19/20; use correct 3.3 V pull-ups
  and compatible DS3231 (0x68) / 24LC256 (0x50 with address straps low).
  The firmware only checks ACK, not time data or EEPROM contents. It does
  not wait indefinitely for clock stretching; low SCL results in CHECK.
* USB input: requires functioning RP2040 bridge firmware and a keyboard
  reporting connected. Input event transport is not exercised here.
* HDMI image and audio DAC require physical verification. The FPGA's
  HDMI output is video-only; the test tone is on the separate I2S output.

Memory tests are smoke checks, not exhaustive PSRAM March tests;
hardware BIST is unchanged. No check of the actual SD sector contents,
SD writing, keyboard events, audio waveform, pin-level signal quality,
or video pixel timing. A pin that floats to A5 by coincidence can
produce a false loopback PASS; use the documented fixture. Hard bus
faults may stall the guest rather than allow FAIL to be printed.
Timeouts are iteration bounds, not calibrated wall-clock deadlines.

## Reproducible checks

From the project directory:
    python tools/assemble_diag0981.py
    python tools/make_memory_roms.py
    python tools/test_diag0981.py
    python tools/check_clock_binding.py
    python tools/check_route.py path/to/pnr.zip

The limited assembler cross-checks three prior image binaries exactly.
The diagnostic-model script executes the generated binary (opcode/select
decode, flags, stack, branches, simulated peripherals). It is not a
cycle-accurate RTL/SoC simulation. Results and previous leaf regression
checks are logged in validation/F0981. Run fresh Gowin synthesis and
PnR on the unchanged validated settings. Require zero timing violations,
no new missing constraint objects and a bitstream. Report back with
the complete PnR ZIP. Hardware verification follows on the Nano.

Next intended milestones: F09.8.2 compact hardware breakpoint;
F09.8.3 remote reset/MMU state (subject to resource trade-offs);
Studio v2.4.0 alignment with actual hardware before F09.9.0 BIOS boot.
