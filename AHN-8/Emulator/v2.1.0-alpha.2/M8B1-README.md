# AHN-8 Studio 2.0.0-alpha.1 — M8B.1 preview

This development preview implements the CPU system bus and memory profile
defined in AHN-8 Computer Architecture Reference Manual v1.0 (chapters 2,
10 and 11). The stable v1.0.0 toolchain remains supported. This preview
is a portable build, not a replacement installer.

## Use in Studio

1. Extract the entire Windows x64 ZIP and run Ahn8.Studio.exe.
2. Select **Computer** in the bottom-right execution-profile selector.
   CPU only is the default for compatibility. Switching profiles cold-boots
   the current image, discarding mutable memory. Source and breakpoints remain.
3. Select **C · Banked memory** from Examples, then Run. The program returns
   256 (RP0=0100); result bytes at 8000 are 80 00 5A A6 FF 5A.
4. In Memory choose CPU addresses, ROM backing, fixed RAM backing or
   Expansion bank. For bank 05 or 06, enter offset 0120 and click Go;
   offset 0123 contains 5A or A6 respectively (hex).
5. Reset is a warm system reset: bank selector 00, ROM mapping restored,
   CPU reset vector reread and RAM preserved. Build, loading a new binary
   or selecting a different profile cold-boots the loaded image.

The bank inspector does not alter MEM_BANK. Fixed RAM backing includes
unmapped bytes that cannot be accessed by the guest. The logical view
shows the current mapped CPU address space; writes to ROM are ignored.
The last accepted transaction tooltip/display is not changed by peeks.
The Bus tab still provides the original ordered fetch/read/write trace.

## Memory map

| CPU range | Function |
|---|---|
| 0000-0FFF | Fixed ROM and vectors |
| 1000-7FFF | Program ROM or independent program RAM |
| 8000-DFFF | Fixed RAM (static, frame and machine stack) |
| E000-EFFF | 4 KiB selected expansion window |
| F000-FFFF | MMIO |

| Register | Contract |
|---|---|
| F000 | MEM_BANK (full 8-bit selector) |
| F001 | MEM_CTRL, bit 0 selects program RAM; reserved bits read zero |
| F002/F003 | Installed bank count, little endian, read only |

Base profile: 32 KiB ROM, 64 KiB fixed RAM backing (52 KiB accessible in
RAM mode), 128 x 4 KiB expansion banks = 512 KiB. Invalid banks read FF
and ignore writes; they never alias valid banks. The core also supports
the optional 256-bank (1 MiB) configuration. Studio and CLI expose the
base profile only for now.

A standalone ROM image contains 2..32768 bytes including reset vector,
zero-padded to 32 KiB. CPU-only images may be up to 64 KiB. Overlarge
ROM images are rejected rather than truncated. The existing compiler
can generate standalone ROM programs. The firmware loader and executable
format for program RAM are later milestones.

## CLI (inside the portable directory)

    Ahn8.Cli.exe run examples/banked-memory.c --system
    Ahn8.Cli.exe debug examples/banked-memory.c --system
    # debugger: run, map, mem 8000, bank 05 120, bank 06 120, reset

Omit --system to use the unchanged flat RAM profile.

## Verification scope and timing

SystemBus implements IInspectableBus for side-effect-free peeks and defines
ISystemDevice for future device modules. Mapping hooks reject overlaps,
reserved addresses and ranges crossing device boundaries. The bus is
synchronous (zero wait states); devices not yet attached read FF and
ignore writes. No actual video, audio, timer, IRQ controller, SD or USB
device is implemented in this preview.

The provisional count is one cycle per accepted byte plus one internal
cycle per CPU boundary (including reset and IRQ entry). An idle HALT
step consumes one cycle, stopped illegal state consumes none. Reset
clears the counter before reading its vector. CPU reference frequency
is 4 MHz. This does not claim cycle-accurate hardware or implement the
rational device scheduler; that arrives with the video subsystem.
Run/continue currently auto-pauses at HALT as a debugger convenience;
manual stepping advances idle HALT cycles. Pause does not advance time.

Full CPU ISA, compiler and desktop tests are included (see
M8B1-TEST-RESULTS.txt). The Windows distribution was cross-published from
Linux; native Windows launch must still be verified. No new installer
is issued until the computer emulator is further integrated.

## Build from source

.NET 10 SDK. From the source directory:
    dotnet restore Ahn8.sln
    dotnet build Ahn8.sln -c Release
    dotnet run --project src/Ahn8.Desktop -c Release --no-build
    dotnet run --project tests/Ahn8.Tests -c Release --no-build
    dotnet run --project tests/Ahn8.Compiler.Tests -c Release --no-build
    dotnet run --project tests/Ahn8.Desktop.Tests -c Release --no-build

The v1.0.0 user guide and compiler references describe unchanged features.
The historical installer instructions in BUILD-AND-RELEASE.md are for
the stable release, not this alpha. Next: M8B.2 VDP and virtual scheduler.
