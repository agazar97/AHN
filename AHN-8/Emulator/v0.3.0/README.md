# AHN-8 Studio v0.3.0

A C cross-compiler, two-pass assembler, instruction-level CPU emulator and desktop debugger for AHN-8 ISA v1.0. The CLI and graphical application share the same managed C# compiler, assembler and CPU. Compilation and execution are local and offline. See [C language and ABI](C-REFERENCE.md) for supported language features, calling convention and limitations.

![AHN-8 Studio at a C source breakpoint](Studio.png)

## Start on Windows x64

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

Place the editor caret on the `return terms[11];` line and press F9 to set a source breakpoint. Reset, then Run. Inspect the Variables panel to see local integers and global array values. F11 advances to the next mapped C line, including into a called function. F10 executes a single machine instruction. Choose Build to read the generated assembly and machine listing. Export ASM writes a complete, reassemblable source file and Export BIN writes the original load image.

| Example | Expected result |
|---|---|
| C · Fibonacci | RP0=0059, twelve terms at 8000 |
| C · Maze solver | RP0=0020 (32 moves), ASCII maze at 8000, 20 34 at 8080 |
| C · Insertion sort | RP0=00FF, array at 8000 sorted in ascending order |
| C · Recursion | RP0=02D0 (720), recursive factorial |
| C · RAM message | ASCII message at 8000 and 8010 |
| ASM · Maze solver | Same 130-byte maze result as C, with hand-written assembly |

## Assembly debugging session

1. Choose **Countdown** from Examples. At the top of the disassembly, the green highlight marks the next instruction. The left pane highlights the corresponding source.
2. Click address **100C** in Disassembly. A red dot marks a breakpoint. Click **Run** or press F5. The CPU stops before ST. R0 reads 06 and address 8000 still contains 00.
3. Click **Step** or press F10. The memory row at 8000 changes to 06. Select **Bus** to see the write and the preceding instruction fetches. Both trace views show the latest record first.
4. Click **Run** again. HALT retires as instruction 13. PC is 1011 and the zero flag is set.
5. Change the initial count from 3 to 5 in the editor. Press Ctrl+Enter to assemble and load. Click **Clear all** under the disassembly to remove the breakpoint, then run. Address 8000 should now contain 0F, decimal 15.

## Desktop controls

| Control | Behavior |
|---|---|
| New C, New ASM, Open, Save as… | Start a template, open UTF-8 .c, .asm or .s source or a flat .bin image, or save source. Ctrl+O and Ctrl+S open the file dialogs. |
| Compile / Assemble | Ctrl+Enter rebuilds from source, clears RAM, installs the image and reads the reset vector. The Build tab shows generated assembly (for C), a listing and symbols, or a diagnostic. |
| Export BIN / Export ASM | Save the original built image or generated C assembly, excluding runtime changes. Export is disabled while edits await compilation. |
| Run / Pause, Step | F5 toggles continued execution and auto-builds edited C. F10 executes a single boundary event. An interrupt entry counts as a boundary event. |
| Step C / source breakpoint | F11 advances to a different mapped C source line. F9 toggles an address breakpoint at the first instruction associated with the caret line. |
| Variables | C globals and current-frame parameters and locals. Array previews show up to twelve elements. Scroll horizontally for long values. |
| Reset | Ctrl+R restores the CPU from the vector and keeps RAM, breakpoints and external IRQ level. Assemble for a clean image. |
| Speed | Choose a target step rate or run in bounded batches at full speed. This controls UI pacing, independent of physical clock frequency. |
| Disassembly | Click an instruction to toggle an address breakpoint. Enter a hex address or symbol and click Go to inspect another location. PC returns to the current instruction. Browsing leaves the PC untouched. |
| Breakpoints | Stops before executing the instruction. Continue skips that stop once. Assembly addresses persist on reassembly of the current file. A successful changed C build or opening a new file clears breakpoints. Review them if code moves. |
| Memory | Enter a hexadecimal start address or a C symbol. Go or Enter updates the view. − and + page by 128 bytes. The last written row is amber. |
| Stack and Symbols | View raw little-endian pairs starting at SP or consult resolved symbol values. SP points to the top occupied byte on a nonempty stack. |
| Trace and Bus | Inspect the most recent 256 CPU events or 512 individual transfers. Clear affects only the selected log or breakpoint collection. |
| IRQ and NMI | Hold or release the IRQ level, or latch one NMI edge. For assembly and binary programs, press Step or Run to sample inputs while paused or halted. C programs have no interrupt handlers in this release. |

In **Examples → IRQ and NMI**, Run stops at HALT. Click Pulse NMI then Run. The first byte at 8000 increments. For IRQ, turn IRQ on, Step once to enter the handler, turn IRQ off, then Run. The second byte increments. A continuously asserted IRQ will retrigger after RETI. The other assembly examples define only their required vectors.

Selecting another example, opening a file or closing the window prompts before discarding unsaved edits. The binary loader expects an image at address 0000 with the little-endian reset vector at 0000–0001. Raw code without a reset vector is supported by the CLI with --at.

## Build the source on Windows, Linux or macOS

Use the .NET 10 SDK. Open Ahn8.sln in an IDE or run these commands from the source directory. The first desktop build restores Avalonia and AvaloniaEdit from NuGet. The CPU, CLI, assembler and ISA tests need no third-party packages.

```sh
dotnet build Ahn8.sln -c Release -m:1
dotnet run --project src/Ahn8.Desktop -c Release --no-build
dotnet run --project tests/Ahn8.Tests -c Release --no-build
dotnet run --project tests/Ahn8.Desktop.Tests -c Release --no-build
dotnet run --project tests/Ahn8.Compiler.Tests -c Release --no-build
```

All three test projects are executables and return a nonzero exit code on failure. The desktop tests render through Avalonia.Headless and Skia. They simulate mouse input and inspect controls. They do not operate the host's native file dialogs. The portable CLI in the source ZIP requires a .NET 10 runtime. After editing code use the rebuilt projects instead of the portable copy.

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
- The output is a single flat binary. Relocatable object files, a linker and assembler macros are future work.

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
- Ahn8.Compiler performs lexing, parsing, type checking, constant folding, source mapping and code generation for a single freestanding C translation unit. It calls Ahn8.Assembler and emits normal ISA v1.0 code without changes to CPU decoding or execution.
- Ahn8.Desktop hosts the Avalonia UI. Its CPU runs on the dispatcher in short batches. The assembly and binary views share one flat RAM image. When loading very large programs the disassembly shows a moving window. Use Go to jump directly to an address.

## Build a standalone distribution

Publish the desktop and CLI projects independently to separate output directories. Substitute a different .NET runtime identifier if required.

```sh
dotnet publish src/Ahn8.Desktop -c Release -r win-x64 --self-contained true -m:1 -o release/studio
dotnet publish src/Ahn8.Cli -c Release -r win-x64 --self-contained true -m:1 -o release/cli
```

The packaged Windows distribution shares a runtime between the two executables. Source builds do not need that distribution. Third-party notices are in the notices directory.

## Release validation

See TEST-RESULTS.txt for actual test results. The Windows x64 distribution is cross-compiled on Linux. Native Windows launch and file dialogs have not been tested on a Windows machine. The same managed UI code was exercised using headless Avalonia with actual rendered output and simulated user interaction.
