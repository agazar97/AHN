# AHN-8 optimization reference — v2.1.0
## 1. Optimization profiles and interface

The AHN-8 toolchain now supports five optimization profiles on the same ISA v1.0 and calling convention. The C compiler performs transformations before object relocation; the assembler and linker produce ordinary AHN-8 machine code. Neither an emulator shortcut nor a CPU change is required. O1 remains the default to preserve previous build behavior.

| Profile | Objective and implemented strategy |
|---|---|
| O0 | Baseline. Original instruction selection and constant folding; useful for diagnostics and source-level comparison. |
| O1 | Conservative local instruction selection, direct RHS loads, short shifts, cheap multiplications, direct branch comparisons. |
| O2 | Balanced. O1 plus reachability pruning, runtime entry-point selection, branch relaxation, constant integer arithmetic and wide-word optimizations. |
| O3 | Speed-oriented. O2 plus loop rotation, more shift unrolling and selected constant-multiplication strength reduction. |
| Os | Size-oriented. O2-style optimizations without the O3 speed expansions; shared wide-copy routines replace repeated sequences. |

Select O0, O1, O2, O3 or Os from Studio's toolbar. Changing the setting invalidates the previously loaded C build. Click Compile, then Run. The Stats tab displays ROM span, static RAM, actual retired instructions and observed stack/frame peaks. The selection applies to C source, projects, Build SD and A8X exports. It is session-local; saved project format is unchanged.

```text
Ahn8.Cli.exe compile examples/optimization-benchmark.c -O3 --artifacts
Ahn8.Cli.exe run examples/math-library.c -Os --max 20000000
Ahn8.Cli.exe compile main.c -O2 -c -o main.a8o
Ahn8.Cli.exe link main.a8o -O2 -o main.bin
```

Public C# callers can use OptimizationLevel.O0, O1, O2, O3 or Os via the new enum overloads of CCompiler, ProjectCompiler and RuntimeLibrary. The existing bool optimize overload still maps false to O0 and true to O1. A8O-1 remains the object format. Link flags select the optimization level of automatically generated runtime objects; they do not recompile supplied A8O files. Mixed-profile builds report Mixed.

### 2. O2: target-specific instruction selection

| Transformation | Implementation and correctness boundary |
|---|---|
| Constant masks | Byte immediate AND, OR, XOR, NOT, zero and all-ones identities. Operand is still evaluated. |
| Constant shifts | Replace complete bytes first, then execute carry-propagating residual bit shifts. Preserve masked shift counts and signed right-shift fill. |
| Constant multiplication | Powers of two become shifts; wide multiplication by zero preserves evaluation and clears the private temporary. |
| Constant division/remainder | Unsigned power-of-two division becomes shifts; remainder becomes a mask. Narrow signed positive power-of-two division biases negative inputs to preserve truncation toward zero. |
| Wide addition/subtraction | Add/subtract literal 16-bit words in the private snapshot, preserving carry/borrow; no RHS frame temporary required. |
| Literal construction | Repeated words share the loaded immediate register value. |
| Direct wide snapshots | O2/O3 use indexed frame and absolute word loads/stores when offsets fit; the original private snapshot semantics remain intact. |
| Pointer indexing | Scale variable offsets by power-of-two element sizes using doubling instead of a multiply helper. |
| Branch predicates | Compare-to-zero branch directly after OR; no unnecessary literal load. |

All operations use the existing 8-bit register file, 16-bit register pairs and AHN-8 carry semantics. Wide values retain their byte layout, private frame-backed snapshot representation and ABI return convention. Signedness, arithmetic traps and original operand evaluation are preserved. No floating-point reassociation, unsafe reciprocal or fast-math transformation is enabled.

### 3. Reachability and branch relaxation

O2, O3 and Os walk the parsed function call graph from roots. For ordinary user object modules, every public function definition and every global initializer remains a root; only unreachable private functions are omitted. Unreferenced imports are omitted too. Exported user functions remain available for other translation units or assembly. Global data, including local-static storage and existing literal pools, may remain even if associated code is removed.

Bundled runtime families are different: the unresolved imports determine required public entry points. The compiler retains those functions and their transitive calls. A fixpoint expands a family's required entry set if another runtime object introduces a new import. Each specialized family is cached by profile and entry set. This reduces unused math and conversion code without modifying the public ABI. Precompiled A8O objects are not section-garbage-collected or recompiled.

Branch relaxation uses offsets returned by the assembler on the original longer generated layout. A local absolute JMP may become a two-byte JR when displacement fits signed rel8. A conditional branch that skips an absolute JMP may become one inverted conditional branch if its destination is within range. Numeric skip pairs are treated atomically. The compiler reassembles the changed text and derives final source maps and relocations from that assembly. The pass is conservative and does not assume that a near branch will remain near after arbitrary linker changes.

### 4. O3 and Os strategies

**O3 loop rotation.** A pre-tested loop with a condition enters via a jump to its test at the bottom, branches to the body when the condition is true, and otherwise falls through. It avoids an unconditional backward jump on each successful iteration. Continue transfers to the next expression/test; break and user labels retain their defined behavior. The condition is evaluated exactly once per logical test. Source stepping may visit lines in a different order because code layout changes.

**O3 speed expansions.** More short residual shifts are unrolled, and narrow multiplications by selected 2^k +/- 1 constants (3, 5, 7, 9, 15, 17) use doubling plus addition or subtraction. The operand is evaluated once. Such expansions may increase ROM footprint relative to O2.

**Os shared copies.** Repeated 4-byte and 8-byte copies use local helper subroutines preserving RP0/RP1 address pairs and clobbering RP2 as before. CALL/RET can add execution and hardware-stack overhead in exchange for ROM savings. When only few copies exist, a helper can be larger than the original sequence. Os is a size-oriented heuristic, not a proof of globally minimal code.

### 5. Measured benchmark results

The ROM values exclude the reserved 4 KiB prefix and are measured from the actual linked flat image. Retired counts are guest instructions from reset to HALT, not host wall-clock times or hardware cycle counts. The benchmark checks returned values and user global bytes across fitting profiles and verifies exact reassembly. O0/O1 use their original selection behavior as comparisons.

| Example | O1 ROM / retired | O2 ROM / retired | O3 ROM / retired | Os ROM / retired |
|---|---|---|---|---|
| fibonacci.c | 168 B / 367 | 160 B / 366 | 160 B / 355 | 160 B / 366 |
| maze.c | 984 B / 23,669 | 945 B / 23,076 | 950 B / 21,895 | 945 B / 23,076 |
| wide-numbers.c | 3,635 B / 193,595 | 3,397 B / 118,631 | 3,397 B / 115,869 | 3,028 B / 118,712 |
| floating-point.c | 12,622 B / 475,173 | 11,781 B / 318,647 | 11,884 B / 304,074 | 11,400 B / 318,771 |
| math-library.c | 25,912 B / 2,032,900 | 18,974 B / 1,510,220 | 19,097 B / 1,437,227 | 16,637 B / 1,511,121 |
| Optimization benchmark | 1,140 B / 206,320 | 923 B / 45,758 | 906 B / 36,758 | 849 B / 46,964 |
| Advanced math | ROM limit | 24,279 B / 3,785,672 | 24,402 B / 3,623,503 | 20,586 B / 3,787,672 |

Full O0 results, all 10 workloads, stack/frame peaks, return codes and optimization counts are in M8C6.4-BENCHMARKS.csv.

The advanced-math example combines sine, cosine, hypot, logarithm and exponential in one application. O0/O1 exceed the 28 KiB program region; O2/O3/Os fit and return 42. The compiler does not remove overflow diagnostics or bypass the memory map.

### 6. Verification and boundaries

Tests execute actual compiled instructions using the same emulator. They include signed and unsigned 16/32/64 constant expression boundary vectors, arithmetic against host reference results, floating-point exact operations and special values, math and runtime differential cases, local-static debugging, A8O serialization/reassembly, mixed profile linking, byte-level volatile/MMIO trace equivalence, division-by-zero fault preservation, goto and loop control, and computer BIOS services at all levels. See the supplied validation log and benchmark CSV for the actual recorded results.

Debugging remains available at O2/O3/Os. Some instructions have no source line (helper code), unreachable functions have no breakable instructions, branch relaxation can remove instructions, and rotation can change line stepping order. For the most direct one-source-to-many-instruction debugging mapping, select O0/O1. Breakpoints still bind to emitted instructions.

Limits: there is no general SSA optimizer, global register allocator, arbitrary function inlining, vectorization, profile-guided optimization, general loop unrolling, cross-module LTO or full program dead-data elimination. Optimization does not promise a monotonic speed or size improvement for every source. MMIO access ordering is preserved by these passes, but accelerated software is not cycle/timing-identical to earlier builds. The existing fixed rounding and approximate transcendental-math limits are unchanged.

The release contains a self-contained Windows x64 portable build; the managed regressions run under .NET 10 on Linux. Native Windows and FPGA acceptance remain open. The stable release includes an offline Windows x64 installer.
