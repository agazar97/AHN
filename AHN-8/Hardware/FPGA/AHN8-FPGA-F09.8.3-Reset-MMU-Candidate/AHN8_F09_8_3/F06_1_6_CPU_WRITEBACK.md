# AHN-8 F06.1.6 — CPU writeback and address sharing

Open AHN8_F06_1_6.gprj in Gowin. Rebuild synthesis and place & route with the F06.1.5 settings and keep the previous project as a fallback. Only rtl/ahn8_cpu.v changed in the active file list. The generated ISA format table, ALU, interrupt controller, clocks, pins, SDC and audio/sprite demo remain unchanged.

## CPU changes

- Select even and odd writeback bytes before distributing them to the four register pairs. The exchange return port retains priority on an overlapping destination. Byte swaps within a pair still update both bytes on the same edge.
- Use the existing source pair selector for byte indexing. Both select bits 4 and 3 of the instruction selector. Word operations use bits 5 and 4.
- Share a signed displacement adder across relative branches, CALLR, ADJSP, indexed and stack-relative memory operations. BOUND clears the low immediate before fetching a new instruction, so displacement-free indexed addressing adds zero. Absolute memory addressing bypasses the adder.
- Use one stack increment/decrement path. A single address register holds the current memory base, call target or interrupt vector. Only one operation is outstanding. All interrupt vectors are even, so the high-byte fetch sets address bit zero.
- Opcode family decoding relies on format validation before EXEC. Review the family tests if future ISA extensions add opcodes in groups 1 through 6.

## Validation

From the project directory with Verilator 5.054 and C++20, run the following.

- bash tools/run_cpu16.sh
- bash tools/run_tests.sh
- bash tools/run_audio_tests.sh

The CPU comparison instantiates the F06.1.5 CPU with just its module name changed, alongside the candidate. Both use the unchanged ALU. It compares all external CPU outputs before and after each clock edge, including the bus, event metadata, architectural registers and interrupt state. It covers every opcode and second-byte combination with seeded operands, variable slot timing, stalls and debug holds, plus directed interrupts, flags, wraparound and randomized streams. This is a finite simulation against the previous RTL. It does not establish exhaustive equivalence or independent Studio conformance.

Current logs are under validation/F0616. Earlier logs are historical. Vendor-stub top lint retains the MMU width and timer case warnings. No new Gowin bitstream or board qualification is included.

## Routing comparison

The F06.1.5 CPU used 1129 direct LUTs, 1177 including the ALU, and 221 registers. The full design used 7345 logic units, 3998 CLS, 3400 registers, 24 BSRAM and 1.5 DSP units. Check both hierarchical and whole-design numbers. The 150–250 logic savings goal is unverified.

Inspect opcode-to-register writeback, relative address generation and CPU state to timer phase logic. Check system Fmax against 28.433 MHz (27 required) and serial Fmax against 143.025 MHz (126 required). Previous ordinary setup slack was +0.945 ns and hold was +0.361 ns. PSRAM reset recovery remains open at a baseline of -2.608 ns.
