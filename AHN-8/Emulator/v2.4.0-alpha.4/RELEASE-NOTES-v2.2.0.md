# AHN-8 Studio 2.2.0

## Build targets

The source-panel **Target** selector now controls normal Compile/Build, Ctrl+Enter and F5 for C sources and multi-file C projects. Bare metal retains the existing standalone layout. Boot / BIOS uses the resident BIOS-compatible linker target, automatically selects Computer mode, loads the real bundled boot ROM, and creates a fresh private writable FAT32 scratch disk booting the application. Press Run (F5) to execute; the Video window opens automatically. Reset reboots through the ROM. Existing user-mounted disks must be ejected before building this target; they are not silently replaced. The scratch disk is temporary, not persistent application storage. Save source to obtain the `boot.img` build artifact. Build SD and A8X exports remain available and target their respective formats.

Example:

```c
#include <stdint.h>
#include <ahn8_console.h>
uint8_t result;
int main(void) {
    result=6*7;
    ahn8_console_print("Hello from console!");
    return result;
}
```

Choose Boot / BIOS, Compile, Run. The BIOS font uppercases the output. The global `result` resides at 0x8010 for this source because 0x8000–0x800F are BIOS boot diagnostics. Use the symbol watch `result` rather than assuming a fixed address. Return value is 42 (RP0 = 0x002A). For source breakpoints set them as usual, then Run through firmware startup to the application. Step commands before boot handoff may step through firmware first.

## Disk Image Manager

Open **Disk Images…** in the source panel (available in both CPU-only and Computer modes). Open an existing AHN-8 FAT32 image, create a fresh empty shell disk, or copy the bundled demo shell. The root file list shows names, sizes and file type; the header reports free space and A8B1 boot CRC validity.

- Import a local file, optionally naming it in the filename field. Names use ASCII 8.3 (letters/digits/underscore/hyphen). For an existing file select it and use Replace; explicit confirmation is required.
- Build & add A8X compiles the current C source or project with the launcher target, packages and validates it, then adds it under the chosen `.A8X` name. Confirm replacement when needed.
- Select a file to export, rename using the filename field, or delete (confirmation required). The manager preserves boot sectors and both mirrored FATs when editing.
- Save copy writes a *new* image; no operation overwrites an existing host file. The original image is never modified by the manager. To inspect edits, save the copy and choose Boot saved image. This opens the boot ROM with the saved image mounted read-only unless writable is explicitly checked. Press Run to start the shell; execute an A8X by filename from the shell.

Scope: AHN-8's 66,658-sector MBR/FAT32 layout only, including the expanded shell disk. Root-level short-name files only. Directory entries are visible but not editable, and long-filename and read-only entries are protected from modification. Arbitrary FAT partitions, raw non-FAT boot disks, direct physical SD writing, and directory creation/navigation are not supported by this first manager. The separate SD Storage window retains raw-image mounting and creation. Keep backups. Do not edit a writable mounted image in another tool.

This is a software release; native FPGA hardware debugging remains a future milestone.
