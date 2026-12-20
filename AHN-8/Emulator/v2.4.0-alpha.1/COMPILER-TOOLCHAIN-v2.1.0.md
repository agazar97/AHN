# 1. Toolchain overview

AHN-8 Studio 2.1.0 implements an instruction-level emulator, two-pass assembler, freestanding C compiler, relocatable linker and source debugger. The toolchain emits ordinary ISA v1.0 instructions; the firmware and library run on the guest. The current target has 16-bit byte addresses even for 64-bit arithmetic. This manual is the consolidated stable reference; earlier milestone PDFs are retained as development history, not competing current specifications.

The default optimization is O1 for compatibility. O2 is a good starting point for production, O3 for measured speed-critical code and Os for ROM-constrained programs. All are selected through the IDE or CLI. The ISA, BIOS ABI 1.1 and A8X1 remain unchanged.

| Input or output | Meaning |
|---|---|
| .c / .h | C translation units and target/project headers |
| .asm / .s | Native flat or relocatable assembly |
| .a8proj | Embedded ordered source project |
| .a8o | AHN8-A8O-1 relocatable JSON object |
| .bin | Native flat image including reset prefix |
| .A8X | A8X1 BIOS application payload |
| .img | Raw boot disk or A8B1 plus FAT32 |
| debug.json | AHN8-DEBUG-1 typed metadata |

# 2. Language, memory map and ABI

**Floating-point extension:** M8C6.2-FLOATING-POINT.md describes the contract for binary32 float and binary64 double and their arithmetic, conversions, ABI and debug semantics.

**Wide integer extension:** M8C6.1-WIDE-INTEGERS.md describes the contract for signed and unsigned 32/64-bit arithmetic, data model, literals, ABI and wide debugger metadata. It supersedes any narrower historical examples below.

## Status

This is a freestanding C compiler for ISA v1.0, written in C#.
It supports a useful subset of C with separately compiled translation units and static linking. It is not
an ISO C conformance claim. Generated code is conventional AHN-8
assembly, with no simulator-only instructions, host-side evaluation of
runtime expressions, or ISA extensions.

## Basic example

```c
#include <stdint.h>

uint16_t answer;

uint16_t factorial(uint16_t n)
{
    if (n <= 1)
        return 1;
    return n * factorial(n - 1);
}

int main(void)
{
    answer = factorial(6);
    return answer;
}
```

Open this as a .c file and press F5. The word at 8000 contains D0 02,
which is the little-endian representation of 720 (0x02D0).
The program returns 720 in RP0, then stops at HALT in the startup code.

## Supported features

| Area | Support |
| --- | --- |
| Types | char, signed and unsigned char, short, int, long, long long, float, double, unsigned, signed, void, bool / _Bool, pointers, enum (int representation), packed struct and union |
| Names | Case-sensitive C identifiers, global variables, automatic local variables and parameters, nested block scopes, persistent block-scope static variables, file- and block-scope typedef |
| Functions | Definitions, forward prototypes, named parameters, nested calls and recursion. No overloading, indirect calls or variadic arguments |
| Arrays | Fixed-size arrays of scalar and struct objects, up to 8 dimensions, indexing, inferred bound from initializer, array-to-pointer decay, pointer arithmetic |
| Expressions | Unary + - ~ ! & *, pre/post increment and decrement, arithmetic + - * / %, comparisons, bitwise operations, shifts, && and || with short circuit, ?:, assignment and compound assignment, comma, casts, sizeof, struct . and -> member access and aggregate assignment |
| Control | if/else, while, do/while, for, switch/case/default with fallthrough, break, continue, goto and labels, return |
| Initializers | Scalar expressions, nested positional and designated aggregate initializer lists, struct copies and byte strings. Omitted elements of initialized aggregates become zero. Globals without an initializer become zero at reset |
| Literals | 8/16/32/64-bit integers in decimal, hexadecimal, octal and binary, U/L/LL suffix combinations, decimal floating literals with optional exponent and f/F suffix, byte character and string literals with common escapes |
| Qualifiers | const objects and pointers, volatile accesses. Every access is emitted, so memory-mapped byte registers can be accessed with volatile pointers |
| Preprocessing | // and /* */ comments, object-like and fixed-arity function-like #define, #undef, target stdint.h, stdbool.h, stddef.h, limits.h, float.h, string.h, ctype.h, stdlib.h, math.h, errno.h; quoted project headers, guards and simple conditionals |
| Entry | int main(void), void main(void), or equivalent empty parameter list |

The bundled freestanding library is compiled as normal target C.
See RUNTIME-REFERENCE.md for headers, function signatures, heap layout,
preprocessing, linking and limitations. Built-in aliases include int8_t,
uint8_t, int16_t, uint16_t, int32_t, uint32_t, int64_t, uint64_t, intptr_t, uintptr_t, ptrdiff_t, size_t, bool,
true, false and NULL.

Unsupported: long double, hexadecimal floating literals, complex arithmetic, variable-length arrays, general
parenthesized declarators, function pointers, variadic functions,
full preprocessor expressions, variadic macros, token pasting and stringizing. No inline assembly,
printf/stdio, interrupt-handler syntax or optimizing register allocator.
Some valid C declarators, initializers, conversions and qualifiers are
outside the implemented grammar. Some nonstandard C forms may also be
accepted.
Compiler diagnostics cover the implemented grammar and type checks,
not every violation of ISO C.

## Extended language (v0.5.0)

```c
typedef enum Mode { READ=1, ADD, RESET } Mode;
typedef struct Sample {
    uint8_t channel;
    int16_t reading;
} Sample;

Sample data[2] = {{0, 17}, {1, 25}};
int16_t history[2][3] = {{1, 2, 3}, {4, 5, 6}};

int main(void)
{
    Sample *p = data;
    int answer = p[0].reading;
    switch (ADD) {
        case READ: break;
        case ADD: answer += (p + 1)->reading; break;
        default: answer = 0;
    }
    return answer;
}
```

This returns 42 through RP0. The sample struct has size 3: channel at
offset 0 and reading at offset 1. No padding is inserted. Struct tags
may be declared before their definitions, allowing self-referential
pointer members. Struct members can be scalar values, pointers,
other complete structs or fixed-size arrays. Use . or -> for member
access. Structures can be initialized with nested positional braces,
copied with = or initialized from a compatible struct object. The
copy transfers every byte and returns the destination address as the
internal aggregate representation. Arrays cannot be assigned as whole
objects. Direct overlapping nonidentical struct objects are not a
supported copy use case. Pass structures by pointer; passing or
returning aggregates by value is deliberately unsupported, preserving
the existing word-argument ABI. Bit fields, flexible array members, compound literals and anonymous aggregate members are not implemented. Unions and single-level designated initializers are supported; see the language/library chapter. Struct equality is not defined.

Arrays are row-major. Inner bounds must be explicit integer constants;
the outermost bound can be inferred from a nested initializer. Up to
eight dimensions and up to 8 KiB per object are supported, subject to
the aggregate frame and static storage limits. Nested aggregates use
explicit braces for each level (brace elision is not implemented).
Zero-fill applies to omitted initialized members and elements.
Indexing, pointer increments and subtraction scale by the complete
pointee size. Pointer difference is signed 16-bit and assumes both
operands refer to the same array with a representable byte difference.
For multidimensional parameters use declarators such as
`int a[][3]`, or use an array typedef. General parenthesized
declarators such as `int (*p)[3]` are not yet supported.

Enums use int. Enumerator values begin at zero unless specified and
increase by one. Explicit values must be representable signed 16-bit
integer constant expressions and duplicates by name are rejected.
Enums, structs and typedefs can be defined at file or block scope;
shadowing a typedef name with an ordinary identifier is not supported.
Use a switch with a braced body and named case/default labels at its
outer level. Switch evaluates its test once and compares values at the promoted controlling type's width;
case constants must be unique. Execution falls through unless a break,
return or other control transfer occurs. Break targets the nearest loop
or switch. Continue requires and targets an enclosing loop. Place
declarations inside explicit braces in a case body. Arbitrarily nested
case labels (e.g. inside if statements) are unsupported.

Separate C modules must use matching complete struct definitions when
they share an aggregate object or a typed pointer to one. The linker
checks tag, member names, offsets, types and array dimensions in the
exported/imported type contract. Enums use the existing int contract.
A8O-1 remains the wire format; for flattened global watch entries,
offset is now the field/element displacement from the relocated base
symbol (old scalar globals used zero).

The Telemetry example (examples/telemetry.c) runs these extended
features together and returns 49. The automated test suite also
compiles the same aggregate programs to independent relocatable
objects, verifies exact RAM bytes, checks type-contract mismatches,
and tests invalid code diagnostics.

## Target data model

| Type | Width | Representation / range |
| --- | --- | --- |
| char, unsigned char, uint8_t | 1 | unsigned, 0 to 255 |
| signed char, int8_t | 1 | two's complement, -128 to 127 |
| bool, _Bool | 1 | normalized to 0 or 1 |
| short, int, int16_t | 2 | two's complement, -32768 to 32767 |
| unsigned short, unsigned int, uint16_t | 2 | unsigned, 0 to 65535 |
| long, int32_t / unsigned long, uint32_t | 4 | signed / unsigned 32-bit |
| long long, int64_t / unsigned long long, uint64_t | 8 | signed / unsigned 64-bit |
| float | 4 | IEEE 754 binary32 |
| double | 8 | IEEE 754 binary64 |
| all object pointers | 2 | byte addresses, 0000..FFFF |
| size_t, uintptr_t | 2 | unsigned |
| ptrdiff_t, intptr_t | 2 | signed |
| void | none | no value |

Enums use signed 16-bit int. Structs are packed with no alignment padding.
Word representation is little-endian. Objects and arguments may be
unaligned. Array element stride equals sizeof(element). Byte integers
promote to signed int (all byte values fit). For mixed integer widths, the larger promoted width determines the common type;
when widths match, use unsigned arithmetic if either operand is unsigned.
A shift's left operand determines signedness. Arithmetic stores results modulo the result width (8, 16, 32, or 64 bits). Signed right shift is
arithmetic. Shift counts are masked to the promoted left operand width minus one as a compiler extension (0..15, 0..31, or 0..63).
Avoid relying on these behaviors where ISO C would leave the result
undefined. Division truncates toward zero, remainder follows the sign of
the dividend. Division by zero stops the CPU in a named runtime trap.
A nonzero conversion to bool becomes 1.

## Runtime memory map

This profile uses the example ISA memory map, with a specific allocation
of its RAM for compiled code. Addresses are hexadecimal.

| Region | Purpose |
| --- | --- |
| 0000–0001 | Reset vector pointing to __boot at 1000 |
| 0002–0FFF | Reserved in this build. No generated interrupt handlers |
| 1000–7FFF | 28 KiB code, constant data and compiler helper routines |
| 8000–9FFF | 8 KiB statically allocated global objects, in declaration order |
| A000–BFFF | 8 KiB downward-growing automatic variable frames |
| C000–DFFF | 8 KiB downward-growing machine stack |
| E000–EFFF | Expansion address space |
| F000–FFFF | Computer-profile MMIO and reserved addresses |

The startup routine loads RP3 with C000, clears the allocated global
region and replays global initialization before calling main. HALT is
the normal end of execution. A successful source build loads a new flat
binary and clears the simulated RAM. Reset preserves RAM, but executing
startup again reinitializes the declared globals. Uninitialized automatic
variables have unspecified contents. Raw writes, out-of-bounds indexing,
invalid pointer dereferences, and stack corruption are not protected by
a memory management unit. Only the local frame exhaustion and division
by zero traps are built into the CPU-side compiler helpers. The library
allocator uses a 2048-byte arena inside the static BSS when linked.

Studio offers both a writable flat 64 KiB CPU profile and a Computer profile with actual emulated MMIO, 32 KiB ROM, fixed RAM, and 512 KiB or 1 MiB banked RAM. BIOS-target BSS starts at 8010; the first 16 RAM bytes are boot diagnostics. Resident ROM maps program RAM at 1000-7FFF. A word transfer is two byte transfers and is not atomic. See the computer architecture and BIOS manuals for the device map. Standalone C has no generated interrupt handlers.

## ABI for compiler-generated functions

| Register | Convention |
| --- | --- |
| RP0 (R1:R0) | 16-bit value and return register; byte returns use R0 with R1 normalized |
| RP1 (R3:R2) | Scratch |
| RP2 (R5:R4) | Scratch; unsigned/signed division helper remainder |
| RP3 (R7:R6) | Frame pointer; restored by the callee on return |
| SP | Machine stack. The boot entry relies on reset SP=E000 |
| FLAGS | Caller-clobbered, except normal program interrupt-enable state is untouched |

For the legacy narrow interface, arguments are evaluated in source order and pushed left to right as 16-bit words. Wide arguments use multiple words, low word first; wide returns use a hidden destination pointer. See the M8C6.1 addendum for the complete extended ABI. Each argument is converted to the declared parameter type.
CALL then pushes the return address. For a narrow-only interface with N parameters and zero-based
parameter i, the callee finds its argument at SP+2*(N-i). At most 63
parameters fit the signed SP-relative displacement used by the prologue.

The callee subtracts its frame size from RP3 and checks that RP3 remains
at or above A000. Parameters are copied from SP-relative slots into the
frame. Locals occupy fixed offsets from RP3. The frame reserves at least
eight bytes, and additionally reserves enough space relative to maximum
machine-stack use to bound generated calls and arithmetic temporaries.
Each new call gets its own frame, including recursive calls. Temporary
expression values may be pushed on the machine stack. The epilogue
adds the frame size back to RP3 and executes RET. The caller releases its
argument words with ADJSP. RP0 holds narrow returned values; wide returned values are copied to the hidden caller result slot. Ordinary
generated functions preserve RP3 and leave the machine stack balanced.
A void return and falling through a function body produce zero in RP0.

Compiler-internal arithmetic helpers use RP0 and RP1 for inputs and RP0
for output. Multiplication uses a shift-and-add routine. Division uses
restoring division and sign conversion. These helpers are emitted only
if runtime computation needs them. The compiler reserves internal
labels beginning with double underscores; its exported assembly uses
mangled labels for user functions and variables.

Calling convention and placement are the v1.0.0 software baseline; hardware implementation must conform to ISA v1.0.

## Debugging notes

Studio generates an instruction-address-to-C-line map and typed runtime
variable metadata at compilation. F10 steps over calls on the current
mapped source line; F11 steps into calls and to the next mapped line;
F12 executes one CPU boundary event. Both source steps obey breakpoints,
halt/fault and a 50,000-event budget. Multiple statements on one line
may execute together. Startup, epilogue and helper instructions may have
no source mapping. No step-out or caller-frame unwind is implemented.
See DEBUGGER-REFERENCE.md for typed variables, watches and persistent
build products.

Click the source gutter or press F9 on the caret line to toggle a
breakpoint on its first mapped instruction. Disassembly rows allow
individual address breakpoints. Source breakpoints are tracked per file
and rebind when rebuilt. Edits may produce pending amber markers.
Green background marks the mapped current line and red indicates a
resolved breakpoint. The debugger follows execution across project files. The Variables view shows global
values and the current frame's in-scope parameters and locals where
metadata is available (no caller-frame unwinding yet). Values reflect
actual memory bytes. Uninitialized variables and partially initialized
objects may show undefined or transitional values. Pointer values are
displayed as addresses, and arrays show up to twelve elements. Struct fields
and multidimensional arrays expand into named scalar or row watches,
including relocated global fields in linked projects. The debugger
limits aggregate array previews to 12 indices per dimension and 256
leaf entries per declared object, and shows at most 128 visible watches.

Build displays generated assembly and its listing. Export ASM provides
an ordinary assembly file containing the compiler startup code, user
functions and data. Export BIN provides a flat image from address 0000.
The binary contains no C debug metadata. Loading a .bin or .asm later
therefore provides assembly-level debugging.

## CLI

```powershell
.\Ahn8.Cli.exe compile examples\maze.c -o maze.bin --asm maze.generated.asm --list maze.lst --symbols maze.sym
.\Ahn8.Cli.exe run examples\maze.c
.\Ahn8.Cli.exe debug examples\maze.c
```

The debugger run command accepts an optional boundary-event limit. For
batch runs, use --max N. The source run reports the return value in RP0
and recognizes the compiler's runtime traps. A raw binary lacks this
metadata and reports the CPU's HALT. Exit codes: 0 normal halt; 1 input
or compile error; 2 illegal instruction; 3 step limit; 4 recognized C
runtime trap (when compiling directly from .c or .a8proj).

## Separate compilation

In object mode (CLI `compile -c` or any C file in a Studio project),
ordinary file-scope function and object definitions are exported.
Use function prototypes and `extern` object declarations to refer to
definitions in other modules. File-scope `static` functions and
objects are private to the translation unit. Local static variables have persistent storage and lexical visibility. External declarations need compatible types
across C modules and a matching definition in one linked object.
O2/O3/Os omit unreachable private functions and unused imports; O0/O1 retain conservative baseline linkage.

Each module emits a local initializer routine. One linked startup
clears all static storage and calls these initializers in input-module
order before invoking the unique main function. Prefer constant
global initializers. A8O is the native object format, not ELF or COFF.
See [LINKER-REFERENCE.md](LINKER-REFERENCE.md) for exact symbol naming,
relocation rules and mixed C/assembly linkage. The legacy one-file
compiler path remains available and does not resolve external objects.


# 3. Wide integer semantics and ABI

## 1. Scope and compatibility
The stable compiler extends the existing C compiler and debugger to signed and unsigned 32-bit and 64-bit integers. It runs on ISA v1.0 without additional opcodes, CPU registers, host-assisted execution, BIOS calls or a memory-map change. Existing 8/16-bit ABI, A8X1 executables and boot ROM v1.2 / BIOS ABI 1.1 remain intact. This is a freestanding C subset, not a full ISO C conformance claim. The following additions supersede the corresponding limitations in the original C and runtime references.
| C types | Representation |
|---|---|
| char / signed char / unsigned char | 8-bit; plain char unsigned |
| short / int / unsigned int | 16-bit; preserved legacy model |
| long / unsigned long | 32-bit two's complement / unsigned |
| long long / unsigned long long | 64-bit two's complement / unsigned |
| int32_t / uint32_t | Alias of signed / unsigned long |
| int64_t / uint64_t | Alias of signed / unsigned long long |
| Pointers / size_t / ptrdiff_t | 16-bit, unchanged |
| bool | 8-bit storage; normalized value 0 or 1 |
Integers are little-endian, packed, byte-aligned; array stride is sizeof(element). Struct fields may contain wide values or arrays thereof. Wide integer variables work as globals, parameters, locals, struct members, array elements, extern definitions and pointer targets. The native data address remains 16-bit; a wider integer is not a wider pointer.
### 2. Literals, conversions and operations
Integer literals accept decimal, hexadecimal (0x), binary (0b) and octal, plus case-insensitive U, L, LL and valid U/L/LL combinations (UL, LU, ULL, LLU). Unsuffixed literals through 65535 retain the legacy 16-bit selection (0..32767 signed, 32768..65535 unsigned). Beyond that, use explicit L, UL, LL and ULL for clarity; decimal beyond the maximum signed 64-bit value requires ULL. Nondecimal values can select the unsigned type of that width. Overflow of literal magnitude is diagnosed, not silently truncated.
| Example | Interpretation |
|---|---|
| 65535U | uint16_t, max |
| 2147483647L | signed 32-bit max |
| 0xFFFFFFFFUL | unsigned 32-bit max |
| -9223372036854775807LL - 1LL | signed 64-bit min |
| 18446744073709551615ULL | unsigned 64-bit max |
The extended limits are provided by stdint.h and limits.h. Use explicit casts before operations where the result must be wider; e.g. (uint64_t)a * b. Byte integers promote to signed 16-bit int. The larger operand's integer width dominates mixed-width arithmetic; when widths match and either promoted operand is unsigned, the common type is unsigned. A larger signed width represents all smaller unsigned values. Shifts use the promoted left operand's width/signedness. Assignment and casts truncate to the destination width or sign/zero extend; conversion to bool checks all source words. The 16-bit result of comparison and logical operators is 0 or 1.
Supported wide operations: +, -, *, /, %, &, |, ^, ~, unary plus/minus, <<, >>, all six comparisons, logical operators and short-circuiting, pre/post ++/--, compound assignment, conditional expressions, comma, casts, sizeof, switch/case (case values converted to the promoted controlling type). Fixed width binary operations are modular; signed overflow wraps as a documented AHN-8 extension rather than ISO C portability guarantee. Signed division truncates toward zero; signed remainder follows the dividend; minimum / -1 wraps. Shift counts are masked to 0..31 or 0..63; signed right shift is arithmetic. Division/remainder by zero halts in the named C runtime trap.
### 3. Native extended ABI
Legacy register roles are unchanged: RP0 is the narrow value/return register, RP1/RP2 caller-clobbered, RP3 frame pointer, SP machine stack. Wide values are evaluated into private little-endian storage in the current function frame; RP0 holds its address as an internal compiler convention. This snapshot preserves actual lvalue reads and isolates expression values. Temporary slots are reused across sequential statements and loop iterations, with separate storage per recursive invocation.
| Passing/returning | Contract |
|---|---|
| 1- or 2-byte argument | Push one 16-bit word, same as previous ABI |
| 4-byte argument | Push two 16-bit words, low word first |
| 8-byte argument | Push four 16-bit words, low word first |
| Argument evaluation | Source order, left to right; all arguments passed by value |
| Narrow return | RP0, same ABI |
| Wide return | Caller allocates writable result slot; pushes its 16-bit address before all explicit arguments |
Callee receives a normal return address at SP+0. For argument i, let W be the sum of stack byte widths of all later explicit arguments. Its word at byte offset k is at SP+2+W+(argument width-2-k), where argument width is max(2,sizeof(type)). The hidden result pointer (wide return only) is at SP+2+sum(explicit stack widths). The callee copies the argument words into its own frame, and copies a wide result into the hidden destination before RET. Caller releases all argument words and hidden pointer with ADJSP. RP3 is restored. Maximum total argument area is 126 bytes (63 words), including a hidden result pointer if used.
Example: uint64_t f(uint64_t a, uint32_t b, int c). Stack at entry: SP+0 return PC, +2 c, +4 b high word, +6 b low word, +8 a word3, +10 a word2, +12 a word1, +14 a word0, +16 destination pointer. After RET caller releases 16 bytes.
The existing A8O-1 JSON shape is retained, with new int32, uint32, int64 and uint64 contract kinds and widths. The new linker validates cross-module function/object signatures. Old narrow objects remain readable, but older tools do not understand new wide metadata or function signatures. Rebuild all modules using wide interfaces with this version.
### 4. Code generation and arithmetic runtime
Wide values use ordinary native memory operations. Addition/subtraction propagate carry/borrow through 16-bit words with ADD16/ADC16 or SUB16/SBC16. Bitwise operations are wordwise byte ALU operations. Comparisons traverse high to low, using signed comparison on the highest word for signed types. Shifts propagate carry across bytes with SHL/SHR/SAR/RCL/RCR. Sign extension, zero extension and truncation use normal loads/stores; no special instruction is needed.
Multiplication and division use native freestanding target C compiled by our compiler (runtime/src/ahn8_wmul.c and ahn8_wdiv.c). Multiplication is modular schoolbook base-256; a 16-bit intermediate holds byte products plus carry and partial sum. Division is restoring binary division over 32 or 64 bits, with a sign wrapper and remainder option. Helpers modify private caller temporaries. Zero divisor returns a status to generated code, which branches to the existing division-by-zero halt trap.
The runtime linker selects these two helper modules independently, solely when called; programs using only narrow arithmetic, or only wide addition, subtraction, comparison, bitwise operations or shifts, do not link them. Compile-time constant folding applies at all five profiles. O2/O3/Os add native constant wide arithmetic transformations and runtime specialization; see optimization chapter. There is no general register allocator.
Memory map unchanged: 28 KiB code/literals, 8 KiB static BSS (8176 bytes for BIOS boot), 8 KiB frame region, 8 KiB machine stack. Compiler-owned wide temporaries consume frame memory; the compiler enforces the frame limit. Wide arithmetic increases instruction count, especially software division. Actual FPGA timing remains unverified. Keep graphics/game inner loops narrow or fixed point where speed matters.
### 5. Usage, debugger and verification
Select C - Wide integers from Studio examples and Run. The bundled examples/wide-numbers.c uses uint32_t, uint64_t, int64_t, a wide product function, division and packed structure fields; return 42 indicates success. Variables and Watches present whole decimal and hexadecimal values, including unsigned 64-bit maximum, signed negatives, nested wide array/struct fields and read-only arithmetic expression evaluation. Debugger-side evaluation reads target bytes; it does not accelerate guest execution. Older debugger watch syntax limitations (no calls, assignments or general casts) remain.
```
Ahn8.Cli.exe run examples/wide-numbers.c --max 2000000
Ahn8.Cli.exe compile examples/wide-numbers.c -o wide.bin
Ahn8.Cli.exe compile examples/wide-numbers.c -c -o wide.a8o
```
The dedicated native test suite includes randomized and boundary-case differential comparison against arbitrary-precision host reference values, for all five profiles. It also checks return pointers, mixed arguments, recursive calls, arrays, packed records, globals, conversions, control flow, type contracts, serialized objects, watches, checked invalid syntax, division-by-zero and stack/frame restoration. Run tests/Ahn8.Compiler.Tests with --wide-only. Existing CPU/BIOS/system software suites remain regression gates. The remaining chapters specify floating point, extended C, library functions and optimization.


# 4. Floating-point representation and arithmetic

## 1. Target representation and language
The stable compiler extends the C compiler to binary32 float and binary64 double, on the unchanged AHN-8 ISA v1.0, using native target instructions. It introduces no FPU, host arithmetic trap, instruction, memory-map change, or BIOS dependency. Existing 8/16/32/64-bit integer and pointer ABIs remain compatible. The integer-only runtime is embedded in the compiler and linked as ordinary AHN-8 object code.
| Property | float (binary32) | double (binary64) |
|---|---|---|
| Object size | 4 bytes | 8 bytes |
| Sign / exponent / fraction | 1 / 8 / 23 bits | 1 / 11 / 52 bits |
| Precision (incl. hidden bit) | 24 bits | 53 bits |
| Exponent bias | 127 | 1023 |
| Minimum normal | 1.17549435e-38 | 2.2250738585072014e-308 |
| Minimum positive subnormal | 1.40129846e-45 | 4.9406564584124654e-324 |
| Maximum finite | 3.40282347e+38 | 1.7976931348623157e+308 |
| Typical decimal precision | 6-9 digits | 15-17 digits |
The bit representation is IEEE 754 little-endian. For normals, value = (-1)^sign * 2^(exponent-bias) * (1+fraction/2^fraction_bits). For subnormals, exponent field is zero, the hidden bit is zero, and actual exponent is 1-bias. Exponent zero and fraction zero represent signed zero. An all-ones exponent and zero fraction represent signed infinity; nonzero fraction represents NaN. Memory stores packed bytes with no padding or alignment requirement. Object pointers, size_t, and the 16-bit int type are unchanged.
Decimal floating literals accept fractional and/or scientific forms: 0.5, .5f, 1., 1e-3, 1.0E100, 2.5F. Unsuffixed literals are double; f/F specifies float. Unsuffixed integer literals retain their original types. Hexadecimal floating literals, long double, complex numbers, and decimal floating formats are not implemented. float.h supplies precision, limits, epsilon, subnormal limits and fixed rounding/evaluation macros.
### 2. Arithmetic semantics and conversions
Supported operators: +, -, *, /, unary +/- and !, comparisons, assignment, arithmetic compound assignment, pre/post ++/--, short-circuit logical operations, conditional expressions, comma, casts, sizeof and field/array access. Bitwise operators, shifts, remainder (%) and switch controlling values require integers; direct floating-pointer casts are rejected. Floating types integrate with local/global objects, arrays, packed structures, explicit pointer targets, function arguments, returns, recursion and separately linked modules.
| Operation | Semantics |
|---|---|
| Arithmetic precision | Round each operation to its result format; round to nearest, ties to even. No extended intermediate precision or fused multiply-add. |
| Mixed types | double dominates float; a floating operand dominates integer. Convert operands to common precision before the operation. Explicit casts narrow or widen. |
| Integer to floating | Correct rounding to destination precision; signed and unsigned 8/16/32/64-bit supported. |
| Floating to integer | Truncate toward zero. Out-of-range and nonfinite casts return zero, an AHN-8-defined extension where C may have undefined behavior. |
| Boolean / conditions | Either signed zero is false; all other values including infinities and NaNs are true. |
| Overflow / underflow | Signed infinity on overflow; gradual underflow with subnormal rounding to signed zero if necessary. |
| Divide by zero | Finite nonzero divided by signed zero produces signed infinity; 0/0 and infinity/infinity yield NaN. Existing integer division trap is unchanged. |
| NaN | Arithmetic and cross-format conversion generate a canonical positive quiet NaN (0x7FC00000 or 0x7FF8000000000000). Same-format copies preserve bits. Unary minus flips sign. |
| Comparisons | NaN is unordered: != is true; ==, <, <=, >, >= are false. +0 == -0. |
Only the default round-to-nearest-even mode is supported. There is no floating exception status register, fenv.h, alternate rounding modes, signaling-NaN traps or printf. The approximate math.h functions are specified separately. Constant arithmetic uses the host precision only during compilation; debugger expressions are observational. Neither mechanism participates in runtime guest execution.
### 3. Representation, calling convention and linking
A float or double is a wide scalar, following the integer addendum ABI: RP0 carries a pointer to a private compiler temporary for evaluated wide values; loads are snapshots. Function arguments are passed by value, left to right, as 16-bit words, low word first. A floating return uses a caller-allocated writable result buffer whose address is the first hidden argument. RP3 is the frame pointer and is restored by the callee; RP1/RP2 are scratch. The caller releases explicit argument words and the hidden pointer. The callee writes the result in that buffer. Total argument area is at most 126 bytes including hidden pointer. Example: double f(float a,double b) passes 2+4+8 = 14 argument bytes, plus return PC pushed by CALL.
| Native helper | Contract |
|---|---|
| __ahn8_farith(dst, rhs, n, op) | void; dst points to private operand/result bytes, rhs to private operand bytes; n=4 or 8; op 0:add, 1:subtract, 2:multiply, 3:divide. |
| __ahn8_fcmp(lhs, rhs, n, op) | int result 0/1 in RP0; n=4 or 8; op 0:==, 1:!=, 2:<, 3:<=, 4:>, 5:>=. |
| __ahn8_fconvert(dst, src, from, to) | void; distinct destination/source storage; descriptors 12=binary32, 16=binary64; positive signed integer width 1/2/4/8, negative unsigned width -1/-2/-4/-8. |
Only ordinary memory transfers and integer ALU instructions implement unary sign flip, truth tests and copying. The runtime object ahn8_softfloat.c is appended to the link only if a helper import is unresolved. The family contains arithmetic, comparison and conversion together; at O0/O1 it is emitted as a whole; O2/O3/Os specialize it to reachable functions. It has no wide-integer helper dependency. Objects keep the A8O-1 container with new float and double type kinds. Earlier tools do not understand these types or contracts. Recompile modules using floating interfaces with this version; the linker verifies precise declarations even when sizes match. CPU and BIOS ABI versions remain unchanged.
### 4. Software arithmetic algorithms
Runtime source lives in runtime/src/ahn8_softfloat.c. All operations are expressed in byte and 16-bit integer target C, compiled by AHN-8 Studio itself. A decoded value has a sign, finite/zero/infinity/NaN class, signed unbiased exponent and little-endian eight-byte significand. Nonzero finite significands normalize their leading one to bit 62; bit 63 provides addition headroom. There are ten extra low bits even for binary64, for intermediate guard and sticky information.
Addition/subtraction align exponents by shifting the smaller significand right with sticky. Equal signs add, opposite signs compare magnitudes and subtract; exact cancellation returns +0 except for -0 + -0. Normalize and pack once at result precision. Extreme exponent differences use a bounded shift that preserves whether any discarded bit was nonzero.
Multiplication computes the full 128-bit product by base-256 schoolbook products with 16-bit accumulation. Extract the high 64 bits starting at bit 62 and OR discarded nonzero bits into the sticky bit. Exponents add; signs XOR. Division computes 63 binary quotient bits by restoring division, preserving whether the remainder is nonzero as sticky; exponents subtract, signs XOR. Special-value classification is handled before finite arithmetic.
Packing performs normalization, shift for subnormal range, then rounds using guard, sticky, and least-significant retained bit. An exact tie increments only an odd retained significand. A rounding carry increases the exponent. The resulting bit fields are written directly to output bytes. Conversions between formats unpack then pack; integer conversions use magnitude/sign extraction and the same pack rounding, or truncate and range-check the decoded magnitude before storing.
The routine is portable to the physical AHN-8 because it executes no host-side numeric work. Software floating point is substantially more expensive than 8/16-bit fixed point. The family occupies about 10 KiB of program space at O1 (exact size depends on link/optimization). The existing 28 KiB code/literal window, frame region and stack region remain limiting resources. Use float/double for control and numerical work where needed; prefer integers or fixed point for high-throughput graphics/audio loops. Actual FPGA timing remains unverified.
### 5. Usage and verification
Select C - Floating point from the Studio examples menu and Run, or compile examples/floating-point.c with the command-line tools. The demo computes motion distance 70, final speed 22.5, 1/3 at both precisions, a large double calculation, positive infinity and NaN. main returns 42 on success. Variables and Watches decode actual target bytes and display decimal and full-width hexadecimal bit representations. Watches accept decimal floating expressions and mixed integer/float arithmetic. Watch values are read-only and evaluated in the debugger, not by target calls.
```
Ahn8.Cli.exe run examples/floating-point.c --system --max 5000000
Ahn8.Cli.exe compile examples/floating-point.c -o floating-point.bin
Ahn8.Cli.exe compile examples/floating-point.c -c -o floating-point.a8o
Ahn8.Cli.exe link floating-point.a8o -o linked.bin
```
The dedicated differential suite injects actual bit patterns into guest memory and executes generated AHN-8 instructions. It compares binary32 and binary64 arithmetic, comparisons, sign/truth operations and integer/format conversions to independent .NET reference results at all five profiles. Test patterns include random operands, close exponents, ties, subnormals, zeros, infinities, NaNs, signed integer boundaries and truncation. NaN arithmetic is validated by class, and finite/infinite values and signed zeros by exact bits. Additional checks exercise typed variables, structure fields, mixed function signatures, object serialization, linking, invalid syntax, balanced frame and machine stack, and reassembly.
Native Windows and FPGA acceptance remain open. Five optimization profiles retain this numerical contract; no fast-math reassociation is implemented.


# 5. Language additions and mathematical library

## 1. Scope and compatibility

This chapter specifies the C compiler and native freestanding target runtime. The AHN-8 ISA v1.0, memory map, register file, firmware interface and calling convention remain unchanged. The binary32 float and binary64 double arithmetic helpers execute on the AHN-8 itself. New math routines are compiled from C into normal guest instructions; there is no emulator-side math trap, host FPU or required BIOS service.

The linker resolves target library references automatically from independent runtime modules. Including a header alone does not require the math runtime. A8O-1 objects still link through the standard object pipeline. O0/O1 retain full selected runtime families; O2/O3/Os specialize them. Floating-point computation uses fixed nearest-even basic arithmetic; transcendental functions are approximate.

| Target type | Layout / meaning |
|---|---|
| float | 4 bytes, IEEE binary32 |
| double | 8 bytes, IEEE binary64 |
| int / unsigned int | 2 bytes |
| long / unsigned long | 4 bytes |
| long long / unsigned long long | 8 bytes |
| pointer / size_t | 2 bytes; packed little-endian storage |
| union | Size of largest member; each member begins at offset zero |

### 2. Math header and entry points

Include math.h. Unless noted, every double math function listed has a corresponding f-suffix float function. The float entry points generally evaluate in double and convert back to float. This is not a full correctly-rounded IEEE libm.

| API | Behavior |
|---|---|
| fabs, copysign | Absolute value; transfer sign, including signed zero |
| fpclassify, isnormal, isnan, isinf, isfinite, signbit | Classifiers return integer results. fpclassify and isnormal dispatch on float operands to preserve binary32 subnormal classification. |
| trunc, floor, ceil, round | Toward zero, toward minus infinity, toward plus infinity, nearest integer with ties away from zero |
| frexp, ldexp, scalbn | Binary decomposition and scaling; frexp writes a signed 16-bit exponent through int* |
| sqrt, hypot | Square root and scaled Euclidean norm |
| fmod | Remainder with the dividend's sign |
| sin, cos, tan | Radians; split argument reduction and polynomial evaluation |
| atan, atan2, asin, acos | Inverse trigonometry, radians; atan2 takes y then x |
| exp, log, log2, log10 | Natural exponential; natural, base-two and base-ten logarithms |
| pow | Exponentiation; integer powers use repeated squaring when applicable |

Constants: M_PI, M_E, INFINITY, NAN, HUGE_VAL, HUGE_VALF; FP_NAN, FP_INFINITE, FP_ZERO, FP_SUBNORMAL, FP_NORMAL. The M_PI and M_E convenience constants are AHN-8 extensions, not universal ISO C requirements.

### 3. Numerical contract and algorithms

| Function family | Native implementation |
|---|---|
| Classification and rounding | Bit-field interpretation through packed unions, then floating operations where needed |
| Scaling | Exponent manipulation including subnormal normalization |
| Square root / norm | Seven Newton iterations after exponent normalization; scaled hypot avoids unnecessary overflow |
| Sine / cosine / tangent | Cody-Waite split reduction with Horner-evaluated coefficient arrays; tangent is sine divided by cosine |
| Inverse trigonometry | Reduced arctangent series; atan2 quadrants and sqrt-based inverse sine/cosine |
| Exp / log / pow | Binary exponent reduction, convergent series, integer exponentiation and exp/log composition |

Special values: the implementations handle NaN, infinity, signed zero, domain errors and underflow/overflow as applicable. Domain errors such as sqrt(-1), log(-1), or pow(-2,0.5) produce NaN. log(0) produces negative infinity. Exact basic IEEE operations are tested; approximate library functions do not promise correct rounding, a universal ULP bound, or complete ISO or POSIX error semantics.

**Trigonometry limit:** sin, cos and tan explicitly return NaN when the argument magnitude exceeds 1,000,000 radians (or is infinite). Reduction near poles and zeros can lose relative precision. This defined target restriction avoids a large arbitrary-precision reduction routine.

Math functions do not set errno or floating exception flags. There is no fenv, dynamic rounding, long double, complex math or printf-style formatted floating output. The test vectors are representative, not exhaustive proofs.

### 4. Extended C syntax

**Unions.** Named or anonymous union definitions use the same declaration and member syntax as structs. All fields share byte offset zero and occupy the size of the largest field; there is no alignment padding. Reading another member reinterprets the stored little-endian bytes on this target. Struct and union tags cannot be interchanged. Union initializer lists select one member. The debugger expands all overlapping field views.

**Designated initializers.** Array index designators [index] and member designators .field work in braces. Index values must be integer constant expressions; an unsized array infers its extent. Unspecified storage begins at zero. Nested aggregate braces can contain their own designators; chained designators such as .outer.inner = value are not implemented. Repeated designators are rejected rather than overwritten.

```c
union Number { double value; uint64_t bits; };
struct Point { int x; int y; };
struct Point p = {.y = 7, .x = 3};
int table[] = {[4] = 12, [1] = 8};
union Number sample = {.value = 5.0};
```

**Local static variables.** A block-scope static definition has persistent storage in the linked data or BSS, initialized at program startup rather than on every call. Initializers must be supported compile-time constants; simple static object addresses and string literals are supported. Names retain lexical scope; the linker uses unique internal names. Reset/restart initializes the program again. A local static is observable through typed debugger metadata only while in its scope.

**Labels and goto.** Labels have function scope; forward and backward jumps are supported. Duplicate and unresolved labels are diagnosed. Programs must not use a local variable whose initializer was skipped by a jump.

**Function-like macros.** Fixed-arity parameters with token substitution and nested argument parentheses are supported, including calls across ordinary source lines. Arguments may be evaluated multiple times if repeated in a replacement list. This is a bounded preprocessor, not a fully conforming ISO C preprocessor: no variadic macros, stringizing, token pasting, line splicing or complete cross-boundary macro rescanning. Conditional directives retain the existing restricted integer/defined evaluator.

```c
#define SQUARE(x) ((x) * (x))
int calls(void) { static int n = 0; return ++n; }
int main(void) {
    int i = 0;
again:
    ++i;
    if (i < 4) goto again;
    return SQUARE(i) + calls();
}
```

**offsetof(Type, member).** The compiler computes a packed constant byte offset, including nested member access and constant array indexes. It is exposed through stddef.h. Only supported struct/union member paths are valid.

### 5. Standard library additions

| Header | Added interfaces and behavior |
|---|---|
| stdlib.h | strtol, strtoul, strtoll, strtoull, atol, atoll, labs, llabs |
| stdlib.h | strtod, strtof, atof; approximate decimal conversion |
| string.h | strspn, strcspn, strpbrk, strtok |
| errno.h | Persistent errno and EINVAL, ERANGE constants |
| stddef.h | offsetof intrinsic |

Integer conversions accept leading ASCII whitespace and an optional sign. Base 0 recognizes decimal, octal and hexadecimal prefixes; explicit bases 2 through 36 are supported. The end pointer receives the first unconsumed character, or the original input on failure. Overflow saturates and sets ERANGE; an invalid base sets EINVAL. Unsigned negative values follow unsigned negation when the magnitude is representable.

Floating text conversions accept decimal digits, optional decimal point and decimal exponent, and case-insensitive inf/infinity/nan. Incomplete exponents are left unconsumed. Range errors set ERANGE. Hexadecimal floating input, NaN payload parsing, locale-specific conventions and guaranteed correctly rounded decimal conversion are not provided. The parser retains up to 17 significant decimal digits.

strtok modifies its mutable input buffer and retains tokenizer position in local static storage across calls; it is not reentrant. No heap requirement is introduced by these functions. The existing BIOS and other runtime APIs are unchanged.

### 6. Build, debug and memory budget

Choose C - Math library in the Studio Examples menu. Run; main returns 42 on success. Inspect result.angle, result.x, result.y, result.distance and result.measurements. The union reading.value and reading.bits represent the same eight bytes. Add read-only watches result.distance + 1.0 and reading.bits.

```text
Ahn8.Cli.exe compile examples/math-library.c --artifacts
Ahn8.Cli.exe run examples/math-library.c --system --max 20000000
Ahn8.Cli.exe compile examples/math-library.c -c -o math.a8o
Ahn8.Cli.exe link math.a8o -o math.bin
```

The normal C program ROM region is 28 KiB (0x1000 through 0x7FFF); the linked flat image includes the reserved initial 4 KiB. Large software-double routines are expensive. Each math family is linked on demand, but a combination of many families can exceed the ROM region. O2 is recommended for balanced size and speed; Os minimizes ROM heuristically. Inspect Studio Stats and the build map before attempting an application; an oversized image must be split or simplified, not silently truncated. Software floating point is suitable for occasional simulation, geometry and setup calculations; it is not a substitute for fixed-point arithmetic in tight real-time loops.

Validation: the source includes emulator-executed differential math tests at all five profiles, language execution and error cases, string/integer/decimal parsing and classification, alongside prior floating-point, CPU, compiler, Studio and setup regressions. Refer to the release validation log for actual results. The packaged Windows x64 executable is cross-published from Linux; native Windows and FPGA acceptance remain to be completed.


# 6. Freestanding runtime and preprocessing

The runtime is freestanding, written in the project's supported C subset,
compiled to AHN-8 relocatable objects and executed by ordinary ISA v1.0
instructions. It does not execute functions in the host or simulate
library calls as special opcodes. The .NET compiler embeds the real
source in runtime/src and headers in runtime/include. Rebuild the
compiler to change the bundled versions.

## Headers and functions

| Header | Available declarations / functions |
|---|---|
| stdint.h | Built-in 8/16/32/64-bit integer and pointer-sized aliases, integer limit macros |
| stdbool.h | bool, true, false (built-in language aliases) |
| stddef.h | size_t, ptrdiff_t, NULL (built-in aliases/constants); offsetof |
| limits.h | Target CHAR_BIT and 8/16/32/64-bit integer limit macros |
| float.h | Binary32/binary64 precision, range, epsilon, subnormal limits and fixed evaluation/rounding macros |
| string.h | memcpy, memmove, memset, memcmp, memchr, strlen, strcpy, strncpy, strcat, strncat, strcmp, strncmp, strchr, strrchr, strstr, strspn, strcspn, strpbrk, strtok |
| ctype.h | isalnum, isalpha, isblank, iscntrl, isdigit, isgraph, islower, isprint, ispunct, isspace, isupper, isxdigit, tolower, toupper |
| stdlib.h | abs, atoi, rand, srand, malloc, calloc, realloc, free, strtol/strtoul/strtoll/strtoull, atol/atoll, labs/llabs, strtod/strtof/atof |
| math.h | Software math, classification, elementary and transcendental functions (see numeric library chapter) |
| errno.h | errno, EINVAL, ERANGE |

Include target headers with angle brackets. The compiler provides a
16-bit int and size_t, unsigned plain char, ASCII character classification,
and pointer values representing physical byte addresses. The user must
provide adequate buffers and valid pointers. Memory and string operations
do not bounds-check. memcpy is for nonoverlapping ranges; memmove handles
overlap. strncpy fills unused bytes with zero but need not terminate a
truncated string. Comparison functions return negative, zero or positive.
String functions use NUL termination.

The deterministic 16-bit pseudo-random state is initialized to 1.
srand sets its seed; rand updates state using state*25173+13849 modulo
65536 and returns state shifted right one bit (RAND_MAX=32767).
This is a simple repeatable pseudo-random generator, not cryptographic.
atoi accepts leading ASCII whitespace and an optional sign. Integer
overflow and abs(-32768) are outside the defined C results; this target
uses modular arithmetic.

## Heap

The heap family reserves a 2048-byte arena in the existing static BSS
region (8000–9FFF), plus a one-byte ready flag. It is included only when
the heap family is linked. No new memory region or ISA instruction is
introduced. A 4-byte packed block header contains payload size and used
flag. Allocation is first-fit with even payload sizes, splitting a free
block when space remains for a header and at least two bytes of payload.
The maximum single allocation is 2044 bytes in an empty arena.
Free coalesces adjacent free blocks. calloc rejects zero and overflow
or impossible requests and clears the requested payload. realloc may
keep a sufficiently large block, or allocate a new block, copy old
payload and free the old allocation. On allocation failure, it returns
NULL and leaves the original block valid. malloc(0), calloc with a
zero argument and realloc(NULL,0) return NULL; realloc(p,0) frees p.
free(NULL) is a no-op. Use only pointers returned by these functions;
invalid access and allocator metadata corruption are not protected by
hardware. The allocator is not thread- or interrupt-safe. The C startup
clears the whole linked BSS, resetting the heap.

## Link and debug

Runtime objects are selected by unresolved external C symbols, in
families (string, ctype, stdlib utilities or heap). The heap family
also references string memory functions and therefore selects that
family. Unused families consume no linked text or static RAM. The ahn8_softfloat.c family implements native binary32/64 floating point, selected on demand; see M8C6.2-FLOATING-POINT.md. The independent ahn8_wmul.c and ahn8_wdiv.c families implement wide multiplication and division on the target; see M8C6.1-WIDE-INTEGERS.md. O0/O1 emit whole selected families. O2/O3/Os specialize runtime families to the reachable imported public entry points and transitive dependencies. The normal C ABI is used, not a simulator
ABI. Built-in names and runtime module names are reserved; do not
provide duplicate definitions when using the bundled libraries.
The link map and Objects export include every selected runtime object.
Startup initializes globals in module order after clearing all BSS.
Use ordinary constant global initializers and call runtime functions
from main or subsequent functions.

The runtime implementation is not a full hosted C standard library.
There is no stdio, printf, host filesystem or wall-clock service, fenv, variadic calls or OS process interface. Native boot applications can use the separate AHN-8 BIOS/HAL/console/filesystem SDK. Dedicated SPI, I2C and UART controllers are not required by the current system design.

## Custom headers

Projects contain .c, .h and relocatable .asm/.s files. Only C and
assembly source files become object modules. Include project headers
with #include "name.h". Project names are unique simple filenames
(case-insensitive) and .a8proj stores all source text. For CLI builds,
quoted includes search a supplied .h file or the including translation
unit's directory. Directory traversal and arbitrary include paths
are not supported. Nested includes work within this flat namespace.
The standalone Studio editor has no filesystem include search:
open multiple sources together or create a project and import headers.
The preprocessor supports object-like #define (including empty guards), fixed-arity function-like #define,
#undef, #ifdef/#ifndef/#if/#elif/#else/#endif, #pragma once and #error.
#if/#elif support integer literals, simple integer macro names and
defined(NAME) / !defined(NAME), not general preprocessor expressions.
No variadic macros, stringizing, line splicing, token pasting or system headers
from the host are supported. Include nesting and total expanded source
size are bounded. Every translation unit has independent preprocessing
state; include guards prevent duplicate declarations within it.

A project header can hold declarations, types and static functions.
The compiler records original file/line positions. Header breakpoints
bind to the first instruction for that line in each linked module
that instantiates executable header code. Non-executable declarations
have no breakpoint address. Diagnostics navigate to the header file
and line. Runtime implementation files are not ordinary project
editor tabs; Step C skips unavailable runtime source locations.
Instruction-level stepping remains available.

## UI and verification

Choose Project · Runtime demo. main.c, packet.h and packet.c share the
Packet type; the program allocates an object, fills it using C library
calls, reallocates it, copies to a global and frees the allocation.
It returns 42 in RP0 and last.text contains AHN8. Select packet.h
and click the gutter on line 18 to break on packet_score. There is also
a source-mapped function copy in packet.c's translation unit.

Use +H to add a header, Import to add existing .h files, Rename to
rename the selected file. Header renames update matching quoted include
directives in all project C/header files, preserving comments and line
numbers. Existing file type is preserved; duplicates and paths are
rejected. All changes remain in the project until Save as.

The editor's tolerant token scan colors enum constants blue, struct
tags and simple struct typedef aliases purple, and member references
following . or -> amber. It detects declarations in all current
project C/header texts even when the code does not compile. This is
lexical/context-aware highlighting, not a scope-aware language server;
shadowed names and unusual declarations may be colored approximately.

The execution pacer offers 1, 5, 10, 25, 50, 100, 250, 500, 1000, 2500,
5000, 10000, 25000 and 50000 boundary events per second plus Full speed.
It uses monotonic elapsed time and fractional event credits, bounded
per tick for UI responsiveness, and checks breakpoints before each
event. Actual rate depends on CPU/UI rendering throughput. These are
debugger event rates, not physical AHN-8 clock rates.

Build and tests use the documented Avalonia build-time telemetry
opt-out (AVALONIA_TELEMETRY_OPTOUT=1) and .NET telemetry opt-out.


# 7. Object file format, linker and projects

Targets the unchanged AHN-8 ISA v1.0. All numbers in memory maps and
instruction addresses are hexadecimal. Supports static linking of separately compiled modules, including fixed-address boot and A8X application targets. No dynamic relocation.

## Toolchain

| Command | Output |
|---|---|
| compile file.c -c -o file.a8o | Relocatable C object |
| assemble file.asm -c -o file.a8o | Relocatable assembly object |
| link main.a8o math.a8o -o image.bin --map image.map --asm image.asm | Linked flat image, optional map and reassemblable listing |
| build main.c math.c -o image.bin | Compile and link C/ASM/A8O inputs |
| build project.a8proj -o image.bin | Build all embedded sources |
| run project.a8proj | Build, execute, report C return value and runtime faults |
| debug project.a8proj | Build and enter CLI debugger |

Without -c, the original compile and assemble commands still create
flat images. The linker handles up to 256 separately named modules.
Module names must be distinct, ignoring case. Inputs are placed in
command-line or project file order. A .bin has no debugging metadata;
use the original project for source debugging.

## Sections and placement

| Region | Purpose |
|---|---|
| 0000–0001 | Little-endian reset vector |
| 0002–0FFF | Reserved (zero-filled in linked output) |
| 1000–7FFF | ROM code, constants, C startup, byte-aligned text |
| 8000–9FFF | RAM static storage, byte-aligned BSS |
| A000–BFFF | C automatic variable frames |
| C000–DFFF | C machine stack |
| E000–EFFF | Expansion address space |
| F000–FFFF | Computer-profile MMIO and reserved addresses |

Each object has one text stream and one BSS reservation. Text
contains instructions and literal bytes/words, including read-only
data. BSS occupies RAM addresses but contributes no bytes to the
binary image. Standalone C startup initializes RP3, clears the complete BSS,
calls each C initializer in link order, calls the unique main and
halts, preserving the return in RP0. ASM-only startup is entirely
user-written, and must initialize/clear RAM if desired. The reset
vector points to the global text label start, or the name provided
with --entry. C projects reject --entry.

The linker detects ROM or BSS overflow, undefined symbols, duplicate
global definitions, incompatible C declarations, malformed object
records, invalid entry and relocation range overflow. It never silently
expands a short relative branch; use JMP for far targets, or a nearby
inverted conditional branch around a JMP.

## Relocatable assembler syntax

```asm
.text
.global start
.extern twice
start:
    LDI16 RP0,21
    CALL twice
    ST16 [result],RP0
    HALT
.bss
result:
    .space 2
```

```asm
.text
.global twice
twice:
    ADD16 RP0,RP0
    RET
```

See examples/project for verified modules. .text and .bss select
sections; .section .text and .section .bss are equivalent. .rodata
is an alias for .text. .space reserves BSS bytes. .global exports a
defined label or absolute constant; .extern imports an externally
defined name. Unexported definitions are local to the object.
Identifiers are case-insensitive in assembly. The assembler supports
one symbol plus or minus an absolute constant in a relocatable
operand, and differences between two defined symbols in the same
section. .equ defines absolute constants. .byte and .word emit text
data. .org is used only in the legacy flat assembler. See README for
instruction syntax.

## A8O-1 format

UTF-8 JSON, camelCase field names, string enum names (case as below).
The format is intended for inspection and the C# toolchain, not
compact storage. ObjectFile.cs defines the serialization contract.

| Field | Meaning |
|---|---|
| magic | AHN8-A8O-1 |
| name | Unique module name, typically source basename |
| text | Base64-encoded byte array of provisional ROM bytes |
| bssSize | Number of bytes reserved in BSS |
| symbols | Array of {name, section, value, global}. Section is Text, Bss, Absolute or Undefined; value is section-relative offset or absolute value. Undefined requires global=true and value=0 |
| relocations | Array of {offset, kind, symbol, addend, line}. Offset is the byte position in text. Null symbol denotes a constant target. Line is 1-based |
| listing | Array of {offset, size, instruction, source, line} records describing text bytes and their original source |
| c | Optional C metadata including entry, init, contracts, variables, lines and names. Labels remain symbolic until link time. In a symbol-backed variable record, offset is the displacement from that symbol (0 for a scalar global) |

Each relocation replaces the specified bytes with the resolved numeric
value. Resolve the symbol in its module first (including its resolved
external definitions). Add addend. Word and Address are two-byte
little-endian fields; all other kinds occupy one byte.

| Kind | Allowed value |
|---|---|
| Byte | -128 to 255 |
| Word | -32768 to 65535 |
| Address | 0 to 65535 |
| Vector | 0 to 255 |
| SignedByte | -128 to 127 |
| Relative | Signed 8-bit displacement, -128 to 127 |

For Relative, the symbol plus addend must be an unsigned 16-bit
destination address. Subtract the address of the byte after the
relocated operand and interpret the 16-bit modular result as a signed
word before checking the range. Explicit signed relative deltas in
assembly are directly encoded rather than relocated.

The linker produces a map containing each module's section base and
size, relocation count and local/global symbol addresses. Private
labels receive scoped aliases __objN_NAME in the resolved listing.
The --asm output is a flat, byte-exact reassemblable listing using
resolved numeric operands. The linker checks it against the output
image. Local aliases and C source metadata remain in the map and
debugger.

## C module ABI

The calling convention remains as in C-REFERENCE.md. File-scope
external C definitions use the label c_ followed by hexadecimal
ASCII bytes of the exact source identifier, with uppercase digits.
For example, square becomes c_737175617265. This preserves C's
case sensitivity despite case-insensitive assembly. Assembly modules
can declare .extern c_737175617265 or provide a .global definition
of such a name, provided they implement the C ABI. A C object carries
type contracts checked against other C objects. Mixed ASM linkage
relies on the programmer to implement the declared type and calling
convention correctly.

File-private C static symbols, compiler helper routines and initializer
routines remain local. The linker relocates the C line-address map,
variable locations and runtime trap addresses. See C-REFERENCE for
the supported C subset and ABI.

## Studio projects

.a8proj is UTF-8 JSON with format AHN8-PROJECT-1 and sources, an
ordered array of {name, text} objects. The source text is embedded;
filenames must be unique simple names ending in .c, .h, .asm or .s.
Project files are source containers rather than machine images.
They can be moved without breaking local source paths. Studio's
file picker permits selecting open embedded sources. Build compiles
each independently and links all modules. Objects exports the
individual objects and map in a ZIP. CLI link accepts actual .a8o
files, while Studio project files embed only source.

Click the source gutter to add/remove a breakpoint. A red circle
means resolved, amber means pending and a small gray dot marks a
mapped executable line. F9 toggles at the caret. Building rebinds
source breakpoints according to the new module locations. The
debugger follows the current source file at mapped instruction
addresses. Address breakpoints still operate in disassembly.
Pending breakpoints appear in the Breakpoints tab; Clear all clears
the entire collection. They are not serialized into .a8proj files.

## Current limitations

The stable toolchain retains A8O-1. No linker scripts, general archive-library search, full cross-object section garbage collection, initialized RAM data segment, interrupt-vector relocation
directive or debug-information standard is implemented. ASM-only linked
projects have an automatic reset vector only; use the flat assembler
for custom vector tables. v0.5.0 extends C with packed structures, enums, switch and
fixed-size multidimensional arrays. See C-REFERENCE.md for details. v0.6.0 provides project headers and a freestanding library with a bounded heap.
O2/O3/Os prune unreachable private functions and specialize the bundled runtime before linking; supplied precompiled objects are not rewritten. Full ISO C compliance and cycle-accurate hardware timing are not claimed.

## v0.6.0 header locations and library selection

C objects may include an optional locations map from text byte offset to
{file,line}; this preserves original file/line after include preprocessing.
Older objects without the map retain the original module/line fallback.
The A8O-1 format is retained. Project and CLI link operations resolve missing
standard-library C imports by appending the corresponding target-compiled
family object(s), including dependencies. User-supplied object linking still
checks duplicate exports, type contracts, and memory capacity. See
RUNTIME-REFERENCE.md for supported headers and library behavior.

## Boot and executable targets
build --boot or link --boot emits a BIOS-guarded stage at 1000 with BSS from 8010, preserving boot diagnostics. --app uses the same fixed-address placement but returning from main jumps to resident warm reboot. pack-boot creates A8B1 raw media; pack-app creates A8X1 fixed-address executable; make-disk creates A8B1 plus FAT32 disk. Neither is ELF. See the boot/system and BIOS/SDK manuals. O0, O1, O2, O3 and Os select instruction generation; link flags affect runtime generation, not already-compiled objects.


# 8. Optimization and measured performance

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


# 9. Debugger metadata and build artifacts

## Persistent outputs

Save the project in a local directory as, for example, `controller.a8proj`.
Every successful subsequent build writes a fresh generation in:

    controller.a8proj
    controller.build/
        latest.txt
        build-YYYYMMDD-HHMMSS-xxxxxxxx/
            project.a8proj
            image.bin
            linked.asm
            link.map
            listing.txt
            symbols.txt
            statistics.json
            statistics.txt
            debug.json
            modules/
                000_main.c.a8o
                000_main.c.asm
                ...

The timestamp is UTC; random suffixes keep consecutive builds distinct.
`latest.txt` contains the name of the most recently successful generation.
The Stats tab's Outputs button opens that generation's directory in the
system file manager. Save an unsaved example/project before building to
enable disk output. Saving an already-built, unchanged project also writes
its current artifacts. New source edits require a fresh build. Output
write errors are reported separately from successful in-memory builds.

The project file embeds its source and header text as before. Each project build generation includes a snapshot of the exact source project built, even if edits have not yet been saved to the original project. Standalone builds include their source snapshot. Output files
are separate from the project. Build generations are preserved rather than
overwriting or deleting old user files; remove old generations manually if
desired. Files are staged in a fresh temporary generation and renamed when
complete. A failed compilation does not replace the previous latest pointer.
A standalone saved C/ASM source also emits the final image, assembly, listing,
symbols and stats; object and map products are available for relocatable
link builds (projects, or standalone C using the runtime/header linker path).

Object files are real AHN8-A8O-1 relocatable objects; module assembly is the
original compiler/assembler input where available. Older objects may contain
only listing text. The linked assembly is a flat, reassemblable image;
`image.bin` includes the reset vector and padding up to its highest
emitted byte. The debugger JSON is AHN8-DEBUG-1, with source maps, scalar
aliases, typed data, addresses and trap locations. ELF is intentionally not
generated: AHN-8 is a custom ISA without a standard ELF machine/relocation
ABI. A8O and the debug JSON carry the needed target-specific information.

CLI: `ahn8 build controller.a8proj -o controller.bin --artifacts` writes
the same generation. `compile` and `assemble` also accept `--artifacts`
for standalone source. Ordinary CLI outputs and previous ZIP exports
remain supported.

## Stats

The build summary reports actual emitted instruction count and code bytes,
ROM data/literals (including embedded initializers), vector bytes, ROM
span inside 1000–7FFF, flat binary size including padding, static/BSS usage
inside 8000–9FFF, and per-module ROM, data, BSS and relocation counts.
These are separate section measures, not a sum of the padded file size.
For free-form assembly using unusual origins, the ROM span covers only
the regular ROM region; raw binary loading does not reconstruct sections.
O0/O1/O2/O3/Os (or Mixed for linked objects) indicates selected optimization level; code selections count the
applied local optimizations, not removed instructions.

The machine stack used amount is E000 minus current SP, and its peak is
the largest amount observed at a CPU boundary since reset/load. A warning
appears if SP leaves the designated C000–E000 stack range. The C frame
arena is separate, descending from C000 toward A000; the debugger tracks
frame prologues/epilogues, rather than treating temporary RP3 helper values
as a frame pointer. The peak values are observations for the executed path,
not static worst-case stack proofs. Interrupt entries contribute to the
machine stack. Reset clears measured peaks. The heap is reserved within BSS
when its runtime family is linked, not counted a second time as stack.

## Variables

Typed debug metadata records each root object's type ID, address/offset,
module and lifetime. Types are module-local graphs with packed struct/union
members, array lengths and element types, and pointer targets; recursive
structs use type references instead of recursive JSON. The existing scalar
debug metadata remains readable for old A8O objects. Local values are
RP3-relative and shown only inside their mapped lifetime. Shadowed locals
are resolved by the innermost active range. Values use AHN-8 little endian
and signed/unsigned interpretation. Click the triangle on an aggregate
row to expand/collapse, including nested structs and arrays. Array previews
show at most 12 elements; use an explicit watch for any other valid index.
The panel limits the number of visible rows to keep rendering responsive.

## Watches

The Watches tab accepts up to 64 read-only expressions in a Studio session.
Select a watch row and Remove to delete it. Watches update during execution
and at steps/breakpoints; their expressions are session-local, not saved
in the project. Examples for the built-in Telemetry demo at its return line:

    last.reading
    samples[1].reading
    history[1][2] + totals[0]
    STORE + 1
    &last
    (*(&last)).reading
    last.reading > 0 && totals[0] != 0

Supports decimal/hex/binary/octal and character literals, globals,
in-scope locals and parameters, module-scope enum constants, parentheses,
member access (dot and arrow), indexing, address-of, dereference,
arithmetic, bitwise, shifts, comparisons, short-circuit logical operations
and conditional selection. Integer expressions use the supported target widths and signedness; float and double are decoded from native bytes. Pointers use target element sizes. Source macros, block-scope enum constants, casts,
sizeof, function calls, assignments, increments/decrements and comma
operators are not supported. Expressions are evaluated by reading emulator
RAM, never by running injected target code or changing state. Array bounds
are checked for actual arrays; pointer allocation bounds and validity of
non-null in-range addresses are not tracked (as in the C target). Null
dereferences, unknown/inaccessible names, invalid syntax, actual array
out-of-bounds indices and division by zero display diagnostics. Expression
length, token count and nesting depth are bounded. Aggregate watches display
their size/count; use member/index expressions or the Variables tree for
their contents.

## Source stepping

| Key | Action |
|---|---|
| F5 | Run / Pause |
| F9 | Toggle source breakpoint |
| F10 | C Step Over (ASM-only: one machine boundary) |
| F11 | C Step Into |
| F12 | Step ASM (one instruction or interrupt entry) |
| Ctrl+Enter | Build and load |
| Ctrl+R | Reset CPU |

Step Into advances to the next mapped user-source location, including
a called function. Step Over follows actual call/return depth rather than
assuming SP is constant; it skips deeper calls (including recursion)
until the next mapped line at the same or shallower depth. Both commands
check user breakpoints before continuing, stop on halt/fault, and are
bounded to 50,000 CPU boundary events per command. Library implementation
source is not editable in a project; use Step ASM to inspect it. Step
Over/Into follow project files, including executable code from headers.
Line-level stepping cannot distinguish multiple statements on one source
line, and optimized code can associate fewer addresses with some lines.
Call depth tracks retired CALL/CALLR/RET, INT/RETI and interrupt entry
events since reset; deliberately corrupted return addresses/hand-written
unbalanced call conventions do not provide reliable source call-depth
semantics. No hardware ISA modification is required.

## Floating-point and wide watches

float and double are displayed using their round-trip decimal representation and raw hexadecimal binary32/binary64 bits. Watch expressions accept decimal floating literals, arithmetic, mixed integer/floating arithmetic, comparison, and logical operators, including Infinity, NaN and signed zero when read from memory. The debugger evaluates observations locally; target execution remains entirely native. Existing watch grammar restrictions (no function calls, assignment or general casts) apply.

O2/O3/Os source stepping uses actual emitted mappings; removed functions and helper code may be unmapped. Use O0 to compare source flow. Booted A8B1 and A8X binaries do not automatically attach C-source debug maps after handoff; disassembly and system inspection remain available.
