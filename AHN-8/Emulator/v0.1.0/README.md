# AHN-8 emulator v0.1.0

A C# instruction interpreter and console debugger for the AHN-8 ISA Reference Manual v1.0. The portable build runs on the .NET 10 runtime. Building from source needs the .NET 10 SDK. There are no additional NuGet dependencies.

## Run the first program

Extract the ZIP, open a terminal in the folder containing Ahn8.sln and run

```sh
dotnet portable/Ahn8.Cli.dll demo
```

The example on page 122 adds 3 + 2 + 1 and stores 06 at address 8000. Expect PC=1011, SP=E000, FLAGS=01 and 13 retired instructions. Add `--bus` for the individual byte transfers. F marks an instruction fetch, R a data read and W a data write. The two reset-vector reads come first.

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

## Load a program

```sh
dotnet portable/Ahn8.Cli.dll run examples/service.bin --bus
dotnet portable/Ahn8.Cli.dll debug examples/service.bin
dotnet portable/Ahn8.Cli.dll run mycode.bin --at 1000 --trace --max 50000
```

Flat images load at 0000. The first two bytes contain the reset PC in little-endian order. For a raw instruction stream use `--at` to install a reset vector and place the code at the specified address. This option starts at 0002 or above. Images cannot wrap during loading. Uninitialized RAM contains zero. The annotated .asm listings are included for reading. The executable input format is binary. The assembler is a later milestone.

The second example follows page 123. INT 5 enters at 2000, saves R2, changes R0 and restores R2 and FLAGS. Expect PC=100A, SP=E000, R0=00, R2=55, FLAGS=10 after ten instructions. The examples define only their required vectors. Install suitable IRQ and NMI vectors before experimenting with external requests.

Batch exit codes are 0 on normal halt, 1 for input errors, 2 for an illegal instruction and 3 at the step limit. The limit defaults to 1,000,000 boundary events. Trace rows show the address before the step, then the fetched bytes, operation and state after the step.

## Build and verify

```sh
dotnet build Ahn8.sln -c Release -m:1
dotnet run --project tests/Ahn8.Tests -c Release --no-build
dotnet run --project src/Ahn8.Cli -c Release --no-build -- demo --bus
```

The test project is an executable with a nonzero failure exit. Use the command above to run its checks. The `portable` directory is a snapshot. After source edits run the project directly or refresh that directory with

```sh
dotnet publish src/Ahn8.Cli -c Release --no-self-contained -p:UseAppHost=false -o portable -m:1
```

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
