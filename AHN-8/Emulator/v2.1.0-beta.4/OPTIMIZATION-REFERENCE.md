> **M8C.6.4 / Studio 2.1.0-beta.4:** O0, O1 (default), O2, O3 and Os are supported. See [advanced optimization reference](M8C6.4-OPTIMIZATION.md) for the current compiler and runtime behavior; earlier baseline descriptions below remain for context.

# AHN-8 compiler optimization 1.0.0

O1 is the default for flat C, relocatable C modules and new project builds.
O0 disables the newly introduced optimization selection; both levels retain
the compiler's original constant-expression folding. The Studio toolbar
O0/O1 selector marks C builds stale until rebuilt. CLI commands accept
`-O0` and `-O1`. Standard library objects built on demand use the selected
level. Linking precompiled objects never recompiles them and may report a
mixed optimization level. Optimization selection is session-local.

The first optimization pass works at code generation, not on arbitrary
post-linked bytes. It preserves ABI, vector layout, packed data layout,
side effects, original source maps and the instruction set.

- Simple scalar RHS loads use RP1 (or R2/R3) directly where encoding permits,
  replacing the hardware-stack spill, RP0 load, register move and restore.
  Signed byte loads are extended correctly; bool and complex expressions
  retain the conservative path.
- Small constant addition and subtraction use INC16/DEC16 instead of loading
  a constant and performing a two-register operation. Pointer constant
  offsets are scaled to the target element size at compile time.
- Constant multiplication by 0, 1, 2, 4 or 8 uses identity/zero or repeated
  doubling rather than a helper call. The operand itself is still evaluated,
  preserving side effects. Unsigned division and remainder by small powers
  of two use shifts or masks. Signed division retains its helper.
- Comparisons used directly as branch predicates reuse the comparison flags, avoiding materializing and testing a boolean register value. Comparison values used elsewhere retain the conservative path.
- Known short shifts are emitted directly. Larger or variable shifts retain
  the bounded loop.
- The existing frame-size calculation accounts for the reduced temporary
  stack peak; ABI frame slots and all object accesses remain intact.

No general register allocation, inlining, global value numbering, whole
program dead-code elimination, function-section garbage collection or
instruction scheduling is attempted. O1 is designed to be conservative,
with the O0 baseline available for diagnostics and equivalence testing.
Size and dynamic retired-instruction results depend on the input program.
