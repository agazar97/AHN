# AHN-8 C compiler and ABI — v0.3.0

## Status

This is the initial freestanding C compiler for ISA v1.0, written in C#.
It supports a useful subset of C in a single translation unit. It is not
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
| Types | char, signed and unsigned char, short, int, unsigned, signed, void, bool / _Bool, pointers |
| Names | Case-sensitive C identifiers, global variables, automatic local variables and parameters, nested block scopes, file-scope typedef |
| Functions | Definitions, forward prototypes, named parameters, nested calls and recursion. No overloading, indirect calls or variadic arguments |
| Arrays | Fixed-size one-dimensional arrays of supported scalar types, indexing, inferred bound from initializer, array-to-pointer decay, pointer arithmetic |
| Expressions | Unary + - ~ ! & *, pre/post increment and decrement, arithmetic + - * / %, comparisons, bitwise operations, shifts, && and || with short circuit, ?:, assignment and compound assignment, comma, casts, sizeof |
| Control | if/else, while, do/while, for, break, continue, return |
| Initializers | Scalar expressions, array initializer lists and byte strings. Omitted elements of initialized arrays become zero. Globals without an initializer become zero at reset |
| Literals | 16-bit integers in decimal, hexadecimal, octal and binary, optional U suffix, byte character and string literals with common escapes |
| Qualifiers | const objects and pointers, volatile accesses. Every access is emitted, so memory-mapped byte registers can be accessed with volatile pointers |
| Preprocessing | // and /* */ comments, simple object-like #define and #undef, recognized stdint.h, stdbool.h and stddef.h include names |
| Entry | int main(void), void main(void), or equivalent empty parameter list |

The recognized headers provide built-in type aliases only (no filesystem
search). Available aliases are int8_t, uint8_t, int16_t, uint16_t, intptr_t,
uintptr_t, ptrdiff_t and size_t, with bool/true/false and NULL. There are no
standard library functions or hosted services.

Unsupported: long and 32-bit or larger arithmetic, floats, structs,
unions, enums, switch, goto, local static declarations, extern objects,
multi-dimensional arrays, variable-length arrays, function pointers,
variadic functions, user headers, conditional preprocessing, function
macros, separate translation units, object files and linking. There is
no inline assembly in C, heap allocator, printf, C runtime library,
interrupt-handler syntax, or optimizing register allocator. Some valid C
declarators, initializers, conversions and qualifiers are outside the
implemented grammar. Some nonstandard C forms may also be accepted.
Compiler diagnostics cover the implemented grammar and type checks,
not every violation of ISO C.

## Target data model

| Type | Width | Representation / range |
| --- | --- | --- |
| char, unsigned char, uint8_t | 1 | unsigned, 0 to 255 |
| signed char, int8_t | 1 | two's complement, -128 to 127 |
| bool, _Bool | 1 | normalized to 0 or 1 |
| short, int, int16_t | 2 | two's complement, -32768 to 32767 |
| unsigned short, unsigned int, uint16_t | 2 | unsigned, 0 to 65535 |
| all object pointers | 2 | byte addresses, 0000..FFFF |
| size_t, uintptr_t | 2 | unsigned |
| ptrdiff_t, intptr_t | 2 | signed |
| void | none | no value |

Word representation is little-endian. Objects and arguments may be
unaligned. Array element stride equals sizeof(element). Byte integers
promote to signed int (all byte values fit). Mixed word integer
operations use unsigned arithmetic if either operand is unsigned.
A shift's left operand determines signedness. Arithmetic stores results
modulo 2^16 or modulo 2^8 after a byte conversion. Signed right shift is
arithmetic. Shift counts are masked to 0..15 as a compiler extension.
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
by zero traps are built into the C runtime.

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

Arguments are evaluated in source order and pushed left to right as
16-bit words. Each argument is converted to the declared parameter type.
CALL then pushes the return address. For N parameters and zero-based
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
argument words with ADJSP. RP0 holds the returned value. Ordinary
generated functions preserve RP3 and leave the machine stack balanced.
A void return and falling through a function body produce zero in RP0.

Compiler-internal arithmetic helpers use RP0 and RP1 for inputs and RP0
for output. Multiplication uses a shift-and-add routine. Division uses
restoring division and sign conversion. These helpers are emitted only
if runtime computation needs them. The compiler reserves internal
labels beginning with double underscores; its exported assembly uses
mangled labels for user functions and variables.

Calling convention and placement are provisional compiler v0.3.0 design
choices. They preserve the ISA and leave room for future linking, library
routines, register allocation and interrupt ABI work.

## Debugging notes

Studio generates an instruction-address-to-C-line map and runtime
variable metadata at compilation. Step C (F11) runs to a different
mapped line, possibly inside a call, or until a halt, breakpoint or the
50,000-instruction single-command budget. It is a basic source line step
rather than a full step-over / step-out implementation. Several
statements on one line may execute together. Startup, epilogue and
helper instructions may have no source mapping. F10 remains a faithful
single-instruction step.

F9 sets the breakpoint on the first emitted instruction for the caret
line; disassembly rows allow individual address breakpoints. A
source edit followed by a successful C compile clears breakpoints if
the source changed. Green background marks the mapped current line;
red indicates a mapped breakpoint. The Variables view shows global
values and the current frame's in-scope parameters and locals where
metadata is available (no caller-frame unwinding yet). Values reflect
actual memory bytes. Uninitialized variables and partially initialized
objects may show undefined or transitional values. Pointer values are
displayed as addresses, and arrays show up to twelve elements.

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
runtime trap (when compiling directly from .c).
