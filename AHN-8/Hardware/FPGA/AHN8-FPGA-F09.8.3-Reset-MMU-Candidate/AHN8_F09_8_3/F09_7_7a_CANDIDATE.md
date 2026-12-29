# F09.7.7a — CPU bus-address DSP isolation

F09.7.7 had improved resource use (8096/8640 logic; 4237/4320 CLS,
83 free; 3491 registers; 25/26 BSRAM; 7.5/10 DSP; 42 I/O) but
failed setup with -1.897 ns and 18 violated endpoints at clk_27m.
Gowin timing_paths identifies the worst path:
cpu/op_6 -> ALU operand/register mux -> datapath_dsp ->
CPU request address -> MMU physical-address CE.
The stack-step lane of the packed ALU shares primitive timing arcs
with the complex opcode/operand-driven inputs even though arithmetic
lanes are independent. Changing placement may affect this path too.

F09.7.7a is based on F09.7.7 and retains both timer DSP optimizations.
F09.7.6 remains the previous timing-passing fallback.

## Exact change
Swap the stack-step and software INT-vector lanes between the two
existing CPU DSP instances. No new arithmetic, sequential state,
pipeline stages, DSPs, BSRAM, clock domains or pin changes.

* ALU datapath DSP: [17:1] ALU sum, [33:18] relative address,
  [50:35] software interrupt vector 6+2*lo. Its outputs now feed
  architectural register writeback and registered address setup only.
* CPU address DSP: [15:0] PC+1, [32:17] memory word-byte address + MEM_HI,
  [49:34] SP + stack_delta. Bits 16,33,50 are overflow guards.
  It consumes PC, address, SP and local state-derived increment/decrement
  values. No opcode decode or register-file mux is connected to it.
* Stack delta and interrupt vector consumers remain on the same edges.
  Opcode decode, flags, CPU event timing, state and bus logic are unchanged.

Same hard-ALU wrapper as F09.7.6 and F09.7.7. No timing exceptions
added, no frequency reduction. Expected total remains six ALU54D
instances (7.5/10 DSP), but area and timing changes are empirical.

## Validation
tools/cpu_dsp0977a.py compares exact old/new packed ALU/address modules
using a fixed-width C++ translation of the selected Verilog arithmetic
and a modeled 54-bit add. Checks all 256 opcodes and 8-bit operand
combinations with carry/interrupt, full 16-bit X domain with ten corner Y
patterns, all signed byte displacements, all stack pointer values and
directions, PC/memory address increments, every INT vector, random data.
Checks identical CPU source before and after the interconnect block,
and no opcode or register-file mux input to the address DSP.

tools/run_cpu0977a.sh is a full cycle comparator including bus stall,
interrupts, opcodes, debugger operations, and retirement against frozen
F09.7.7 CPU and packed math. Not run here (Verilator unavailable).
tools/run_dsp_vendor0976.sh remains the vendor primitive test for the
unchanged CPU DSP wrapper. Not run here (Icarus/vendor model unavailable).

Re-ran timer and APU arithmetic subset tests, and clock/pin and MMU
declaration checks. Historical CPU F09.7.6 arithmetic subset runner
now uses its frozen exact CPU files, retained in baseline/F0977_CPU.

Only production RTL changed: rtl/ahn8_cpu.v and rtl/ahn8_alu.v.
All other production RTL, project XML, constraints, IP, demo ROMs,
Pico code and vendor sources are unchanged.

## Gowin acceptance
Open AHN8_F09_7_7a.gprj, use same device/options, Clean & Rerun All.
Check zero timing violations (setup, hold, recovery, removal), all five
clock domains passing, unchanged 7.5 DSP and 25 BSRAM, and CLS headroom
near the F09.7.7 value. In particular inspect any remaining CPU->MMU
critical paths: this structural separation removes the problematic
ALU-to-stack dependency but actual path and routing improvement require
Gowin validation. Do not flash a timing-failing candidate.
