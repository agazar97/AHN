> **M8C.6.4 / Studio 2.1.0-beta.4:** O0, O1 (default), O2, O3 and Os are supported. See [advanced optimization reference](M8C6.4-OPTIMIZATION.md) for the current compiler and runtime behavior; earlier baseline descriptions below remain for context.

> **M8C.6.3 / Studio 2.1.0-beta.3:** New language features, native math.h, runtime utilities and typed union/local-static debugging are specified in [M8C6.3-LANGUAGE-LIBRARY.md](M8C6.3-LANGUAGE-LIBRARY.md). Earlier baseline descriptions below remain for context.

# AHN-8 runtime library — v2.1.0-beta.2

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
| stddef.h | size_t, ptrdiff_t, NULL (built-in aliases/constants); no offsetof |
| limits.h | Target CHAR_BIT and 8/16/32/64-bit integer limit macros |
| float.h | Binary32/binary64 precision, range, epsilon, subnormal limits and fixed evaluation/rounding macros |
| string.h | memcpy, memmove, memset, memcmp, memchr, strlen, strcpy, strncpy, strcat, strncat, strcmp, strncmp, strchr, strrchr, strstr |
| ctype.h | isalnum, isalpha, isblank, iscntrl, isdigit, isgraph, islower, isprint, ispunct, isspace, isupper, isxdigit, tolower, toupper |
| stdlib.h | abs, atoi, rand, srand, malloc, calloc, realloc, free |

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
family. Unused families consume no linked text or static RAM. The ahn8_softfloat.c family implements native binary32/64 floating point, selected on demand; see M8C6.2-FLOATING-POINT.md. The independent ahn8_wmul.c and ahn8_wdiv.c families implement wide multiplication and division on the target; see M8C6.1-WIDE-INTEGERS.md. Each
object contains its entire family; function-level elimination is
future optimization work. The normal C ABI is used, not a simulator
ABI. Built-in names and runtime module names are reserved; do not
provide duplicate definitions when using the bundled libraries.
The link map and Objects export include every selected runtime object.
Startup initializes globals in module order after clearing all BSS.
Use ordinary constant global initializers and call runtime functions
from main or subsequent functions.

The runtime implementation is not a full hosted C standard library.
There is no stdio, printf, host filesystem or time service, math.h transcendental library or fenv,
variadic calls, OS process interface or actual external I/O controller
model. SPI, I²C and UART remain hardware/system milestones.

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
The preprocessor supports object-like #define (including empty guards),
#undef, #ifdef/#ifndef/#if/#elif/#else/#endif, #pragma once and #error.
#if/#elif support integer literals, simple integer macro names and
defined(NAME) / !defined(NAME), not general preprocessor expressions.
No function macros, line splicing, token pasting or system headers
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
