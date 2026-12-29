# F09.7.5 — APU packed DSP arithmetic candidate

Baseline: F09.7.3, the best routed area candidate (8387/8640 logic,
4307/4320 CLS, 25/26 BSRAM, 1.5/10 DSP; setup slack +0.748 ns).
F09.7.4 is not inherited: its ROM consumed the last BSRAM without
reducing CLS. The debugger therefore returns to the F09.7.3 implementation.

Only production RTL changed: rtl/ahn8_apu_f050.v.
No new states, registers, clock domains, BSRAM, pin changes, or interface
changes are intended. CPU, MMIO, timer, video, SD, expansion SPI/I2C/GPIO,
debugger, ROMs, FPGA options and constraints are byte-identical to F09.7.3.
This is not a new general-purpose UART implementation.

## DSP packing

Explicit Gowin ALU54D primitives in combinational bypass mode, unsigned,
default operation mode 0, ACCLOAD=0 (no accumulation), addition selected.
No variable cascade operands or clocked DSP pipeline are used. See UG287E,
section 4.1 (https://cdn.gowinsemi.com.cn/UG287E.pdf). Default mode is
intentionally used rather than spelling the mode parameter (documentation
versions have inconsistent names). All eight bypass/add parameters are set.

* gain_dsp: [16:0] unsigned gain fold; [34:17] signed gain correction;
  bit 35 absorbs possible carry; [52:36] signed additive synthesis sum.
  Fold operands are each 16 bits, so their sum cannot cross into bit 17.
  Gain correction is sign extended from 17 bits to 18; its +1 may overflow
  the unsigned 18-bit lane but cannot carry beyond bit 35.
* phase_dsp: [24:1] shared phase/envelope/mix adder result; bit 25 absorbs
  potential carry. Using (2*A+1)+(2*B+cin) embeds cin without a third input.
  [45:26] contains mix rounding before the original signed right shift.
  The maximum low-lane sum is 2^26-2, so the upper lane is independent.

Both DSP outputs are combinational. The gain block feeds the phase block
in the mix addition states, but no reverse dependency is introduced.
All sequential assignments and the original add operand mux/carry conditions
are unchanged. Audio numerical precision and envelope scheduling preserved
by construction; vendor timing and complete cycle equivalence remain untested.

## Local validation

* python tools/dsp_subset0975.py: source-derived packed concatenation and
  output-slice evaluation in C++, independent arithmetic oracle.
  Exhaustive mixer and gain inputs; edge and random other inputs.
* python tools/apu_subset0973.py: historical baseline F09.7.3 DDA regression,
  now explicitly uses the frozen F09.7.3 RTL reference. Not a new DSP test.
* python tools/check_clock_binding.py and tools/check_mmu_declarations.py.
* tools/run_apu0975.sh: Verilator full cycle-by-cycle comparison with F09.7.3
  and frozen stereo samples (behavioral DSP path); not run here.
* tools/run_dsp_vendor0975.sh: optional direct vendor ALU54D simulation using
  the installed vendor primitive library; not run here.
  The default FPGA path instantiates the vendor primitive. Verilator uses
  portable behavioral addition; other simulators can define
  AHN8_DSP_BEHAVIORAL for the same model if needed.

No Verilator/Icarus/Gowin tool installed in the current environment.
No vendor simulation, synthesis, placement, timing or hardware validation
has been performed for F09.7.5 yet. Packed math tests do not validate
primitive implementation or actual propagation delay.

## Gowin acceptance

Open AHN8_F09_7_5.gprj. Use identical Gowin version, part, and options to
F09.7.3; Clean & Rerun All. Confirm two ALU54D instances are recognized
and mapped as hard DSP arithmetic. The synthesis and P&R reports must show
fewer CLS than 4307, all five constrained clocks meeting timing, and zero
violations in setup/hold/recovery/removal; confirm 25/26 BSRAM and unchanged
I/O. Check any warnings and output bitstream. DSP increase is intentional,
resource savings are not guaranteed. If either DSP path fails timing or
packing, do not flash this candidate; keep F09.7.3 and inspect reports.
