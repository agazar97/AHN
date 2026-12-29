# F09.7.7 — packed timer/PIC DSP arithmetic candidate

Baseline F09.7.6 passed Gowin synthesis, P&R and bitstream generation:
8235/8640 logic; 4261/4320 CLS (59 free); 3490 registers; 25/26 BSRAM;
5.5/10 DSP; 42 I/O; setup +0.165 ns, hold +0.558 ns, recovery +0.524 ns,
removal +1.407 ns. The CPU->MMU path has little setup margin.

Only production RTL changed: rtl/ahn8_timer_pic.v. CPU/ALU, APU,
debugger, storage, video, SPI, I2C, GPIO, clocks, pins, options, constraints,
ROMs, IP and vendor sources are unchanged. General-purpose UART is not yet
implemented. No new state, register, BSRAM or I/O is intended.

## Two additional hard ALU54D instances

Countdown DSP:
- [13:0] phase decrement, bit 14 guard;
- [30:15] live count conditional decrement, bit 31 guard;
- [47:32] selected visible-count conditional decrement, bit 48 guard.
Each lane adds the modulo-width all-ones operand when decrementing.
Each guard absorbs the maximum possible carry so no lane affects another.
The original reload and valid/pending/auto_load bypass muxes are unchanged.

Timebase DSP:
- [4:0] microsecond divider +1, bit 5 guard;
- [15:6] millisecond phase +1, bit 16 guard;
- [48:17] 32-bit milliseconds +1, bit 49 guard.
Original sequential gating and exact 27-clock/1000-microsecond rollover
are unchanged. Both DSPs use the same primitive configuration successfully
mapped for F09.7.5 and F09.7.6: combinational bypass, mode 0, ACCLOAD=0,
no pipeline registers.

The default path is hardware. Verilator uses the packed behavioral add.
The legacy Icarus scripts explicitly select a four-state lane-aware
model for countdowns, because uninitialized RAM in an unused independent
lane can pessimistically contaminate the entire Verilog '+' result.
This simulation-only option is not set by the Gowin project.

## Validation

tools/timer_dsp0977.py: translates exact hardware-path packed arithmetic
and slices into fixed-width C++; compares with independent modular
arithmetic and gated timebase transition oracles. Verifies all six
arithmetic consumer bindings and exact parent source after reverting
the six arithmetic operations. This is not a full RTL simulation.
tools/run_timer0977.sh: cycle-by-cycle comparison with frozen F09.7.6
reference, including all timer live registers (when valid), pending
writeback, MMIO, IRQs and snapshots. Not run locally.
tools/run_dsp_vendor0977.sh: optional direct vendor ALU54D simulation.
Not run locally. Neither Verilator, Icarus nor Gowin is installed locally.

Existing F09.7.5 APU and F09.7.6 CPU source-derived arithmetic regressions
re-run; static clock/pin and MMU declaration checks also pass.
See validation/F0977 for logs.

## Gowin acceptance
Open AHN8_F09_7_7.gprj. Use same device, options, constraints and Gowin
version as F09.7.6; Clean & Rerun All. Confirm six ALU54D instances total
(two APU, two CPU, two timer), expected 7.5/10 DSP if mapped as before,
25/26 BSRAM, 42 I/O, CLS below 4261 and all timing checks passing.
The timer's MMIO read path now includes DSP routing; check setup
especially carefully, along with existing CPU->MMU margin.
No savings or timing closure guaranteed until Gowin results.
If timing or packing deteriorates, retain F09.7.6 and isolate the
timebase DSP (or countdown DSP) in a follow-up rather than waive timing.
