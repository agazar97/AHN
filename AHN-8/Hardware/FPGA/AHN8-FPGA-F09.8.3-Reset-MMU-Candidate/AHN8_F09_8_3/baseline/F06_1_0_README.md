# F06.1.0 — Timer/PIC resource candidate

Open AHN8_F06_1_0.gprj in Gowin. See F06_1_0_TIMER_RESOURCE_CANDIDATE.md for current scope, measured baseline, tests and open gates. The material below is historical; older project filenames and validation logs are not evidence of this candidate passing.

# F05.4.4a candidate — counter widths
Based on F05.4.1. Only functional RTL changes: PSRAM age counter and MMU cold clear counter. Default age 16→12 bits; one-page clear 15→12 bits. Explicit zero extension preserves unsigned comparison and address semantics. State encoding, ROM, palette, bus sequencing and timeout thresholds unchanged. Age width falls back to 16 for timeout outside 4..65535. Static bound checks for 65532 timeout values and all 114688 clear addresses across 1..7 pages passed. No HDL simulation or Gowin build executed; historical logs are not candidate validation. Run existing core and video/audio regression suites and PSRAM timeout tests before acceptance.

---

# F05.4.1 candidate — resident program RAM reduction
Baseline F05.3.3. Board top PROGRAM_PAGES=1 instead of 2; MMU and all other functional RTL unchanged. Integration harness and core regression script use one page. Logical 0x1000–0x1FFF remains resident; 0x2000–0x2FFF moves to existing PSRAM path with identical physical address; overlay-off behavior unchanged. Upper program pages unchanged. Debug physical accesses to the relocated page now reach guest data, unlike resident RAM. External accesses incur arbitration/CDC/PSRAM latency. Cold PSRAM BIST clears backing memory; warm reset must retain it. Existing demo explicitly writes and reads 0x1FFF and 0x2000 and calls 0x1000. Run tools/run_tests.sh and tools/run_audio_tests.sh plus graphics regressions; compare retired throughput, dropped lines, sample timing and warm reset. Historical validation logs are not results for this candidate. No HDL simulator or Gowin available here. Expected 2 BSRAM recovered, not verified. Baseline 6914 LE, 3967 CLS, 26 BSRAM; target 24 BSRAM. Existing timing issues remain open.

---

# F05.3.3 candidate — envelope parameter and state addressing
Baseline: F05.3.1 (F05.3.2 reciprocal multiplier rejected for area). Shared envelope parameter mux, direct state RAM word encoding, grouped save address/write enable. No intended changes to state transitions, arithmetic, sample schedule, MMIO or RAM layout. Address mapping checked for both operators, all 16 voice encodings and relevant read/write states (320 checks). No HDL simulation or Gowin build performed. Existing validation logs are historical. Compare against F05.3.1: 7030 LE, 3981 CLS, 1642 APU logic, 26 BSRAM, 1.5 DSP. Run CPU and audio regressions before acceptance. Savings uncertain: synthesis may already share these expressions.

---

# F05.3.1 experimental candidate
Baseline F05.2.2. Reuse existing 24-bit phase/mix adder for ENTRY (3*time), DIV1 (negative duration), DIV3 and DIV4 (remainder subtraction). No state transitions, sample schedule, MMIO or memory changes intended. Carry-in added only for subtraction states. Algebra checked for all 256 entry times, all 131072 duration values and 100000 deterministic random subtraction pairs. This is not HDL simulation. Existing logs are historical. Run existing CPU and audio regressions and Gowin build; compare area and timing against F05.2.2. Revert if no net improvement or timing/functional regression.

# AHN-8 FPGA F05.1 — complete APU feature set

Target: Tang Nano 9K / GW1NR-LV9QN88PC6/I5, Gowin Education 1.9.11.03.
**Development candidate, functionally validated audio, not timing-qualified.**

F05.0 generated a valid bitstream on the user's machine, but did not close
all setup timing. F05.1 completes the frozen Studio v2.3.1 sound features
and addresses the principal audio timing path. The board remains A25.

## Build in Gowin

1. Extract into a separate version directory; open **AHN8_F05_4_1.gprj**.
2. Keep the existing top module `ahn8_tang9k_f04_top`, device, timing-driven
   placement and hold correction settings. No new vendor IP required.
3. Run Synthesize, Place & Route, and Generate Bitstream.
4. Return the entire `impl` directory, even if a stage fails.
   Inspect actual CLS/logic, BSRAM, DSPs, setup, hold, and recovery.
   Do not program hardware until fit/pins/clock/timing have been reviewed.
   If a narrow SDC object fails to resolve, return the log rather than
   deleting the constraint or suppressing whole clock domains.

## Audio functionality

- Frozen guest APU MMIO base F200: control, master gain, voice selection,
  active mask, voice registers 10..22 and noise registers 30..37.
  No change to Studio, SDK, BIOS, guest addresses, or A25 PCB.
- Eight simultaneous 2-operator FM/additive voices: 24-bit phases,
  exact signed sine table, 4.4 modulator ratio, FM depth, staged pitch
  commit/clamp, operator levels, volume, pan, signed clipping.
- Independent ADSR on both operators of each voice and noise: 17 total.
  Full 8-bit time parameters in 8 ms units (0..2.04 seconds per stage),
  16-bit envelope amplitude, exact sample-stepped attack, decay,
  sustain and release. Zero-time handling, live sustain, stage-entry
  parameter snapshots, retrigger, note-off from instantaneous level,
  kill/off/on priority, active-mask updates, pitch commit and noise-rate
  reset ordering, reset/mute.
- Noise 15-bit LFSR with rate control, ADSR, gate, pan and volume.
- Ordered CPU APU register accesses. Writes accepted on a sample tick
  take precedence; commands serialize ahead of pending renders.
  APU MMIO can stall while rendering; read completion is replayed when
  necessary. Other CPU memory/MMIO traffic can proceed independently.
  Tests compare the accepted-write/sample boundaries, not exact emulator
  instruction timing. Programs relying on absolute CPU-cycle ordering
  of sound writes are not yet qualified.
- Existing stereo PCM5102A output: P63 BCK, P76 LRCK, P77 DATA, 3.3V.
  Nominal 16-bit stereo at 48 kHz, BCLK 1.536 MHz, Philips I2S one-bit lead.
  HDMI remains video only. No added PLL, no motherboard changes.

## Implementation and timing changes

The seventeen envelopes share arithmetic and a state RAM; no parallel
bank of seventeen divide circuits. State + phases fit in a 256x32 RAM.
There is one parameter RAM and one combined quarter-sine/reciprocal ROM.
Exact corrected reciprocal division handles stage setup; signed
remainder/distributed steps generate the subsequent ramp. Gain division
is pipelined using a registered product and magnitude before the next
multiply operation, breaking the principal F05.0 audio feedback path.

The audio link still uses the existing 126 MHz video serial clock.
An LFSR interval timer and one-hot bit counters reduce serial logic
depth, maintaining 63 half intervals of 41 serial clocks and one of 42.
The fractional division has ~7.94 ns period-step granularity with a
nominal 27 MHz reference. DAC lock and audible quality require real
hardware qualification; this is not a dedicated low-jitter audio PLL.

Frame-start request crosses to system clock; stable bundled PCM and
tag return. The following frame consumes the result, or silence if
late. A new narrowly scoped PCM-tag capture constraint accompanies
the registered PCM eligibility logic. Verify actual post-synthesis
names and timing budgets. No broad timing exceptions added.
PLL loss resets link. A prepared frame may play before new silence on
warm reset.

Worst observed APU render 528 out of the shortest 562 system clocks;
combined APU-to-I2S test 503/562 on its directed workload. Real path
timing is a separate constraint from sample cycle count.

## FPGA capacity and review

F05.0 actual: 7185/8640 logic (84%), 4040/4320 CLS (94%), 25/26 block
RAMs (97%), 1/10 DSP, both PLLs. Ordinary setup was negative:
system -11.555 ns, Fmax 20.579 MHz vs 27 MHz; video serial Fmax
100.572 vs 126 MHz. Hold passed with +0.049 ns worst slack.
Vendor PSRAM recovery remains open.

F05.1 uses three independently inferred block RAMs in the APU and
adds shared envelope logic. Estimate up to 26/26 BRAM. Actual Gowin
CLS packing is uncertain and may fail, even though independently
mapped logic counts suggest a possible fit. The timing fixes are
structural, not confirmed by proprietary P&R. Further peripherals
will require careful resource recovery. No voice, sprite, memory
capacity or software feature was silently removed.

## Demo and validation

The full CPU/memory/sprite diagnostic is retained. The demo plays a
quiet 220/330 Hz stereo two-voice chord with nonzero ADSR and retains
the active-mask check. LEDs 2A indicate success, 15 failure. Hardware
audio uses the A25 line-output DAC, not the bare Tang board HDMI.

Results and reproducible commands: `validation/RESULTS.txt`,
`tools/run_audio_tests.sh`. Verilator 5.x and C++20 are only needed
for local simulation, not Gowin on the user's PC. Reference vectors
are pre-generated from frozen v2.3.1. To regenerate:
```
dotnet run --project sim/audio_golden_generator/Golden.csproj \
 -p:Ahn8Core=/absolute/path/Ahn8.Core.dll -- sim/audio_golden.txt
```

All 416807 standalone reference stereo samples match; the exhaustive
reciprocal arithmetic check, standalone I2S, actual APU-to-I2S and
six full guest/video frames (normal and stressed memory) pass.
The actual board audio subsystem is not signed off until Gowin
fit/timing and physical DAC/clock/analog tests pass.

## F05.2.2 candidate
See F05_2_2_CANDIDATE.md. Build AHN8_F05_2_2.gprj. Prior validation results are historical.

# F05.5.1 candidate
Based on F05.4.4a. Only functional RTL change: sprite row/column flip arithmetic in rtl/ahn8_vdp_bitmap_scanout.v, replaced with XOR masks. Exhaustive mathematical check: 64 combinations per axis (all four-bit coordinates, sizes and flip flags), zero mismatches. No HDL simulation or Gowin build performed. No intended latency or interface changes. F05.4.4a remains fallback.

## F06.0.0 candidate update

The F06.0.0 increment adds Studio v2.3.2 timer/PIC registers and CPU IRQ wiring. Read `F06_0_0_STUDIO_COMPATIBILITY.md` for the precise hardware/software gap analysis and validation status. The physical board top remains the F05 audio/sprite diagnostic, not a native BIOS boot image.
