# F05.4.4a candidate — counter widths
Based on F05.4.1. Only functional RTL changes: PSRAM age counter and MMU cold clear counter. Default age 16→12 bits; one-page clear 15→12 bits. Explicit zero extension preserves unsigned comparison and address semantics. State encoding, ROM, palette, bus sequencing and timeout thresholds unchanged. Age width falls back to 16 for timeout outside 4..65535. Static bound checks for 65532 timeout values and all 114688 clear addresses across 1..7 pages passed. No HDL simulation or Gowin build executed; historical logs are not candidate validation. Run existing core and video/audio regression suites and PSRAM timeout tests before acceptance.

---

# F05.4.1 candidate — resident program RAM reduction
Baseline F05.3.3. Board top PROGRAM_PAGES=1 instead of 2; MMU and all other functional RTL unchanged. Integration harness and core regression script use one page. Logical 0x1000–0x1FFF remains resident; 0x2000–0x2FFF moves to existing PSRAM path with identical physical address; overlay-off behavior unchanged. Upper program pages unchanged. Debug physical accesses to the relocated page now reach guest data, unlike resident RAM. External accesses incur arbitration/CDC/PSRAM latency. Cold PSRAM BIST clears backing memory; warm reset must retain it. Existing demo explicitly writes and reads 0x1FFF and 0x2000 and calls 0x1000. Run tools/run_tests.sh and tools/run_audio_tests.sh plus graphics regressions; compare retired throughput, dropped lines, sample timing and warm reset. Historical validation logs are not results for this candidate. No HDL simulator or Gowin available here. Expected 2 BSRAM recovered, not verified. Baseline 6914 LE, 3967 CLS, 26 BSRAM; target 24 BSRAM. Existing timing issues remain open.

# F05.3.3 candidate — envelope parameter and state addressing
Baseline: F05.3.1 (F05.3.2 reciprocal multiplier rejected for area). Shared envelope parameter mux, direct state RAM word encoding, grouped save address/write enable. No intended changes to state transitions, arithmetic, sample schedule, MMIO or RAM layout. Address mapping checked for both operators, all 16 voice encodings and relevant read/write states (320 checks). No HDL simulation or Gowin build performed. Existing validation logs are historical. Compare against F05.3.1: 7030 LE, 3981 CLS, 1642 APU logic, 26 BSRAM, 1.5 DSP. Run CPU and audio regressions before acceptance. Savings uncertain: synthesis may already share these expressions.

---

# AHN-8 — Project checkpoint, 19 December 2026

Resume on Wednesday 23 December (user's stated next available usage window).
This checkpoint distinguishes completed design/simulation, successful Gowin
builds, manufacturer review and physical validation. None of the physical
hardware has been qualified yet.

## Where we started and what has advanced
- Original AHN-8 register-based 8-bit CPU; ISA v1.0, hardware 4 MHz nominal
  CPU slot rate. FPGA implementation rather than discrete 74HC design.
- Frozen software chain Studio v2.3.1: emulator, assembler, C compiler,
  SDK, Disk Image Manager/build-target selection, audio enabled by default,
  extended font, enhanced BIOS/shell/help, editor and directory handling.
  Release build and test suites passed, installer generated. Actual Windows
  install/launch and physical hardware acceptance still separate.
- Hardware architecture and Rev A carrier fully designed in KiCad, A.0.25
  submission candidate for JLCPCB review. 160x100mm, 2-layer FR4, 9V DC
  input and onboard 5V regulation, protected USB power, socketed Tang Nano
  9K and RP2040/Pico, four USB host ports, PCM5102A, DS3231+CR2032,
  24LC256, expansion/debug connectors, LEDs/buttons. No networking, audio
  input or active cooling. Actual module fit and 3D enclosure not yet proven.
- A25 native ERC/DRC/parity/connectivity counts 0/0/0/0, 236 assembly
  placements, 75 MPNs. Production package submitted for parts-selection
  service by user; component availability/alternatives, selective 9-via
  epoxy fill, assembly orientation and DFM review still need approval.
  Do not assume order placed/manufacture authorized. No user hand-soldering.
- F01 CPU RTL & 4MHz slots: differential tests against frozen emulator
  (2,981 cases, 24,084 events per schedule, with and without wait states).
  F02 memory/MMU/BRAM + boot prefix; 29,442,048 exhaustive 8-bit ALU
  and 4,325,664 16-bit ALU cases, three MMU profiles each 223,491
  transactions. Gowin F02 successful. The actual board uses 16 KiB
  internal program RAM + external memory for remaining pages.
- F03/F03.4 PSRAM engine, generated vendor PHY/PLL, CDC and reset.
  Full simulated 8MiB BIST including 2,097,152 burst transactions,
  coherent byte reads/writes; Gowin build passed but vendor PHY reset
  recovery violations remain and physical memory calibration is untested.
- F04.0: DVI-compatible video test pattern/HDMI, second PLL, serializer,
  real raster. F04.1: VDP MMIO, palette, PSRAM VRAM and raster events;
  24,647 golden MMIO ops. Both build successfully.
- F04.2.0a: real guest bitmap graphics, scanline double buffer, memory
  arbitration. 307,200 visible pixels checked, max 1016/1600 cycles.
  Both palette RAMs fixed, Gowin build/bitstream passed. Last actual
  resource report 5475/8640 logic (64%), 3462/4320 CLS (81%), 17/26
  BSRAM. System Fmax 36.085 MHz, minimum ordinary setup +1.075 ns,
  hold +0.128 ns. 43 vendor PHY recovery violations, worst -2.551 ns.
- F04.2.1: tile graphics, 512 patterns, 64x64 tile map, 16 banks,
  H/V flips, 9-bit scroll with wrap, overlapping fetch/pixel emit;
  two exact frozen-emulator full-frame comparisons, contention, forced
  underrun recovery and warm reset pass. Worst render 1359/1600 cycles
  nominal, 1462/1600 with ten added PSRAM user cycles of read delay.
  Gowin build complete: 5791 logic, 3664 CLS, 17/26 BSRAM; setup +2.281 ns, hold +0.566 ns; vendor recovery -1.287 ns (43 endpoints).
  F04.2.1 is the verified fallback. 
- F04.3: full sprite compositor; local pattern/OAM mirrors on block RAM
  and sprite overlay buffer; fast resident program RAM changed from 16 to 8
  KiB with PSRAM backing of remaining pages. Guest address map unchanged.
  Nine exact sprite-enabled frames, nominal max 1343/1600, +10 delay max
  1366/1600, no normal drops; tile-only max 599/1600 (was 1359).
  Independent mapping estimates 23/26 BSRAM. Gowin fit pending.
  Vendor PSRAM recovery and physical board validation remain open.

## Resume roadmap (prioritized)
1. Review F04.3 Gowin synthesis/P&R and actual BSRAM mapping, logic/CLS,
   CDC constraints and setup/hold. Last actual F04.2.1 build is fallback.
2. If F04.3 fits and timings are accepted for development, keep the full
   sprite functionality and optimize resource headroom as necessary for
   APU and remaining peripherals. If it does not fit, optimize before
   adding more functions; do not silently reduce the guest specification.
3. Audio/APU (PCM5102A I2S output; frozen APU register/sample math),
   timers and PIC/IRQ delivery. Generate golden audio vectors and
   maintain the 4 MHz CPU cadence. No new clock resources assumed.
4. SD SPI controller and FAT32 media path; boot exact frozen BIOS,
   load the shell, run A8X applications, exercise directories/editor.
5. Original RP2040/Pico USB host/HID firmware and FPGA bridge protocol;
   keyboard/mouse/gamepads through external USB hub. Physical program
   upload/debug bridge (Studio integration), GPIO/SPI/I2C/UART, RTC
   and EEPROM support. Test device interaction and fault handling.
6. In parallel when JLCPCB responds: review actual matched component
   list and prices, alternatives and pin/footprint compatibility,
   critical via fill and assembly/production-file approval. Confirm
   mechanical module/casing interfaces. Only then authorize fabrication.
7. Physical bring-up: current-limited power rails/protection, module
   installation, PSRAM calibration/BIST, HDMI, CPU diagnostics;
   resolve vendor PHY recovery and qualification issues, USB loads,
   sound, SD/RTC/EEPROM, real boot and Studio debug. Increase CPU clock
   only after baseline passes. Final 3D printed enclosure after actual
   assembled board dimensions and connector clearance are measured.

## Main risks and acceptance gates
- 9K CLS utilization is already 85% in verified F04.2.1. F04.3 estimated 23/26 BSRAM.
  F04.3/remaining peripheral fit is not established; optimize and use
  BRAM/time sharing where helpful. Do not silently drop guest features.
- F04.3 local mirrors substantially reduce PSRAM arbitration pressure; measured simulation is not an electrical timing guarantee. Keep missed-line handling.
- Vendor PSRAM reset recovery constraints are not signed off. No
  blanket clock-group exceptions; do not hide those violations.
- A25 is for manufacturer review only; the user wants manufacturer
  assembly, no consigned parts or hand soldering. Actual module mating
  and USB/power/thermal qualification are still mandatory.
- No physical hardware test yet. 'Passed' means the specifically
  identified software/RTL/Gowin test, not a production-ready computer.

## Files
- FPGA package: AHN-8_FPGA_F04_3.zip (this archive).
- Last Gowin-verified FPGA: AHN-8_FPGA_F04_2_1.zip.
- KiCad: AHN-8_RevA_A25_KiCad.zip; JLCPCB:
  AHN-8_RevA_A25_JLCPCB_Order_Package.zip.
- Software: AHN-8_Studio_v2.3.1_Source.zip, Windows x64 setup/portable
  and AHN-8_System_v2.3.1.zip.
Keep separate version folders; new tile candidate does not change A25
motherboard or frozen Studio software chain.

## F05.0 incremental checkpoint
- F04.3 actual Gowin fit now verified: 6071 logic, 3716 CLS, 23 BSRAM.
  Ordinary setup positive; one asynchronous init first-stage hold issue
  and vendor PHY recovery remain. F04.3 remains fallback development build.
- F05.0 implements eight-voice time-shared FM/additive plus noise, MMIO,
  exact zero-ramp sustain/gain/pitch sample arithmetic and stereo I2S.
  2413 frozen golden stereo pairs matched, 160 I2S frames decoded, six
  exact concurrent video frames under two latency profiles, audio deadline
  met. Actual F05.0 Gowin fit and timing not yet verified.
- F05.1: complete nonzero ADSR/ordered live/shadow semantics. Optimize
  logic and RAM according to F05.0 real utilization first; do not reduce
  guest capabilities silently. Then timers/PIC, SD+BIOS and RP2040 bridge
  as above. No production authorization or electrical qualification.

## F05.1 incremental checkpoint (supersedes prior FPGA status)
- F05.0 Gowin bitstream generated: 7185 logic, 4040 CLS (94%), 25/26
  BSRAM, ordinary hold clean. Ordinary setup and PHY recovery open.
- F05.1 completes frozen APU sound features and targets the two failing
  ordinary clock paths. 416807 exact Studio samples; all 17 envelopes;
  528/562 worst observed render cycles; 1600 end-to-end APU/I2S frames
  without underruns; all six concurrent video frames still exact.
- F05.1 ZIP is the current simulation-validated development candidate.
  F05.0 is a successful fit with incomplete envelopes and setup
  violations, not a fully qualified fallback. No physical tests yet.
- Next: actual F05.1 Gowin resource/timing review, optimize if needed,
  then timer/PIC interrupt subsystem, storage/SD boot BIOS, RP2040
  peripherals and Studio debug/upload bridge. Preserve 2-layer A25 and
  frozen software contract. Continue manufacturer review separately.

# F05.5.1 candidate
Based on F05.4.4a. Only functional RTL change: sprite row/column flip arithmetic in rtl/ahn8_vdp_bitmap_scanout.v, replaced with XOR masks. Exhaustive mathematical check: 64 combinations per axis (all four-bit coordinates, sizes and flip flags), zero mismatches. No HDL simulation or Gowin build performed. No intended latency or interface changes. F05.4.4a remains fallback.
