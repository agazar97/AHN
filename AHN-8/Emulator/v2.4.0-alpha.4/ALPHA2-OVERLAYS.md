> Historical alpha.2 notes. For the final 2.3.2 build use BUILD-AND-RELEASE-v2.3.2.md.

# AHN-8 Studio v2.3.2-alpha.2 — source candidate

This is an alpha development build, based on the IRQ 1.3 firmware from 2.3.2-alpha.1. No CPU/ISA changes are required.

## Try it in Studio

1. Build the Windows solution using the release script below (or rebuild in Visual Studio).
2. Open `examples/banked-overlay.a8proj`. Select **A8X application** and **O3**.
3. Build and Run. Expected guest output: **OVERLAY TEST OK**.
4. Save the project to enable build outputs. Inspect the map, the per-bank sizes and MYAPP.A8X. A flat image.bin contains only resident code; never deploy it as a complete overlay application.
5. The SDK Reference button opens a searchable list of AHN-8 SDK calls; each displays its include, declaration, description and actual header contents.

## Overlay programming model

- Keep `main.c`, mutable globals, interrupt handlers, hardware register ownership and ordinary library code resident.
- Name source modules `ovl1_name.c`, `ovl2_name.c`, etc.; `.asm` and `.s` are also accepted. Use contiguous groups starting at 1; each group is limited to 4096 bytes of code and read-only embedded data. All project sources stay in the flat directory.
- Declare external functions in ordinary headers. No special syntax is necessary. A call to an exported overlay function uses a generated resident trampoline, except for calls within the same overlay group. The trampoline preserves the caller's selected bank and original ABI argument layout. Cross-bank calls and recursion can nest up to 16 trampoline frames (overflow halts). Each frame consumes four resident BSS bytes plus one depth byte overall.
- Overlay modules cannot define C globals, const global arrays, static locals, BSS or main. Local variables use the normal fixed C frames. They may import resident global objects or SDK functions.
- Export only callable functions from overlays. Do not retain or pass an E000–EFFF pointer to another bank; copy data into resident RAM first. Do not manually leave a different bank mapped while executing overlay code. IRQ/NMI callbacks must be resident assembly, must not call overlay functions, and must not enter foreground-only filesystem services.
- Debugging in alpha.2 is resident-source only. Single-instruction CPU stepping works at the execution address, but overlay source positions cannot be disambiguated solely by PC. The map contains each overlay bank's export addresses; bank payload files are included in build outputs. Bank-aware source stepping/breakpoints and automatic partitioning are future work.
- The old linker target and A8X1 packaging remain unchanged for non-overlay projects. Overlay builds require the A8X application target. Boot-only exports intentionally reject them.

## Memory map / reservation

| Address / bank range | Use |
|---|---|
| 1000–7FFF | resident native program, max 28672 B |
| 8010–9FFF | fixed globals, max 8176 B |
| A000–BFFF | C frames |
| C000–DFFF | machine stack |
| E000–EFFF | one 4096-byte expansion bank, selected at F000 |
| 0–6 | BIOS resident stage scratch |
| 8–11 | existing 16 KiB filesystem writer staging |
| 16–111 and 120+ (within installed banks) | application data; `ahn8_bank.h` read/write/fill |
| 112–119 | alpha.2 code overlays, up to 32 KiB additional code/data |

Data helpers reject reserved bank ranges, crossing a bank, and passing a window address as a fixed-memory buffer. Original raw bank_select remains available for legacy projects (and remains the caller's responsibility). Existing code that intentionally used 112–119 as data must relocate that data for overlay builds.

## A8X2 file format

16-byte little-endian header: magic A8X2, format 2, required BIOS ABI 1.3, bank count (1–8), resident payload length, entry 0x1000, resident CRC16-CCITT, reserved word zero. Resident payload follows, then N consecutive records of 2-byte CRC16 followed by exactly 4096 bytes of bank payload padded with zeros, in bank order 112..119. Maximum container = 61,472 bytes. The loader validates the resident and every bank before launching. A8X1 still uses its existing header and ABI 1.1.

Use: `ahn8 build --app -O3 examples/banked-overlay.a8proj -o OVLTEST.A8X`. An overlay build requires .A8X output; pack-app cannot reconstruct missing overlay banks from a flat .bin.

The boot ROM is compatible and unchanged from alpha.1. **The shell/launcher must be rebuilt with alpha.2 SDK** to load A8X2. Old on-disk A8X1 launchers do not understand A8X2. The release script regenerates menus, shell, editor and disk images. The source archive deliberately retains original example binaries from alpha.1 until this regeneration is performed; do not deploy those as updated alpha.2 binaries. Use Disk Manager's Upgrade system on a **copy** of existing media after rebuilding.

## Filesystem changes

The Tracker-tested assembly copy loop replaces per-byte C copying in the reader, staged stream writer and both file-store implementations. The common FAT32 cluster index division by 128 is computed directly in two words rather than via seven calls to the single-bit shift routine. Existing bounded short-name, mirrored FAT, new-chain-before-publish, and failure status behavior is retained. The generated writer template is updated too. No measured speed or ROM savings are asserted until a real compiler/emulator build.

## Windows build

Requires Windows, .NET 10 SDK (or .NET 11 SDK with net10 target packs), Python 3 and NuGet access. Run from source root:

```powershell
powershell -ExecutionPolicy Bypass -File .\Build-v2.3.2-alpha.2.ps1
```

The script restores/builds, checks the boot ROM with the official assembler, regenerates guest binaries and test disks, runs overlay/IRQ and previous regression tests, then publishes self-contained win-x64 Studio/CLI and packs an unsigned offline installer. It refuses to overwrite an existing output directory. Default outputs are in `..\v2.3.2-alpha.2-release`:
- AHN-8_Studio_v2.3.2-alpha.2_Setup_x64.exe
- AHN-8_Studio_v2.3.2-alpha.2_Windows_x64.zip
- AHN-8-Studio/Ahn8.Studio.exe

This environment has no .NET SDK, so these Windows artifacts are **not included** and the C# build/target C compilation, full-system regression suite, shell ROM fit and GUI must be verified on Windows before calling this release usable.
