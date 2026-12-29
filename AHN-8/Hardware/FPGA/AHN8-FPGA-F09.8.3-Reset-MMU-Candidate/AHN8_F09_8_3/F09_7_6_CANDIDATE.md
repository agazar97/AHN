# F09.7.6 — packed CPU DSP arithmetic candidate

Baseline F09.7.5 passed Gowin synthesis, P&R, and bitstream generation:
8304/8640 logic; 4287/4320 CLS (33 free); 3490 registers; 25/26 BSRAM;
3.5/10 DSP; 42 I/O; setup +0.305 ns, hold +0.363 ns, recovery +0.524 ns,
removal +1.694 ns. F09.7.6 is an isolated CPU arithmetic experiment.

Only production RTL changed: rtl/ahn8_cpu.v and rtl/ahn8_alu.v.
The current APU, debugger, storage, timer, video, SPI, I2C, GPIO,
ROMs, vendor sources, IP, options and constraints are byte-identical.
No CPU pipeline or instruction timing change, clock change, new state,
new register, new BSRAM or I/O is intended. General-purpose UART remains
unimplemented. The legacy ahn8_alu module is retained byte-for-byte for
standalone/older testbenches; production CPU uses ahn8_alu_packed.

## Datapaths

Two additional hard combinational ALU54D instances, configured exactly
as the two successfully mapped F09.7.5 APU ALU54D instances. The new
private wrapper is in ahn8_alu.v; it uses the original project's portable
behavioral model for Verilator (or AHN8_DSP_BEHAVIORAL when explicitly
defined). The hardware path instantiates the Gowin primitive by default.

### Datapath DSP (three sums)
- [17:1]: original 17-bit ALU sum (8/16-bit add, ADC, subtract, SBC,
  comparison, increment, decrement). Compute 2*ax+1 +
  2*(ay XOR submask)+(carry_in XOR sub), so the output preserves all
  original carry/borrow and flag logic. Maximum low lane = 262143,
  no carry beyond bit 17.
- [33:18]: relative address (relative_base + sign-extended displacement).
  Bit 34 is overflow guard. This preserves wrapping for branches,
  indexed and stack-relative addressing.
- [50:35]: stack step (SP + 1 or SP + 0xffff modulo 65536).
  Bit 51 absorbs carry.

### Address DSP (three sums)
- [15:0]: PC+1, bit 16 guard; used in all four existing fetch commit states.
- [32:17]: memory address + MEM_HI, bit 33 guard; byte bus request unchanged.
- [49:34]: software INT vector 6+2*lo, no overflow possible.
  Bits 53:50 unused.

The existing opcode decoding, logical operations, flag equations, sequential
state assignments, writeback conditions, interrupt/return flow and bus commit
conditions stay unchanged. The only modified sequential RHS expressions
are the original PC increment and software INT vector. No accumulator or
DSP input/output registers are enabled. There is no combinational dependency
between these two DSP units; each consumes registered CPU values and
existing combinational operand selects.

## Validation

- tools/cpu_dsp0976.py translates the actual selected original and new
  combinational ALU code, packed concatenations, result slices, and flags
  into fixed-width C++ with modeled 54-bit DSP addition. Also compares
  address lanes to an independent arithmetic oracle. Verifies signed byte
  displacement at every address, both stack directions, all ALU opcode and
  byte combinations with carry/interrupt, all 16-bit X values with corner
  Y patterns, all PC/address increments, every INT vector, random vectors.
  It is not a full RTL simulator or formal equivalence tool.
- tools/dsp_subset0975.py repeats the unchanged APU packed arithmetic test.
- tools/check_clock_binding.py and tools/check_mmu_declarations.py pass.
- tools/run_cpu0976.sh: full cycle-by-cycle CPU comparison with frozen
  F09.7.5 reference; includes randomized CPU slot, stalls, opcode and
  selector sweeps, interrupt and debugger tests. Not run locally.
- tools/run_dsp_vendor0976.sh: optional direct ALU54D primitive simulation
  with installed vendor library. Not run locally.

No Verilator/Icarus/Gowin tool installed locally. Hardware primitive
behavior, placement, timing, complete CPU simulation and hardware testing
of F09.7.6 remain outstanding. See validation/F0976 for exact logs.

## Gowin acceptance
Open AHN8_F09_7_6.gprj. Use same device, options, constraints and Gowin
version as F09.7.5. Clean & Rerun All. Confirm four ALU54D instances in
total (two existing APU plus two CPU), expected 5.5/10 DSP if both units
are mapped and counted as before, 25/26 BSRAM, 42 ports, and CLS below
4287. Check all clock domains plus setup/hold/recovery/removal; CPU
critical paths may change because DSP routing differs from carry chains.
Do not flash if placement, timing or other checks fail. If there is no
net resource improvement, return to F09.7.5 and consider isolating just
one DSP as a follow-up candidate.
