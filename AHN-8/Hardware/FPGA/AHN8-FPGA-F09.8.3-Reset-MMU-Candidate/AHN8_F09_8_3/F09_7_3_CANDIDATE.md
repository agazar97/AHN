# F09.7.3 — scheduled envelope DDA adder sharing

Baseline is the successfully routed F09.7.0. Only production RTL change:
rtl/ahn8_apu_f050.v. CPU/ALU, SPI, other peripherals, all clocks, constraints,
ROMs, vendor sources, IP, project options and port mapping are unchanged.
Fix inherited F09.7.0 references in two test scripts.

## Datapath change
Existing envelope update used dedicated 18-bit error accumulation, 18-bit
conditional subtraction and 16-bit amplitude increment/decrement. Use the
existing 24-bit phase/mix/entry arithmetic in three mutually exclusive states:
- ENV_WAIT: biased error addition; retain low 17 bits and one carry flag.
- LEVEL_MUL: if carry, subtract duration, modulo 17 bits.
- ENV_ADV: update amplitude, modulo 16 bits, with the original step/direction.

The envelope error is now updated internally before ENV_ADV, but after
ENV_MUL has consumed amplitude. Error is not externally readable; its next
use is the SAVE RAM writes. The update guard matches the old DDA branch:
not OFF or SUSTAIN, remaining not one. Terminal stage entry/decay, commands,
save sequence, all coefficient RAM reads, DSP input slots and state transitions
unchanged. No added cycles, no change to voice count or sample rate intended.
One private carry flip-flop added. No added BSRAM/DSP resources intended.
The expanded input mux could offset savings; resource result is empirical.

## Validation
Locally run python3 tools/apu_subset0973.py (requires g++).
It translates the actual selected unsigned add/mux expressions and
nonblocking DDA updates to C++ with fixed width, comparing old/new and an
independent arithmetic oracle. For ENV_ADV the enclosing update guard is
explicitly modeled; inactive and terminal stage transitions themselves are
unchanged and not simulated by the subset translator. No whole APU simulation
or formal equivalence. No actual output audio samples verified for this new
candidate yet. Historical golden tests and logs are baseline results.

A new standard simulator harness is included but not run here (Verilator
unavailable):
  bash tools/run_apu0973.sh
  bash tools/run_audio_tests.sh
  bash tools/run_spi_audio0970.sh
  bash tools/run_tests.sh
  python3 tools/check_clock_binding.py
The new harness loads the frozen emulator fixture and compares APU outputs
and ready/initialized/sample_valid on every clock with F09.7.0. It also
compares read data when ready. Build and run before final acceptance.
Re-check sample render deadline 562 cycles, previous maximum 528.

## Gowin acceptance
F09.7.0 baseline: logic 8418/8640, CLS 4308/4320, FF 3489, BSRAM 25,
DSP 1.5, ports 42; setup +0.789 ns, hold +0.566 ns, recovery +0.524 ns,
removal +1.670 ns. Verify all slacks and clocks. Target an actual net decrease
in CLS, with no features lost. Retain F09.7.0 as fallback and F09.7.2 as an
alternative timing experiment. No mapped area or timing numbers claimed here.
