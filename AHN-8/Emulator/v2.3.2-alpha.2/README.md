# v2.3.2-alpha.2 source candidate

See [ALPHA2-OVERLAYS.md](ALPHA2-OVERLAYS.md) and [VALIDATION-v2.3.2-alpha.2.txt](VALIDATION-v2.3.2-alpha.2.txt) for the new features, build commands and verification limits.

> **Current release: v2.3.1.** See RELEASE-v2.3.1.md for native system upgrades and disk migration.

> **v2.3.2 IRQ candidate:** based on the released v2.3.1 source, with BIOS ABI 1.3 and all eight PIC IRQ sources. Read IRQ-SDK-v1.3.md and BUILD-AND-RELEASE-v2.3.2.md; the Windows release must be built and verified using Build-v2.3.2.ps1.

# AHN-8 Studio v2.3.0

See [RELEASE-v2.3.0.md](RELEASE-v2.3.0.md) for the developer and application SDK release, usage and limits.


A C cross-compiler, two-pass assembler, relocatable object linker, multi-file project IDE, instruction-level CPU emulator and desktop debugger for AHN-8 ISA v1.0. The CLI and graphical application share the same managed C# compiler, assembler and CPU. Compilation and execution are local and offline. See [C language and ABI](C-REFERENCE.md) for supported language features, calling convention and limitations. See [Object files and linking](LINKER-REFERENCE.md) for the new toolchain and project format.

![AHN-8 Studio at a C source breakpoint](Studio.png)

## v2.2.0

Normal Build/Run now supports Bare metal and Boot / BIOS; Disk Image Manager supports new or existing AHN-8 FAT32 images. See [RELEASE-NOTES-v2.2.0.md](RELEASE-NOTES-v2.2.0.md) and [STUDIO-USER-GUIDE-v2.2.0.md](STUDIO-USER-GUIDE-v2.2.0.md).

## v2.1.0 stable release

Native boot ROM v1.2, BIOS ABI 1.1, C HAL/console/FAT32 SDK, A8X loader, native shell and editor, 32/64-bit integer and binary32/64 floating point, math library, extended C subset, O0/O1/O2/O3/Os, and Windows x64 offline installer. ISA v1.0 is unchanged. Current manuals in docs: Studio User Guide, Compiler Toolchain Reference, BIOS and SDK Reference, Bootloader and System Software Reference. Matching editable Markdown sources at the root supersede older milestone addenda, whose original versions are included for history. See RELEASE-NOTES-v2.1.0.md and VALIDATION-v2.1.0.txt.

## v1.0.0 stable software baseline

ISA v1.0, C ABI, A8O-1 objects, AHN8-PROJECT-1 projects and AHN8-DEBUG-1
debug metadata remain compatible with v0.7.0. No CPU instruction or
memory-map changes were introduced. The release includes the portable
Windows x64 program, an offline per-user Windows setup executable,
a complete user guide, the ISA specification, technical references,
source and repeatable tests. See [RELEASE-NOTES.md](RELEASE-NOTES.md),
[BUILD-AND-RELEASE.md](BUILD-AND-RELEASE.md) and [docs/AHN-8_Studio_v1.0.0_User_Guide.pdf](docs/AHN-8_Studio_v1.0.0_User_Guide.pdf).

## What's new in v0.7.0

- C optimization O1 (default) and O0 baseline, selectable in Studio and CLI.
- Every successful build of a saved project writes a versioned build directory beside the project, complete with actual relocatable A8O modules, their assembly, linked assembly, binary, map, listing, symbols, section statistics and typed debug metadata.
- Stats tab summarizes ROM, RAM, modules, instruction count and observed hardware-stack and C-frame high-water marks.
- Variables tab shows expandable typed struct and array values; Watches evaluates read-only C expressions, including fields, indexing, pointers, arithmetic, comparisons and logical operators.
- F10 C Step Over, F11 C Step Into, F12 one machine boundary event. User breakpoints still stop either source stepping command.
- See [DEBUGGER-REFERENCE.md](DEBUGGER-REFERENCE.md) and [OPTIMIZATION-REFERENCE.md](OPTIMIZATION-REFERENCE.md).

## What's new in v0.6.0

- Actual target-side freestanding C library: seven standard headers,
  memory and string functions, ASCII ctype, basic numeric and random
  utilities, and a 2 KiB first-fit heap (malloc, calloc, realloc, free).
  The linker adds required library families automatically.
- Shared .h files in projects, quoted includes, include guards,
  simple conditional preprocessing and debugger file/line mapping.
- **+H** and **Rename** in the project editor. Renaming a header updates
  quoted include references; the project continues to save embedded files.
- Blue enum values, purple structure tags/typedef names, amber member
  references. Highlighting derives names from current project sources.
- Intermediate execution speeds from 10 through 50,000 steps/s, in
  addition to 1, 5, 50 and Full speed.
- New **Project · Runtime demo**. Break on line 18 in packet.h, run
  from main.c and inspect the call into the header. Continue to RP0=002A
  (42); last.text contains AHN8.

![Runtime demo and header-aware debugger](Studio-Runtime.png)

See [RUNTIME-REFERENCE.md](RUNTIME-REFERENCE.md) for precise support,
heap layout, header syntax, runtime source and limitations. The ISA
and scalar ABI are unchanged. Compiler optimization remains v0.7.0.

## Start on Windows x64

Run the v2.3.0 offline setup executable to install for the current user (Start menu, optional desktop shortcut and Settings uninstall entry); or use the portable ZIP below. Setup is unsigned; verify the release checksums. See RELEASE-NOTES.md for the native Windows test scope.

Extract the entire Windows ZIP, then double-click **Ahn8.Studio.exe** in AHN-8-Studio. Keep the DLLs and data files next to it. The package includes its .NET runtime. For the command line, open PowerShell in that folder.

```powershell
.\Ahn8.Cli.exe compile examples\maze.c -o maze.bin --asm maze.generated.asm --list maze.lst --symbols maze.sym
.\Ahn8.Cli.exe run examples\maze.c
.\Ahn8.Cli.exe assemble examples\countdown.asm -o sum.bin --list sum.lst --symbols sum.sym
.\Ahn8.Cli.exe run sum.bin --bus
.\Ahn8.Cli.exe debug examples\service.asm
```

## First C debugging session

The Fibonacci example opens already compiled. Choose **New C** for a fresh file, or **Open** for a .c file. Press F5 to compile and run (a second run from HALT resets the CPU first), or Ctrl+Enter to compile only. The first 12 Fibonacci numbers appear in memory at 8000, and the final value, 89 decimal, appears in RP0 and the status bar.

Click the gutter just to the left of the line number on the `return terms[11];` line, or place the caret there and press F9. A red dot marks a source breakpoint. Reset, then Run. Inspect the Variables panel to see local integers and global array values. F11 steps into the next mapped C line, F10 steps over a call on the current source line, and F12 executes a single machine instruction. Choose Build to read the generated assembly and machine listing. Export ASM writes a complete, reassemblable source file and Export BIN writes the original load image.

| Example | Expected result |
|---|---|
| C · Fibonacci | RP0=0059, twelve terms at 8000 |
| C · Maze solver | RP0=0020 (32 moves), ASCII maze at 8000, 20 34 at 8080 |
| C · Insertion sort | RP0=00FF, array at 8000 sorted in ascending order |
| C · Recursion | RP0=02D0 (720), recursive factorial |
| C · RAM message | ASCII message at 8000 and 8010 |
| C · Telemetry | RP0=0031, packed samples, history matrix, totals 32 and -3 |
| ASM · Maze solver | Same 130-byte maze result as C, with hand-written assembly |

## Multi-file projects (introduced in v0.4.0)

![A breakpoint in math.c, reached from main.c](Studio-Project.png)

1. Select **Project · C squares** in Examples. The project contains main.c and math.c.
2. Select math.c in the project file selector. Click the gutter on line 13, `return multiply(x, x);`.
3. Switch to main.c and press F5. The debugger stops in math.c and follows the current source file automatically. Explore the Variables tab.
4. Click the red dot again to remove the breakpoint, then F5 to finish. RP0 holds 001E (30). RAM at 8000 holds five 16-bit squares (1, 4, 9, 16, 25), followed by the call count 5.
5. The Build tab includes the link map and final assembly. Objects exports a ZIP containing each actual relocatable .a8o module and the map. Project starts a new project; +C, +H and +ASM add C, header and assembly files; Import copies source into the project, Rename renames the selected file and adjusts quoted includes for a header, and × removes the selected file. Save as… writes a self-contained .a8proj file.

Mouse-click breakpoints also work in standalone C and assembly editors. Small gray dots indicate executable source lines. A red dot is a resolved breakpoint and an amber ring is pending after edits or when no address is mapped. Click again to remove. A breakpoint set before compilation binds during the next successful build if the line maps to an instruction. Breakpoints live in the current debugging session, not in the saved project file.

For independent compilation and linking:

```powershell
.\Ahn8.Cli.exe compile examples\project\main.c -c -o main.a8o
.\Ahn8.Cli.exe compile examples\project\math.c -c -o math.a8o
.\Ahn8.Cli.exe link main.a8o math.a8o -o squares.bin --map squares.map --asm squares.asm
.\Ahn8.Cli.exe run squares.bin
.\Ahn8.Cli.exe build examples\squares.a8proj -o squares.bin
.\Ahn8.Cli.exe run examples\squares.a8proj
```

Project · ASM call links two assembly modules and returns 42 in RP0 and RAM at 8000. See LINKER-REFERENCE.md for details on imports, exports, relocations and the link memory layout.

## Assembly debugging session

1. Choose **Countdown** from Examples. At the top of the disassembly, the green highlight marks the next instruction. The left pane highlights the corresponding source.
2. Click address **100C** in Disassembly. A red dot marks a breakpoint. Click **Run** or press F5. The CPU stops before ST. R0 reads 06 and address 8000 still contains 00.
3. Click **Step ASM** or press F12. The memory row at 8000 changes to 06. Select **Bus** to see the write and the preceding instruction fetches. Both trace views show the latest record first.
4. Click **Run** again. HALT retires as instruction 13. PC is 1011 and the zero flag is set.
5. Change the initial count from 3 to 5 in the editor. Press Ctrl+Enter to assemble and load. Click **Clear all** under the disassembly to remove the breakpoint, then run. Address 8000 should now contain 0F, decimal 15.

## Desktop controls

| Control | Behavior |
|---|---|
| New C, New ASM, Project, Open, Save as… | Start a template, open UTF-8 .c, .h, .asm or .s source, an embedded .a8proj project or a flat .bin image, or save source/project. Ctrl+O and Ctrl+S open the file dialogs. |
| Compile / Assemble | Ctrl+Enter rebuilds from source, clears RAM, installs the image and reads the reset vector; projects compile each file and link. The Build tab shows generated assembly (for C), a listing and symbols, or a diagnostic. |
| Export BIN / Export ASM | Save the original built image or generated or linked assembly, excluding runtime changes. Export is disabled while edits await compilation. |
| Run / Pause, Step | F5 toggles continued execution and auto-builds edited C or projects. F12 executes a single boundary event. An interrupt entry counts as a boundary event. |
| Into / Over / source breakpoint | F11 steps into, F10 steps over (ASM-only projects: F10 also steps one instruction). Click the source gutter or press F9 to toggle a source-line breakpoint. |
| Variables | C globals and current-frame parameters and locals. Array previews show up to twelve elements. Scroll horizontally for long values. |
| Reset | Ctrl+R restores the CPU from the vector and keeps RAM, breakpoints and external IRQ level. Assemble for a clean image. |
| Speed | Choose 1–50,000 target steps/s or run in bounded batches at full speed. This controls UI pacing, independent of physical clock frequency. |
| Disassembly | Click an instruction to toggle an address breakpoint. Enter a hex address or symbol and click Go to inspect another location. PC returns to the current instruction. Browsing leaves the PC untouched. |
| Breakpoints | Stops before executing the instruction. Continue skips that stop once. Assembly addresses persist on reassembly of the current file. Source breakpoints follow line edits and are rebound to relocated addresses on rebuild. Amber indicates a pending source breakpoint. Review breakpoints after replacing code. Opening a different file/project clears the set. |
| Memory | Enter a hexadecimal start address or a C symbol. Go or Enter updates the view. − and + page by 128 bytes. The last written row is amber. |
| Stack and Symbols | View raw little-endian pairs starting at SP or consult resolved symbol values. SP points to the top occupied byte on a nonempty stack. |
| Trace and Bus | Inspect the most recent 256 CPU events or 512 individual transfers. Clear affects only the selected log or breakpoint collection. |
| IRQ and NMI | Hold or release the IRQ level, or latch one NMI edge. For assembly and binary programs, press Step or Run to sample inputs while paused or halted. C programs have no interrupt handlers in this release. |

In **Examples → IRQ and NMI**, Run stops at HALT. Click Pulse NMI then Run. The first byte at 8000 increments. For IRQ, turn IRQ on, Step once to enter the handler, turn IRQ off, then Run. The second byte increments. A continuously asserted IRQ will retrigger after RETI. The other assembly examples define only their required vectors.

Selecting another example, opening a file or closing the window prompts before discarding unsaved edits. The binary loader expects an image at address 0000 with the little-endian reset vector at 0000–0001. Raw code without a reset vector is supported by the CLI with --at.

## Build the source on Windows, Linux or macOS

Use the .NET 10 SDK. Open Ahn8.sln in an IDE or run these commands from the source directory. The first desktop build restores Avalonia and AvaloniaEdit from NuGet. Set AVALONIA_TELEMETRY_OPTOUT=1 and DOTNET_CLI_TELEMETRY_OPTOUT=1 if you want to disable build-time telemetry (the release build uses both). The CPU, CLI, assembler and ISA tests need no third-party packages.

```sh
dotnet build Ahn8.sln -c Release -m:1
dotnet run --project src/Ahn8.Desktop -c Release --no-build
dotnet run --project tests/Ahn8.Tests -c Release --no-build
dotnet run --project tests/Ahn8.Desktop.Tests -c Release --no-build
dotnet run --project tests/Ahn8.Compiler.Tests -c Release --no-build
dotnet run --project tests/Ahn8.Setup.Tests -c Release --no-build
```

All four test projects are executables and return a nonzero exit code on failure. The desktop tests render through Avalonia.Headless and Skia. They simulate mouse input and inspect controls. They do not operate the host's native file dialogs. The portable CLI in the source ZIP requires a .NET 10 runtime. After editing code use the rebuilt projects instead of the portable copy.

## Assembly language

This example is complete. It produces a zero-filled image with an entry at 1000 and a data write to 8000.

```asm
.equ OUTPUT, 0x8000
.org 0
.word start

.org 0x1000
start:
    LDI R1, 0b00101010
    ST [OUTPUT], R1
    HALT
```

- All 86 mnemonics and register names follow the ISA manual. Identifiers are case insensitive, start with a letter or underscore and contain letters, underscores or digits. Register names are reserved. A semicolon begins a comment.
- Labels use a trailing colon and can precede an instruction on the same line. A forward label can be used as an immediate, a branch destination, an address or a data value.
- Use decimal, 0x hex or 0b binary. Expressions support addition and subtraction. Define constants as `.equ NAME, expression`. Forward constant references are supported unless the value is needed to place an earlier .org.
- `.org address` changes the location counter. Holes contain zero. The image starts at byte zero and ends at the highest emitted address. The assembler rejects overlaps and output spanning the physical address limit.
- `.byte 1,-1,0xFF` and `.word entry,0x1234` emit lists. Words are little-endian. Byte and word constants can use the full unsigned range or the signed negative range. Addresses are unsigned.
- Relative transfers use a label or unsigned absolute target, including modular crossings of FFFF. Write an explicit signed delta as `JR +8` or `BNE -6`. The base is the address after the instruction. Displacements outside −128 through +127 produce an error. ADJSP always takes a signed delta.
- Address syntax includes `LD R0,[0x8000]`, `STX [RP2],R1`, `LDXI16 RP0,[RP1-2]` and `STS [SP+3],R4`. Commas are required. The assembler does not infer a different mnemonic or expand an out-of-range branch.
- The default output is a flat binary; -c produces relocatable A8O and the linker combines objects. Assembler macros are not supported.

## CLI from source

```sh
dotnet portable/Ahn8.Cli.dll compile examples/maze.c -o maze.bin --asm maze.generated.asm
dotnet portable/Ahn8.Cli.dll run examples/maze.c
dotnet portable/Ahn8.Cli.dll debug examples/maze.c
dotnet portable/Ahn8.Cli.dll assemble examples/countdown.asm -o sum.bin --list sum.lst --symbols sum.sym
dotnet portable/Ahn8.Cli.dll run sum.bin --bus
dotnet portable/Ahn8.Cli.dll run examples/countdown.asm --trace
dotnet portable/Ahn8.Cli.dll debug examples/service.asm
```

With no -o option the assembler writes the source basename with a .bin extension. Use distinct output paths. The listing and symbols options are optional. The compile command also accepts --asm for annotated assembly. The CLI debugger operates at machine instruction level even for C inputs. A source error reports its line number before any output is written. For raw code use `run code.bin --at 1000` to install a reset vector automatically. For source use .org to place the code.

## Try a breakpoint

```sh
dotnet portable/Ahn8.Cli.dll debug
```

Enter these commands one line at a time. This stops before the store, executes just that instruction and displays the resulting byte.

```text
d 1000 7
b 100C
c
bus on
s
m 8000 1
c
q
```

The store trace includes `W8000=06`. Continue stops when HALT retires. Pressing step while halted polls the boundary. An eligible interrupt releases normal halt. Only reset releases an illegal halt.

| Command | Action |
| --- | --- |
| s | One boundary event |
| c [N] | Run until halt, fault, breakpoint or the decimal event limit |
| r | Inspect byte registers, pairs, flags, stack and interrupt state |
| d [HEX] [N] | Disassemble from an address or current PC |
| m HEX [N] | Dump flat memory |
| b [HEX] | Toggle a breakpoint or list breakpoints |
| trace on / off | Show executed instructions |
| bus on / off | Include ordered byte transfers and turn on step output |
| irq on / off | Hold or release the external IRQ line |
| nmi | Queue one edge for the next boundary |
| reset | Reset the CPU while preserving RAM, breakpoints and the external IRQ level |
| q | Exit |

Breakpoints stop before the boundary at a running PC, including before interrupt arbitration. Continuing from that stop skips the same breakpoint once. Counts are decimal. Addresses accept hexadecimal with or without 0x.

Batch exit codes are 0 on normal halt, 1 for input errors, 2 for an illegal instruction 3 at the step limit and 4 for a recognized C runtime trap when run from .c input. The limit defaults to 1,000,000 boundary events. Trace rows show the address before the step, then the fetched bytes, operation and state after the step.
## Embed the core

Reference the Ahn8.Core project. Construct memory before resetting the CPU. The CPU never reads an implicit vector at construction time.

```csharp
using Ahn8;

var ram = new FlatRam();
ram.Load(File.ReadAllBytes("examples/countdown.bin"));
var cpu = new Cpu(ram);
cpu.Transferred += t => Console.WriteLine(t);
cpu.Reset();
for (int i = 0; i < 1000; i++)
{
    StepResult step = cpu.Step();
    if (step.Kind == StepKind.Fault)
        throw new InvalidOperationException($"Illegal instruction at {step.Start:X4}");
    if (cpu.State.Mode == CpuMode.Halt) break;
}
Console.WriteLine($"Sum = {ram.Read(0x8000)}");
```

## Scope and design

- Ahn8.Core contains CPU state, instruction decoding, disassembly, execution and byte buses. Register pairs share the byte array. A completed step returns its captured instruction without rereading memory.
- Ahn8.Cli hosts a 64 KiB flat test machine. Its memory inspector reads that RAM directly. The console uses no physical peripherals.
- Ahn8.Tests checks the original JSON corpus, sweeps decoder selectors and arithmetic cases, replays both example programs and checks interrupt and device behavior. The test vectors stay outside the core and its runtime assembly.
- A mapped system can wrap RAM in a MappedBus and connect IBus devices over disjoint inclusive address ranges. Each device receives offsets from its base. Unmapped locations fall through to the backing bus. Device reads may have side effects. Trace callbacks should observe only. Do not reenter Step from callbacks.
- Step samples Inputs at instruction boundaries. Pass Irq on every step where the external level is high. Pass NmiEdge on a new edge only. A second edge inside NMI remains pending. Nested INT or IRQ returns leave an enclosing NMI active. Interrupt entry and reset are distinct events. INT itself retires as one instruction.
- The implementation follows the manual's deterministic boundary profile. Reset clears unspecified registers for repeatability. Nonzero reserved selector bits stop fetching immediately. RETI masks saved flags to 1F and follows the manual's unpaired return convention.
- All transfers complete synchronously. Timing, READY stalls, mid-transfer reset, physical clock rate and real SPI, I²C and UART device models remain outside this build. Instruction and transfer counts are separate from clock cycles.
- Ahn8.Assembler returns an image, a listing and a symbol table from Ahn8.Assembly.Assembler.Assemble(source). It uses the core decoder's formats to size instructions.
- Ahn8.Compiler performs lexing, parsing, type checking, constant folding, source mapping and code generation for freestanding C translation units. It calls Ahn8.Assembler to emit either a flat image or relocatable objects. Ahn8.Assembler also implements the object linker. All code remains normal ISA v1.0.
- Ahn8.Desktop hosts the Avalonia UI. Its CPU runs on the dispatcher in short batches. The assembly and binary views share one flat RAM image. When loading very large programs the disassembly shows a moving window. Use Go to jump directly to an address.

## Build a standalone distribution

Publish the desktop and CLI projects independently to separate output directories. Substitute a different .NET runtime identifier if required.

```sh
dotnet publish src/Ahn8.Desktop -c Release -r win-x64 --self-contained true -m:1 -o release/studio
dotnet publish src/Ahn8.Cli -c Release -r win-x64 --self-contained true -m:1 -o release/cli
```

The packaged Windows distribution shares a runtime between the two executables. Source builds do not need that distribution. Third-party notices are in the notices directory.

## Release validation

See M8B3-VALIDATION.txt for alpha.3 results; TEST-RESULTS.txt describes the earlier stable release. The Windows x64 distribution is cross-compiled on Linux. Native Windows launch and file dialogs have not been tested on a Windows machine. The same managed UI code was exercised using headless Avalonia with actual rendered output and simulated user interaction.

### v0.7.0 debugger screenshots and build outputs

![Read-only watches and live section/stack statistics](Studio-Watches.png)

![Expandable aggregate values](Studio-Typed-Variables.png)

A real output generation for the Runtime demo is included under
`examples/generated/runtime-build/`, including all selected runtime
objects and assembly sources. For a build from your own saved project, open
the Stats tab and click Outputs. See DEBUGGER-REFERENCE.md.


## M8C.2 / 2.1.0-alpha.2 — Native BIOS and SDK
The new resident BIOS has 15 stable ROM entry points and 14 native C HAL functions.
Choose BIOS · C SDK dashboard or export a C project with Build SD. Refer to
M8C2-BIOS-SPEC.md / docs/AHN-8_BIOS_SDK_Reference_Manual_v1.0.pdf for the ABI,
boot target, service reference, storage precautions and examples.

## 2.1.0-alpha.3 - M8C.3
Native read-only FAT32 application library, A8X1 executable packaging, BIOS ABI 1.1 and staged ROM-mediated launch. See [M8C3-README.md](M8C3-README.md) for running the demo and [M8C3-FS-SPEC.md](M8C3-FS-SPEC.md) for the technical contract.

## 2.1.0-alpha.4 - M8C.4
Native AHN-8 shell, PS/2 text console and constrained FAT32 root file create/rename/delete. See [M8C4-README.md](M8C4-README.md) and [M8C4-SHELL-SPEC.md](M8C4-SHELL-SPEC.md). The shell image mounts read-only by default; use Storage's Copy shell disk action with writable explicitly selected for persistent file changes.

## Studio 2.1.0 system software
See M8C5-README.md, M8C5-SYSTEM-SPEC.md and docs/AHN-8_Studio_v2.1.0_User_Guide.pdf for the native shell, text editor and writable disk workflow.

## Studio 2.1.0-beta.1
See M8C6.1-README.md and M8C6.1-WIDE-INTEGERS.md for the native 32/64-bit integer compiler extension.
