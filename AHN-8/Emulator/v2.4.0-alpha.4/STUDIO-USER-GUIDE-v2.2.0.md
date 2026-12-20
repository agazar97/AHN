# Studio v2.2.0 new features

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


---

# Existing Studio v2.1.0 reference

# 1. Install, upgrade and first launch

AHN-8 Studio is a local development environment for the custom AHN-8 computer. It includes a C compiler, assembler/linker, debugger, full system emulator, native boot ROM/BIOS, SDK, shell, editor and examples. Version 2.1.0 is the stable emulated software-system release. Windows x64 is the binary distribution target.

**Installed version.** Close any running Studio or CLI instance. Double-click the offline setup executable. Confirm the per-user installation to %LOCALAPPDATA%/Programs/AHN-8 Studio. No administrator rights or separate .NET runtime should be required. Choose whether to create a desktop shortcut. The native progress dialog reports verification, extraction, file/byte counts, commit, registration and cleanup. After installation, launch Studio from Start. The setup is unsigned; verify the downloaded hashes and publisher source, and review Windows' normal security prompts before running. No network download occurs during installation.

**Portable version.** Extract the whole ZIP to a writable folder; launch Ahn8.Studio.exe. Keep all dependency DLLs, example media and runtime files together. Open PowerShell in the extracted folder to use Ahn8.Cli.exe. There is no need to run an installer if using portable mode.

**Update and uninstall.** The installer recognizes an existing installed version, stages the new payload and preserves the previous installation until registration. Modified/extra installation files may be preserved in a sibling backup. If setup reports a retained backup, inspect it before removing anything. Use Settings > Apps > Installed apps > AHN-8 Studio or the Start menu uninstall shortcut. Keep project files and writable disks in your own work folder; they are not application data. Uninstall preserves modified and extra files within the installation directory rather than deleting them indiscriminately. Supported setup arguments: --quiet for unattended operation, --desktop to opt into desktop shortcut; the installed uninstaller supports --uninstall and --quiet.

**Verification scope.** The application and installer were cross-published from Linux; the managed setup engine was tested. Windows GUI launch, shortcuts, registry integration and physical controllers still require native Windows acceptance. Actual FPGA timing is not verified.

# 2. Your first C program

Launch Studio. The IDE opens a sample with a source editor, build controls, register/flag display, disassembly, debugger tabs and status bar. Select C · Fibonacci in Examples. Click Compile (Ctrl+Enter), then Run (F5). RP0 ends at 0059 hex (89 decimal). Memory at 8000 shows the sequence in little endian.

![A stable-release C breakpoint with source, registers and disassembly.](docs/figures/c-break.png)

Create a new source using New C. Replace its text with:

    #include <stdint.h>
    uint16_t result;
    int main(void) {
        result = 6 * 7;
        return result;
    }

Compile and Run. The status shows the C return value 42, RP0 = 002A; memory at the global symbol result contains 2A 00. Save as a .c file in your projects directory. Open accepts C, assembly, project and flat binary files. The first 2 bytes of a flat image are the little-endian reset vector; raw code without that vector can be run via CLI --at.

Select New ASM to write native assembly and Assemble to build it. C and ASM both execute the same ISA, without host-side runtime acceleration.

# 3. Multi-file projects and headers

Select Project · C squares. Choose a source from the file selector or click Project to make a new multi-file project. +C, +H and +ASM create embedded source files; Import brings existing files into the project. Rename changes the selected file's name and updates matching quoted header includes. Remove deletes only the source entry from the current project. Save as writes the complete text into a portable .a8proj file; sources are embedded, not external links.

Header names must be unique simple names, and quoted #include searches the project namespace. Target headers such as stdint.h, math.h and ahn8.h use angle brackets. The standalone Studio source editor does not search arbitrary directories for local headers; create a project for custom includes. Header guards and fixed-arity function-like macros are supported. Include declarations in .h files and define public functions in .c files.

![Multi-file debugging example with actual target state.](docs/figures/project-break.png)

Select math.c, toggle a breakpoint on the line return multiply(x, x); switch to main.c and Run. Studio follows the mapped source file into math.c. Continue to RP0=001E (30). Save the project then Compile. The Build tab shows actual generated assembly, object files, the final image and link map. Objects exports the object ZIP; Export ASM and Export BIN save reassemblable source and flat machine code respectively.

# 4. Debugger and execution controls

| Control | Behavior |
|---|---|
| F5 / Run | Start, resume or pause; build edited C/project source first |
| Ctrl+Enter | Compile or assemble, load image without run |
| F9 / click gutter | Toggle source-line breakpoint; grey executable line, red resolved, amber pending |
| F10 / Over | C step over, preserving call-depth semantics |
| F11 / Into | C step into next mapped location |
| F12 / Step ASM | Execute one instruction boundary or interrupt entry |
| Ctrl+R / Reset | CPU reset; keep RAM. New build creates a new image. Computer reset also resets modeled devices and ROM mapping. |
| Speed selector | 1, 5, 10, 25, 50, 100, 250, 500, 1000, 2500, 5000, 10000, 25000, 50000 steps/s or Full speed |
| Ctrl+O / Ctrl+S | Open / Save |

Source stepping stops on user breakpoints, HALT, faults or the per-step budget. A single C line can map to many instructions. Conditional branches and optimized loops may alter line order, and runtime helpers may lack editable source. Step ASM always follows the CPU. Select O0 for the most direct source correspondence.

Use Disassembly to toggle address breakpoints and inspect opcodes. Go navigates to a hexadecimal address or symbol without changing the execution PC. Memory displays mapped or physical bytes; +/- page 128 bytes. Stack shows raw little-endian words from SP. Symbols shows linked addresses. Trace records recent boundary events and Bus records individual byte transfers. The Breakpoints panel lists pending/resolved entries and Clear all removes the set. Source breakpoints rebind on a successful build; opening a different project clears the set. Breakpoints and watches are session-local.

The Flags panel exposes CPU flags. In CPU-only assembly demos, IRQ asserts the interrupt line and NMI pulses one edge. Device-generated interrupts are also observable in the Computer profile through Timers/PIC. C interrupt-handler syntax and caller-frame unwinding are not implemented.

# 5. Variables, watches and numeric types

Choose C · Wide integers, C · Floating point or C · Math library. Compile and Run; these examples return 42 on success. Variables decodes current-frame locals, parameters and globals directly from guest RAM. Expand nested structs, unions and arrays; unions display overlapping interpretations of the same bytes. Array previews are limited to 12 indices; add a watch for other valid indices.

![Wide and floating-point values in the stable debugger.](docs/figures/floating-variables.png)

The target uses unsigned plain char, 16-bit int, 32-bit long, 64-bit long long, 32-bit float and 64-bit double. Pointers remain 16-bit. Floats show round-trip decimal plus raw IEEE bits. A negative signed value is shown according to its declared type. Uninitialized data may be unspecified.

The Watches tab evaluates read-only expressions such as result.distance + 1.0 and reading.bits in Math library. It supports fields, array indexing, pointer operations, arithmetic and comparisons; no calls, assignments or general casts. Up to 64 watches can be stored in a session. A watch observes memory; it never runs guest code or changes target state. Use valid addresses; the machine has no memory protection.

# 6. Optimization and build statistics

| Profile | Recommended use |
|---|---|
| O0 | Baseline source-level diagnosis |
| O1 | Default, conservative compatibility |
| O2 | Balanced code size and instruction throughput |
| O3 | Measured instruction-count-sensitive loops |
| Os | ROM-constrained programs |

Changing the optimizer invalidates the previously loaded C build. Click Compile and Run. Choose C · Optimization benchmark and compare O1 with O2/O3/Os. O1 ROM = 1140 bytes, 206320 guest instructions; O3 ROM = 906 bytes, 36758 instructions; Os ROM = 849 bytes, 46964 instructions. These measured counts are from the actual emulator, not FPGA performance measurements.

![O3 benchmark and Stats in AHN-8 Studio 2.1.0.](docs/figures/optimizer-O3.png)

Choose C · Advanced math (O2+) to see a program that exceeds the ROM limit at O0/O1 but fits at all advanced levels. The example automatically selects O2 if a baseline profile is selected. O3 does not guarantee faster performance for every program, and Os may not always minimize size.

Stats measures program ROM span (maximum 28 KiB), static RAM, code/literal bytes, instruction count, machine stack and C-frame high-water marks. Stack and frame maxima are observed for the executed path only, not a proof of worst-case usage. Set the optimization, rebuild and compare identical inputs. Prefer fixed point for high-throughput game/audio loops.

# 7. Build outputs and CLI

For a saved project controller.a8proj, Studio writes successive build generations in controller.build/ next to it. latest.txt identifies the last successful generation. Each contains the source snapshot, image.bin, linked.asm, link.map, listing.txt, symbols.txt, statistics.json/txt, debug.json and modules with .a8o object files and assembly where available. Saved standalone source emits similar artifacts, with linker products when the relocatable path is used. Older generations are preserved. Failed builds do not change latest.txt. The Stats Outputs button opens the folder.

ELF is not generated; the custom ISA uses A8O-1 relocatable objects and AHN8-DEBUG-1 metadata. A flat binary alone cannot recover C variables or source line mappings. Open the original project for source-level debug.

    Ahn8.Cli.exe --help
    Ahn8.Cli.exe compile examples/optimization-benchmark.c -O3 -o bench.bin --artifacts
    Ahn8.Cli.exe run examples/optimization-benchmark.c -O3 --system --max 5000000
    Ahn8.Cli.exe compile examples/wide-numbers.c -O2 -c -o wide.a8o
    Ahn8.Cli.exe link wide.a8o -O2 -o wide.bin
    Ahn8.Cli.exe debug examples/maze.c
    Ahn8.Cli.exe build examples/squares.a8proj -o squares.bin --artifacts

The CLI shares Studio's compiler, assembler and CPU. Type help in the interactive debugger. A normal HALT returns exit code 0; compile/input error 1, illegal instruction 2, step budget 3, recognized C trap 4. Program return is separately reported in RP0. A raw binary does not retain compiler trap metadata.

# 8. Computer profile and peripheral inspectors

The CPU-only profile is a flat writable 64 KiB address space. Computer profile models resident/program ROM, fixed RAM, banked expansion, MMIO, timers/PIC, video, audio, input, SD and GPIO. The Computer can select 128 or 256 banks of 4 KiB (512 KiB or 1 MiB); changing bank configuration cold-boots and ejects the disk. F000-FFFF is device MMIO and reserved space. Bank window is E000-EFFF.

| Inspector | Use |
|---|---|
| Video | Native 320x240 VDP image, 2x display to 640x480, VRAM, patterns and sprites; guest key capture |
| Audio | Eight FM voices plus noise, monitor and Record WAV; recording uses exact guest samples, independent of host monitor mute |
| Timers/PIC | Timer state, interrupt mask/pending and provisional cycle counters |
| Input | PS/2 scan bytes, 2 virtual gamepads and Windows XInput; manual input injection |
| Storage | Mount/eject raw disk images, SD status, sector buffer, create blank or copy shell disk |
| GPIO | Eight digital pins, direction, output, input and edge interrupts |
| System | Machine profile, bank count, mapping, execution and bus state |

The emulator's step rate and provisional cycles are not measured hardware clocks. At very slow rates real-time monitor audio may be uneven; guest WAV recording is the deterministic audio output. Pause before modifying media or memory configuration. Device inspectors are host controls observing native guest activity, not substitutes for guest firmware.

![Native guest graphics and VDP memory inspector.](docs/figures/starport-display.png)

Enable Capture guest keys on Video and focus it to type into the guest. The debugger editor does not send its keystrokes to the guest. Pad mapping: arrows = directions, Z=A, X or Space=B, A=X, S=Y, Q=L, W=R, Enter=Start, Tab=Select. XInput gamepad slots 1/2 are Windows-only. Native shell uses PS/2 keyboard events rather than gamepad buttons.

# 9. Native boot, BIOS and application development

Select ASM · Boot computer to boot the raw A8B1 demonstration. Select BIOS · C SDK dashboard for graphics, audio, GPIO and input driven by native BIOS calls. Studio mounts the bundled image read-only if no other disk is mounted. It never silently replaces existing media. If you see the wrong program, Pause, mount the intended image in Storage, Reset and Run.

Choose System · App launcher to run applications from a read-only FAT32 image. In System · Native shell, focus Video and enter HELP, DIR, RUN COLORS.A8X or RUN ASTER.A8X. Tab (Select) exits the bundled Aster Trail app to reboot the menu/shell. INFO reports BIOS and storage. The native OS is a single foreground shell, not multitasking.

For your own C source using ahn8.h, use Build SD to link a BIOS-target program and package a new disk image. The ordinary Compile button makes a standalone program and rejects BIOS imports. A8X exports a fixed-address application that reboots on main return. Both use the selected optimization. Use the CLI to assemble a new FAT32 disk including your applications. New-image tools refuse overwrite.

    Ahn8.Cli.exe build --boot examples/bios-dashboard.c -O2 -o stage.bin
    Ahn8.Cli.exe pack-boot stage.bin -o my-boot.img
    Ahn8.Cli.exe build --app examples/color-lab.c -O2 -o color.bin
    Ahn8.Cli.exe pack-app color.bin -o COLOR.A8X
    Ahn8.Cli.exe make-disk examples/system-shell.bin COLOR.A8X -o my-apps.img

Mount my-boot.img or my-apps.img under ASM · Boot computer. Reset and Run. Native boot/application code is visible in disassembly, but automatic C source metadata attachment across disk handoff is not implemented. See the BIOS & SDK and Bootloader & System Software manuals for the complete current protocols.

# 10. Persistent shell files and text editor

Select System · Native shell. The supplied disk is read-only. Pause, open Storage, check Mount writable, click Copy shell disk, and choose a new filename (not an existing file). Reset and Run the new writable copy. To reuse it later, mount that file and explicitly enable writes before boot.

Focus the guest Video surface and enter the following:

    EDIT NOTE.TXT

Type Hello AHN-8, press Enter, type a second line. Arrow keys move the cursor; Home and End move within a visual row. Backspace and Delete remove characters. F2 saves; look for SAVED. Escape exits (press twice to discard unsaved modifications). A direct RUN EDITOR.A8X prompts for a filename. The editor supports 4096 bytes of ASCII/LF; CRLF normalizes to LF. Non-text files and oversized files are refused. Case is stored even when screen glyphs are uppercase.

    DIR
    TYPE NOTE.TXT
    COPY NOTE.TXT BACKUP.TXT
    REN BACKUP.TXT KEEP.TXT
    EDIT NOTE.TXT

DIR displays pages of 20 entries; Space advances and Escape stops. Up recalls previous command, Down or Escape clears the line. TYPE previews 512 bytes. WRITE FILE TEXT creates a new file without overwrite. DEL deletes eligible root files. RUN executes an A8X file, INFO shows BIOS/bank/media details, REBOOT reloads shell.

Writable mode is strictly root-only, uses short 8.3 names and accepts up to 4096 bytes for create, replace, copy or delete. A rename may rename a larger eligible file. Do not mount valuable external media. The writer is not journaled; copy-on-write minimizes pre-publication loss but does not guarantee crash atomicity. Back up the disk; on an I/O failure stop writing and inspect/repair the copy on the host.

# 11. Troubleshooting and roadmap

| Issue | What to check |
|---|---|
| ROM overflow | Inspect Stats; O2/Os can omit unused runtime code. Simplify or split very large programs into A8X applications. |
| Undefined symbol or ABI mismatch | Include the correct header and matching declaration, build all modules; use --boot or --app for BIOS imports. |
| Breakpoint pending | Compile, check executable line; use O0 if optimized away. Raw binaries lack C metadata. |
| Guest has no input | Enable key capture and focus Video. Choose keyboard/pad mode in Input. |
| Boot recovery screen | Check mounted disk, A8B1 size/CRC and read-only state, reset or press Enter/Start to retry. |
| Save fails | Check writable working copy, 8.3 root filename and file size; read-only template cannot be mutated. |
| Realtime audio glitches | Full speed and a responsive host are best; record WAV to assess deterministic guest synthesis. |
| Setup cannot upgrade | Close Studio and CLI; read the displayed setup log path, preserve work/backup files and retry. |

Start with the included examples; read the stable compiler manual for types, ABI, linker, runtime and optimization. Read the BIOS/SDK manual for call contracts and the Bootloader/System Software manual for disk, ROM and application internals. The original ISA and Computer Architecture v1.0 PDFs remain the hardware-facing contracts. All earlier milestone references are included as historical context. The next major phase is FPGA hardware implementation and verification against this emulated reference, not a change to the ISA.
