> **M8C.6.4 / Studio 2.1.0-beta.4:** O0, O1 (default), O2, O3 and Os are supported. See [advanced optimization reference](M8C6.4-OPTIMIZATION.md) for the current compiler and runtime behavior; earlier baseline descriptions below remain for context.

> **M8C.6.3 / Studio 2.1.0-beta.3:** New language features, native math.h, runtime utilities and typed union/local-static debugging are specified in [M8C6.3-LANGUAGE-LIBRARY.md](M8C6.3-LANGUAGE-LIBRARY.md). Earlier baseline descriptions below remain for context.

# AHN-8 Studio 1.0.0 — build outputs and source debugger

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
O0/O1 indicates selected optimization level; code selections count the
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
module and lifetime. Types are module-local graphs with packed struct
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
and conditional selection. Target integer width is 16 bits; pointers use
target element sizes. Source macros, block-scope enum constants, casts,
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

## M8C.6.2 floating-point watches

float and double are displayed using their round-trip decimal representation and raw hexadecimal binary32/binary64 bits. Watch expressions accept decimal floating literals, arithmetic, mixed integer/floating arithmetic, comparison, and logical operators, including Infinity, NaN and signed zero when read from memory. The debugger evaluates observations locally; target execution remains entirely native. Existing watch grammar restrictions (no function calls, assignment or general casts) apply.
