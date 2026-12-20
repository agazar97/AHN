# AHN-8 object files and linker — v2.1.0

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
