> **M8C.6.4 / Studio 2.1.0-beta.4:** O0, O1 (default), O2, O3 and Os are supported. See [advanced optimization reference](M8C6.4-OPTIMIZATION.md) for the current compiler and runtime behavior; earlier baseline descriptions below remain for context.

> **M8C.6.3 / Studio 2.1.0-beta.3:** New language features, native math.h, runtime utilities and typed union/local-static debugging are specified in [M8C6.3-LANGUAGE-LIBRARY.md](M8C6.3-LANGUAGE-LIBRARY.md). Earlier baseline descriptions below remain for context.

# AHN-8 C compiler and ABI — v2.1.0-beta.2

**Floating-point extension:** M8C6.2-FLOATING-POINT.md is the normative addendum for binary32 float and binary64 double and their arithmetic, conversions, ABI and debug semantics.

**Wide integer extension:** M8C6.1-WIDE-INTEGERS.md is the normative addendum for signed and unsigned 32/64-bit arithmetic, data model, literals, ABI and wide debugger metadata. It supersedes any narrower historical examples below.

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
| Types | char, signed and unsigned char, short, int, long, long long, float, double, unsigned, signed, void, bool / _Bool, pointers, enum (int representation), packed struct |
| Names | Case-sensitive C identifiers, global variables, automatic local variables and parameters, nested block scopes, file- and block-scope typedef |
| Functions | Definitions, forward prototypes, named parameters, nested calls and recursion. No overloading, indirect calls or variadic arguments |
| Arrays | Fixed-size arrays of scalar and struct objects, up to 8 dimensions, indexing, inferred bound from initializer, array-to-pointer decay, pointer arithmetic |
| Expressions | Unary + - ~ ! & *, pre/post increment and decrement, arithmetic + - * / %, comparisons, bitwise operations, shifts, && and || with short circuit, ?:, assignment and compound assignment, comma, casts, sizeof, struct . and -> member access and aggregate assignment |
| Control | if/else, while, do/while, for, switch/case/default with fallthrough, break, continue, return |
| Initializers | Scalar expressions, nested positional aggregate initializer lists, struct copies and byte strings. Omitted elements of initialized aggregates become zero. Globals without an initializer become zero at reset |
| Literals | 8/16/32/64-bit integers in decimal, hexadecimal, octal and binary, U/L/LL suffix combinations, decimal floating literals with optional exponent and f/F suffix, byte character and string literals with common escapes |
| Qualifiers | const objects and pointers, volatile accesses. Every access is emitted, so memory-mapped byte registers can be accessed with volatile pointers |
| Preprocessing | // and /* */ comments, simple object-like #define and #undef, target stdint.h, stdbool.h, stddef.h, limits.h, float.h, string.h, ctype.h, stdlib.h; quoted project headers, guards and simple conditionals |
| Entry | int main(void), void main(void), or equivalent empty parameter list |

The bundled freestanding library is compiled as normal target C.
See RUNTIME-REFERENCE.md for headers, function signatures, heap layout,
preprocessing, linking and limitations. Built-in aliases include int8_t,
uint8_t, int16_t, uint16_t, int32_t, uint32_t, int64_t, uint64_t, intptr_t, uintptr_t, ptrdiff_t, size_t, bool,
true, false and NULL.

Unsupported: long double, hexadecimal floating literals, complex arithmetic, unions,
goto, local static declarations, variable-length arrays, general
parenthesized declarators, function pointers, variadic functions,
full preprocessor expressions and function macros. No inline assembly,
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
the existing word-argument ABI. Bit fields, unions, flexible array
members, compound literals, designated initializers and anonymous
members are not implemented. Struct equality is not defined.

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
| F000–FFFF | Future memory-mapped peripherals |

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

Studio is currently a flat 64 KiB emulator. In future hardware the same
load/store instructions can address dedicated SPI, I²C and UART
controllers via memory-mapped registers. A word transfer is two byte
transfers and is not atomic. Until actual controller models exist,
reading or writing those addresses in Studio simply accesses RAM.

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
objects are private to the translation unit. Local static variables
remain unsupported. External declarations need compatible types
across C modules and a matching definition in one linked object.
Unused external objects may still require a definition.

Each module emits a local initializer routine. One linked startup
clears all static storage and calls these initializers in input-module
order before invoking the unique main function. Prefer constant
global initializers. A8O is the native object format, not ELF or COFF.
See [LINKER-REFERENCE.md](LINKER-REFERENCE.md) for exact symbol naming,
relocation rules and mixed C/assembly linkage. The legacy one-file
compiler path remains available and does not resolve external objects.
