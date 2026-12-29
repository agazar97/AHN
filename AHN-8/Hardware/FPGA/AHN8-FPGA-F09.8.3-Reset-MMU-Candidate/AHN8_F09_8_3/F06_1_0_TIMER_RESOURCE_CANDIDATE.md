# F06.1.0 — timer/PIC resource optimization candidate

Baseline: F06.0.0 Studio 2.3.2 TimerPIC Candidate, synthesized and routed in
Gowin V1.9.11.03 Education on GW1NR-LV9QN88PC6/I5. This is a new candidate,
not a replacement for the existing bitstream. Only functional RTL changed:
`rtl/ahn8_timer_pic.v`. Board top, clocks, SDC/CST, CPU, PSRAM, graphics,
audio, MMU wiring and Studio-visible registers are unchanged.

## Changes and invariants
- Four timers still advance simultaneously on each exact 1 us tick.
- Store only implemented CONTROL bits and the sanitized 3-bit prescaler.
- Replace 14-bit active divisor storage with 3-bit active prescaler code.
- Change elapsed phase into remaining phase (period-1-elapsed), testing zero
  instead of subtracting a variable divisor and comparing wide operands.
  Select period code before decoding reload; start/restart uses a common
  selected prescaler decode. New programmed prescaler takes effect at the
  same start or periodic expiration as before.
- Remove redundant staged high byte (identical to committed reload high).
- Retain only high byte of COUNT snapshot and upper 24 bits of millis
  snapshot; reads of the low bytes always use the live count and latch
  the remaining bytes, exactly as F06.0.0.
- Return constant zero at PIC high-byte registers 0x81/0x85; remove
  snapshots of high bytes of eight-bit values. Explicit millis byte slices
  remove implicit truncation. Preserve all eight writable mask bits.
- Retain ordering of tick, snapshot and committed writes (nonblocking RHS
  samples old state). Running, periodic, reload-zero, W1C, repeated
  restart/stop and reset behavior are intended unchanged.

Raw declared state reduction is 156 timer/millis bits, plus 18 redundant PIC
snapshot bits. Gowin already pruned some redundant storage in F06.0.0;
do not interpret these counts as expected physical FF or LUT savings.
The intent is to simplify arithmetic and muxing; actual mapping may differ.

## Measured baseline (F06.0.0)
Logic 8162/8640, CLS 4279/4320, registers 3920/6771, BSRAM 24/26,
DSP 1.5/10. Timer/PIC hierarchy: LUT 745, ALU 35, register 288,
distributed RAM 32. Ordinary setup +0.081 ns; hold -0.302 ns; recovery
-1.435 ns. Timing is not closed. No exceptions or clock changes added.

## Validation
- Passed locally: 888,880 exhaustive abstract prescale state transitions across
  all five divisors, tick, running, expiration and periodic combinations;
  65,536 snapshot byte decomposition cases; project path/XML check;
  bash syntax check. This is mathematical/source-level checking, not RTL
  simulation or a measured synthesis result.
- Added exact F06.0.0 RTL (module renamed) under sim/ only, and a cycle-level
  differential bench with output/state checks, all 256 addresses, simultaneous
  running timers, 10 ms prescaler, staged writes, reprogramming, 100,000
  pseudo-random cycles and reset. Run `bash tools/run_timer_pic_equivalence.sh`
  with Icarus installed. Also run `bash tools/run_timer_pic_test.sh`.
  These HDL tests were not run locally; no simulator installed.
- Existing historical validation results are NOT F06.1.0 verification.
- In Gowin open `AHN8_F06_1_0.gprj`, synthesize and place/route. Compare
  total logic/CLS/BSRAM, timer hierarchy and setup/hold/recovery to baseline.
  Run all previous functional regressions before accepting.
- If area increases or regressions/timing worsen, retain F06.0.0 and revise.
  Do not disable functions or blanket-cut timing paths. The original timing
  issues and physical bring-up remain pending.

Next incremental step: review actual resource savings before deciding whether
further timer optimization or another module (MMU/CPU/APU) offers more benefit.
