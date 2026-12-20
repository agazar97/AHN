# 1. Resident boot ROM and A8B1 protocol

> Studio v2.3.2 candidate: IRQ and resident ABI details are superseded by IRQ-SDK-v1.3.md. The original memory map and stable BIOS entry addresses are retained.

## 1. Scope and compatibility
The fixed resident firmware boots a second-stage image from the existing AHN-8 SD controller. All initialization, error handling, storage reads, RAM copies, CRC validation, VDP rendering and control transfers are native AHN-8 instructions. Studio only loads the resident ROM, mounts a file-backed sector image, and provides input/display, as for any previous Computer-profile program.

No changes to ISA v1.0, hardware addresses, C ABI, VDP, or existing standalone ROM loading. This is a raw-sector bootstrap, not FAT32, an OS, application format or BIOS API. Resident ROM v1.2 additionally provides BIOS ABI 1.1 and staged A8X loading. The raw A8B1 format also underlies the native shell and application disk. The simple raw demo remains supported. CRC detects accidental corruption, not authenticity.

### 2. Memory and vectors
| Address | Purpose |
|---|---|
| 0000–0001 | Reset vector, little-endian 0208 |
| 0002–0003 | NMI vector to resident RETI stub |
| 0004–0005 | IRQ vector to resident RETI stub |
| 0006–0205 | All 256 INT vectors to resident RETI stub |
| 0206–0207 | Reserved padding |
| 0208–0FFF | Resident loader, text renderer, data, font and padding |
| 1000–7FFF | Program ROM after hardware reset; writable program RAM after writing 1 to F001 |
| 8000–800F | Volatile boot diagnostics, described below |
| 8010–DFFF | Fixed RAM; left available to later firmware, subject to stack/ABI |
| E000–EFFF | 4 KiB expansion window; bank 0 selected during boot |
| F000–FFFF | Unchanged MMIO and reserved addresses |

The distributed resident ROM is exactly 4096 bytes. No stage2 program bytes are present in the resident ROM or host ROM extension. It runs from fixed ROM while it maps and writes program RAM. The full 28 KiB window is loadable: the final payload byte may be 7FFF, but never 8000. Reset maps program ROM; warm reset preserves RAM contents but the boot code clears the diagnostics before reuse. Existing CPU/Computer-profile debugger loading behavior remains available.

### 3. Versioned disk format A8B1
The demo image is a 64-sector, 32 KiB raw image, mounted read-only. Each sector is 512 bytes. LBA0 is zero-filled, reserved for later partition/boot metadata. LBA1 is the A8B1 header; LBA2 onward contains the payload. There is no filesystem or partition table in this demo. The generated FAT32 disk places its volume in a non-overlapping region after the bootstrap sectors. Larger backing devices are allowed.

| Header offset | Size | Meaning / v1 validation |
|---|---:|---|
| 00–03 | 4 | ASCII A8B1 (41 38 42 31 hex) |
| 04 | 1 | Protocol version = 01 |
| 05 | 1 | Payload sector count N, 1–56 inclusive |
| 06–07 | 2 | Load address = 1000 hex, little-endian |
| 08–09 | 2 | Entry address = 1000 hex, little-endian |
| 0A–0B | 2 | Padded payload byte count = N × 512 (0200–7000 hex) |
| 0C–0D | 2 | CRC-16/CCITT-FALSE of the entire padded payload, little-endian |
| 0E–0F | 2 | Reserved flags = 0 |
| 10–1FF | 496 | Ignored by v1; generator zero-fills |

CRC parameters: poly 1021 hex, init FFFF hex, non-reflected, xorout 0000. Bytes processed in increasing sector and byte order; for each byte XOR into high CRC byte, shift left 8 times, XOR polynomial on prior bit 15 set. The generator pads the original image with zeros to a sector boundary and includes all padding in the CRC. The guest calculates CRC from each just-written RAM byte read back through the normal memory bus. Header bounds are validated before mapping writable program RAM. The loader never reads beyond the declared sector count, and never executes unverified bytes.

### 4. Boot algorithm and interface
1. Reset entry 0208: DI, SETSP E000, bank 0, ROM mapping F001=0, PIC mask zero, VDP/storage IRQ disabled, APU disabled. Clear diagnostic scratch. Hardware reset itself resets all peripherals; software retry runs the documented initialization, not a full hardware reset.
2. Initialize tile video: scroll 0, three palettes, ASCII 32–90 font (tile ID equals ASCII code), 30 visible tile rows cleared, VDP enabled without sprites. Render boot banner.
3. Probe two fixed RAM scratch bytes with alternating pattern. Send SD INIT command (01 at F500), poll BUSY (F501 bit 0), require READY and DONE, reject ERROR; report controller error F503. Poll limit 65535 iterations per command prevents endless busy wait, in addition to controller timeout.
4. Read LBA1: stage LBA in F504–F507, READ command (02), wait for completion. Validate every v1 header field shown above. No program RAM mapping on invalid header.
5. Map RAM via F001=1 and probe the first two payload bytes. Read sectors LBA2 through LBA(1+N), copy exactly 512 bytes per sector from F600–F7FF to program RAM and update CRC from RAM readback. The pointer never crosses 7FFF on writes.
6. Compare CRC. On success phase=04, DI, SP=E000, PC=1000 via JMP. Bank 0, F001=1, PIC mask=0. Other registers and ALU flags are unspecified. Storage is initialized, still mounted with host permissions; VDP is in boot tile mode with font and palettes loaded. The ROM exposes BIOS ABI 1.1; no application ISR dispatcher is installed.
7. Stage2 example marks phase=05 on entry, clears and draws its own guest screen, reports actual expansion capacity via F003, sets phase=06, and polls pad 1 Start. Enter is mapped to Start by Studio when Video captures keyboard input. A complete press after release jumps to 0208 to boot again. Hardware Reset also restarts the fixed ROM.

### 5. Scratch diagnostics (volatile, not a general application ABI)
| Address | Size | Value |
|---|---:|---|
| 8000 | 1 | Phase: 00 startup, 01 video ready, 02 SD ready, 03 loading, 04 CRC verified, 05 stage2 entered, 06 stage2 screen online, E0 recovery |
| 8001 | 1 | Error class (00 if none) |
| 8002 | 1 | Error detail |
| 8003 | 1 | Header payload sector count |
| 8004–8005 | 2 | Expected CRC (LE) |
| 8006–8007 | 2 | Running/final CRC (LE) |
| 8008–8009 | 2 | Next destination (LE; 8000 valid as one-past final maximum) |
| 800A | 1 | Next LBA (58 maximum one-past) |
| 800B | 1 | Sectors remaining |
| 800C–800F | 4 | Scratch / reserved |

### 6. Recovery
Any error prevents transfer to 1000 and restores program ROM mapping (F001=0). The screen displays error class and detail in HEX, plus a short description. The CPU polls pad Start; wait for release and a new press, then restart ROM initialization. Mount a valid read-only image, or use hardware Reset. The system never writes the SD image. A very long software timeout can leave the controller busy; wait for it to complete, eject the image or use Reset before retrying. Partial RAM data from a failed boot is not executed and can remain visible only in physical RAM inspection.

| Error class | Meaning | Detail |
|---|---|---|
| 01 | SD initialization failed | Controller error or software status |
| 02 | Boot header read failed | Controller error or software status |
| 03 | Invalid boot header | 00 |
| 04 | Payload sector read failed | Controller error or software status |
| 05 | CRC mismatch | 00 |
| 06 | RAM probe failed | 01 fixed RAM, 02 program RAM |

Existing SD errors: 01 no media, 02 not initialized, 03 unsupported, 04 range, 05 write protected, 06 timeout, 07 I/O. Boot-specific 80 is exhausted software poll limit, 81 unexpected completion. RAM probes are basic functional checks only, not a comprehensive RAM or FPGA electrical test; severe RAM failure may prevent recovery diagnostics.

### 7. Studio workflow and reproducibility
Select **ASM · Boot computer** in Examples. Studio selects Computer mode, loads the ROM, and mounts the bundled examples/ahn8-boot-demo.img read-only if no image is currently mounted. An existing image is retained, never silently replaced. Video (keyboard capture), Storage and System monitor open automatically. Click Run; stage2 shows SYSTEM ONLINE. Press Enter in Video or Start on pad 1 to reboot. To see recovery, pause, eject SD in Storage, Reset, Run. Mount the demo image read-only and press Enter/Start. The raw demo does not mount a filesystem; the separate shell disk supports FAT32 and native A8X loading.

The source editor shows the resident ROM; the disassembly follows the real CPU into RAM. Stage2 labels are available from the separately assembled source, not automatically merged into debugger source mappings on this boot path.

Source generation (Python 3; no dependencies) and official toolchain:
```powershell
python tools/make_boot_rom.py
python tools/make_stage2.py
.\Ahn8.Cli.exe assemble examples\boot-rom.asm -o examples\boot-rom.bin
.\Ahn8.Cli.exe assemble examples\boot-stage2.asm -o examples\boot-stage2.bin
python tools/make_boot_disk.py examples/boot-stage2.bin my-boot.img
.\Ahn8.Cli.exe debug examples\boot-rom.bin --system --disk my-boot.img
```
In the CLI debugger: run 200000, mem 8000 16, map, quit. The demonstration polls for input, so a finite step limit is expected, not a crash. The stage2 assembler produces a zero-filled 0000–0FFF prefix because its origin is 1000; the packer strips that prefix, refuses other layouts or oversized images, and opens a new output file exclusively (never overwrites). Use a new filename. The prebuilt stage2 has two sectors including padding.

### 8. Acceptance
The managed test runs the real official assembled machine code and verifies both RAM profiles, complete RAM bytes and CRC, ROM preservation, VDP stage2 text, read-only media, software and hardware reboot, no-media recovery and retry, nine invalid header cases, CRC mismatch, short images, injected SD timeout and I/O faults, bounded busy timeout, and maximum 56-sector image. Studio tests exercise the built-in example, automatic media mount and inspector opening, RAM handoff and Pause. No host firmware injection, storage filesystem, hardware timing or native Windows execution is assumed. The v2.1.0 stable package contains this ROM, raw demonstration, BIOS dashboard, application launcher and shell disk.

# 2. FAT32 disk and A8X executable format

## 1. Architecture and compatibility
The resident boot ROM v1.2 implements BIOS ABI 1.1. It retains all 15 ABI 1.0 jump-table slots and the M8C.1 A8B1 boot format. The new slot at 0x0FB5 supports staged executable loading. The current BIOS/SDK and boot specifications define the resident entry points.
The system boots the native C application menu from the raw SD boot area. The menu mounts a FAT32 volume and enumerates its short filenames. The CPU reads data through the BIOS storage calls; Studio does not implement a host-side application loader. Applications run alone on the processor and return by rebooting the disk menu. This is a foreground launcher, not a multitasking OS.
| Component | Contract |
|---|---|
| Boot ROM | 0x0000-0x0FFF resident ROM; 1.2 firmware, ABI 1.1 |
| Program image | 0x1000-0x7FFF, 28 KiB maximum |
| Fixed RAM | Boot metadata 0x8000-0x800F; C BSS 0x8010-0x9FFF; C frames 0xA000-0xBFFF |
| Stack | 0xC000-0xDFFF; descends from 0xE000 |
| Bank window | 0xE000-0xEFFF; banks 0-6 reserved while staging an app |
| SD interface | 512-byte logical sectors, BIOS 32-bit LBA split into two words |
| Launch model | One executable, fixed entry 0x1000, no relocation or process isolation |
The ABI descriptor at 0x0F80 is 41 38 42 49 01 01 10 03 (A8BI, major 1, minor 1, 16 entries, 3-byte stride). The original table 0x0F88-0x0FB4 is unchanged; 0x0FB5-0x0FB7 is the new absolute jump. Remaining addresses 0x0FB8-0x0FFF are reserved.
The generated disk works under both 512 KiB and 1 MiB expansion profiles. The executable loader uses seven scratch banks regardless of profile. Staging overwrites their previous contents; no preservation is promised. A program should treat all volatile state as uninitialized at entry unless established by its C startup.
### 2. On-disk layout
The raw boot protocol uses sectors 1-57 (header plus at most 56 payload sectors). The first MBR partition must begin at LBA 64 or later so it cannot overlap this region. MBR signature 0xAA55 is mandatory; the first partition type must be 0x0B or 0x0C. The partition start and size are little-endian 32-bit values at offsets 454 and 458. The entire partition must fit within the device capacity.
| LBA (inclusive) | Generated application disk |
|---|---|
| 0 | MBR partition entry and 55 AA signature |
| 1-57 | A8B1 header and boot-stage area (unused sectors zeroed) |
| 58-63 | Reserved gap |
| 64-95 | FAT32 BPB, reserved sectors, FSInfo and backups |
| 96-608 | FAT 1 (513 sectors) |
| 609-1121 | Mirrored FAT 2 (513 sectors) |
| 1122-66657 | Data area: 65,536 clusters, 1 sector per cluster |
The partition contains 66,594 sectors. The complete image is 34,128,896 bytes. Its volume label is AHN8 APPS. The host generator writes both FATs and FSInfo, and deliberately stores file clusters in descending order to exercise the guest FAT traversal.
The reader validates the 512-byte BPB, FAT32 version 0, zero legacy root/total/FAT16 fields, power-of-two 1-128 sectors per cluster, reserved count, 1 or 2 FAT copies, mirrored mode, volume bounds, root cluster, FAT capacity, and at least 65,525 data clusters. The FAT32 format is described in Microsoft's FAT32 File System Specification (2000); the launcher supports the constrained subset documented here.
### 3. Filesystem semantics
All multibyte disk fields are little-endian. The runtime implements 32-bit cluster/LBA/length arithmetic with two 16-bit words. A FAT slot has 4 bytes; the high nibble is masked. Cluster C maps to data_start + (C - 2) * sectors_per_cluster. The FAT entry lies in FAT sector floor(C / 128), byte offset (C mod 128) * 4. All computed accesses are checked against the declared FAT or volume boundaries.
The root is a normal cluster chain. Entries are 32 bytes. Deleted entries, long-filename entries, volume labels and dot entries are skipped; a first-byte zero ends enumeration. A file's first cluster uses the high and low words at offsets 20 and 26; size uses bytes 28-31. The reader honors the short name (13-byte NUL-terminated buffer with possible dot), not long names. Files may be fragmented.
| Chain behavior | Handling |
|---|---|
| 0x0FFFFFF8-0x0FFFFFFF | End of chain |
| Free, reserved, bad, out of range, self link | Chain error |
| EOC before requested file bytes | Chain error |
| More than 4096 clusters traversed | Limit error; bounded loop recovery |
| File size reached | EOF, not padded sector bytes |
One cached sector and one foreground cursor are maintained. Opening a file or entering a directory replaces the preceding cursor. No concurrent traversal, seeking, LFN, GPT, superfloppy or exFAT. The separate bounded writer supports root mutations only under the geometry in the system chapter. Multi-node cycles are bounded by the traversal limit; this is not a full-volume consistency checker. A normal mount reads FAT 1, not a reconciliation of both copies.
### 4. C filesystem SDK
Include ahn8_fs.h, which includes ahn8.h. Link using the BIOS boot or application C target. All successful functions return 0 unless specified; errors do not raise an exception in guest code. Use the existing BIOS status convention for SD failures. Directory records can be copied to caller-owned storage before replacing the cursor.
| Function | Contract |
|---|---|
| ahn8_fs_mount() | Initialize SD, validate MBR and BPB, invalidate previous cursor |
| ahn8_fs_root() | Open root directory cursor |
| ahn8_fs_enter(entry) | Open directory cluster from an entry |
| ahn8_fs_next(entry) | Return next usable entry; END on exhaustion |
| ahn8_fs_open(entry) | Open a file from its retained entry, replace cursor |
| ahn8_fs_read(buffer,count,actual) | Read up to count bytes, actual receives transferred bytes even on error; END at EOF |
| ahn8_fs_close() | Close cursor; mount remains valid |
| ahn8_exec(entry) | Validate and stage A8X; success does not return |
Ahn8FsEntry contains char name[13], uint8_t attributes, then uint16_t cluster_low, cluster_high, size_low, size_high. AHN8_FS_DIRECTORY is 0x10. The caller must pass valid memory pointers and sufficient space.
| Status | Meaning |
|---|---|
| 0x0100 END | Directory exhausted or file already at EOF |
| 0x0101 FORMAT | Unsupported or inconsistent on-disk geometry |
| 0x0102 CHAIN | Invalid chain or premature end of file |
| 0x0103 STATE | Invalid mount/cursor/entry state |
| 0x0104 LIMIT | Cluster traversal budget exceeded |
| 0x0105 EXEC | Unsupported A8X header, ABI or size |
| 0x0106 CRC | Staged payload checksum mismatch |
### 5. A8X1 executable format
A8X is a fixed-address executable container, not ELF and not a relocatable object. All 16 header bytes are present; the payload starts immediately after the header. The total file size must equal 16 + payload_length, with no trailing bytes.
| Offset | Field | Required value |
|---|---|---|
| 0-3 | Magic | ASCII A8X1 (41 38 58 31 hex) |
| 4 | Format version | 1 |
| 5 | Required BIOS major | 1 |
| 6 | Required BIOS minor | 0 or 1 |
| 7 | Flags | 0 |
| 8-9 | Payload length | uint16 LE, 1-0x7000 |
| 10-11 | Entry address | 0x1000 LE |
| 12-13 | CRC | CRC-16/CCITT-FALSE, little-endian |
| 14-15 | Reserved | 0 |
| 16 onward | Payload | Linked bytes for RAM starting 0x1000 |
CRC-16/CCITT-FALSE: polynomial 0x1021, initial 0xFFFF, MSB first, no reflection, no final XOR. The checksum covers the payload only. Test vector ASCII 123456789 gives 0x29B1. It detects corruption, not malicious tampering. The host packer sets required ABI to 1.1.
Host link target --app selects fixed boot C startup, initializes globals/BSS, and reboots through 0x0208 after main returns. --boot remains unchanged and halts upon main return. Do not pack a standalone CPU-only image as an A8X: it requires the application memory map and entry contract.
### 6. Resident launch sequence and failure rules
1. The menu reads and checks the header and directory length before writing program RAM. Payload bytes are read in blocks of at most 512 bytes, staged at bank = payload_offset / 4096, window address = 0xE000 + (payload_offset mod 4096). CRC is calculated from staged RAM readback. The previous bank is restored on completion or pre-copy error.
2. BIOS slot 0x0FB5: uint16_t ahn8_launch_staged(uint16_t length,uint16_t crc). Uses the existing C calling convention. Invalid length returns the BIOS invalid-argument status; otherwise never returns. It disables IRQs, stops audio, selects bank 0, maps program RAM, sets phase 7, and copies each byte from banks 0-6 to RAM starting 0x1000. The destination bytes are read back and checked independently.
3. On success, the resident routine sets phase 8, clears boot error/detail, selects bank 0, resets SP to 0xE000, disables interrupts and jumps to 0x1000. It does not execute out of program RAM during replacement. On CRC mismatch it enters resident recovery (error class 5), restores ROM mapping, and does not jump to the app.
| Phase at 0x8000 | Meaning |
|---|---|
| 0x07 | Resident application copy/verification |
| 0x08 | Verified application handoff |
| 0x09 | Application menu ready (set by menu) |
| 0xE0 | Boot or copy failure; resident recovery |
Pre-copy errors leave the menu executable intact and allow another selection or rescan. A resident copy failure invalidates its program RAM and requires reboot/recovery. Caller-owned staged bytes, stack contents and registers are not preserved across successful handoff. The loader is not a security sandbox.
### 7. Build, run and verify
Studio: choose System - App launcher in the Examples selector. If no SD is mounted, the bundled image is mounted read-only. Otherwise manually mount examples/ahn8-apps-demo.img read-only; the existing image is retained. Reset and Run. Focus Video, then use Up/Down, Z or Enter to select/open, X to root, Tab to rescan. A folder opens its contents; X always returns to root. The menu shows at most 12 eligible items per directory.
Use the C editor's A8X button to export a new executable. Build a new application disk with the CLI from the Studio directory:
```
Ahn8.Cli.exe build --app examples/color-lab.c -o color.bin
Ahn8.Cli.exe pack-app color.bin -o COLOR.A8X
Ahn8.Cli.exe make-disk examples/application-menu.bin COLOR.A8X -o my-apps.img
```
The disk-builder accepts up to 128 distinct root A8X files with ASCII 8.3 names (letters, digits, underscore or hyphen in basename). The menu displays only 12; organize larger libraries into subdirectories using an external FAT32 tool on a copy of the partitioned image. The builder creates new images only, with no silently overwritten output or mounted media change.
Bundled examples: ASTER.A8X (original Aster Trail platform game; Enter starts, arrows move, Z jumps, Tab returns); COLORS.A8X (palette and tone laboratory; Z changes palette/tone, Enter/Tab returns); SYSTEM.A8X (BIOS dashboard; arrows move, Z tone/GPIO, Enter reboots). All programs execute as guest CPU instructions.
Native Windows and FPGA acceptance remain outstanding. SD-stage C source stepping across executable handoff is not supported. Host utility recognition, emulated boot, FAT chain and executable verification are covered by the accompanying validation report.

# 3. Native shell, editor and writable disk profile

## 1. Architecture and compatibility
The stable emulated system software includes: resident boot and BIOS services, native executable loading, shell, a constrained writable filesystem, text editor, C SDK and disk-image tooling. The shell/editor are AHN-8 programs compiled from C; the Studio host emulates hardware and mounts the disk image. No host filesystem API is used by the guest.
The ISA, MMIO map, boot ROM v1.2, BIOS ABI 1.1 and A8X1 executable format remain unchanged. The preceding chapters govern boot and read-side FAT32/loader protocols; the BIOS/SDK reference governs call addresses. This chapter specifies final writer limits and shell behavior.
| Component | Contract |
|---|---|
| ROM | 0x0000-0x0FFF; resident BIOS ABI 1.1 |
| Native program | 0x1000-0x7FFF, maximum 28,672 bytes; shell 27,972; editor 28,295 |
| Program / BIOS metadata | 0x8010-0x9FFF BSS, 0x8000-0x800F boot metadata; shell 7,931 BSS bytes, editor 7,262 |
| C frame and stack | 0xA000-0xBFFF and 0xC000-0xDFFF |
| Banked window | 0xE000-0xEFFF; A8X loader uses banks 0-6; shell/editor argument scratch bank 7 |
| Disk | 66,658 sectors, 34,128,896 bytes, A8B1 boot area, FAT32 partition |
| Startup markers | Shell ready: 0x0C; editor ready: 0x0D, at 0x8000 |
| Bundled A8X programs | ASTER.A8X, COLORS.A8X, SYSTEM.A8X, EDITOR.A8X |
Single foreground program. No multitasking, application isolation or protection. Returning from a --app target invokes warm reboot of the current disk; returning from a --boot target halts. The shell disk boots into the shell; the previous launcher disk remains separate and unchanged.
### 2. Native command shell
Commands and FAT short-name lookup are case-insensitive; spaces separate tokens. No quoting, pipes, redirection or command substitution. Input is bounded to 79 characters. The previous command is recalled by Up; Down or Escape clears the line. Backspace deletes the final character.
| Command | Behavior |
|---|---|
| HELP / CLS | Command list / clear screen |
| DIR | Current directory, SFN and 32-bit hex size; pages of 20 entries, Space continues, Escape stops |
| CD NAME / CD / / CD .. | Enter subdirectory / return to root; .. also returns to root |
| PWD | Root slash and current directory short name, not full nested path |
| TYPE FILE | Display first 512 bytes; substitute unsupported control/glyph bytes |
| RUN FILE.A8X | Load validated A8X program from current directory, transfer to guest |
| WRITE FILE TEXT | Create root file from rest of line, case preserved, no implicit newline; no overwrite |
| COPY OLD NEW | Copy root file 0-4096 bytes, no overwrite |
| REN OLD NEW | Rename eligible root file, destination must not exist |
| DEL FILE | Delete eligible root file 0-4096 bytes |
| EDIT FILE | Open existing or new root text file through EDITOR.A8X |
| MOUNT / INFO / REBOOT | Remount/root / BIOS, banks and capacity / warm reboot |
Common errors display human-readable text; others show hexadecimal status. File mutations and EDIT must start at the root; CD remains available for reading and executing applications in supported directories. Paged listing stops on Escape.
### 3. Native text editor & keyboard
EDITOR.A8X is a separate executable (16-byte A8X header followed by 28,295-byte image). EDIT FILE in the root writes an argument mailbox, finds EDITOR.A8X and launches it through the ordinary loader. A direct RUN EDITOR.A8X prompts for a root short filename.
Mailbox protocol: in bank 7, CPU addresses 0xE000-0xE003 hold ASCII A8ED; 0xE004 contains byte count 0-12; 0xE005 onward contains filename bytes (no terminator required). The editor consumes and invalidates the first magic byte, then selects bank 0. Shell startup clears the mailbox. The mailbox is transient, not part of BIOS ABI and must not be used by other software concurrently.
Text storage is a bounded 4096-byte buffer of printable ASCII (32-126) and LF (10). CRLF is normalized to LF on load; bare CR, tabs, other controls and non-ASCII bytes are rejected. File data retains case even when the guest font uses uppercase glyphs. Editor is not a binary or Unicode editor.
| Editor operation | Control |
|---|---|
| Insert | Printable characters; Enter inserts LF |
| Navigate | Left/Right move bytewise; Up/Down seek visual row/column; Home/End seek first/last visual column |
| Delete | Backspace removes preceding byte; Delete removes current byte |
| Save | F2 creates or replaces root file, status SAVED on success; length and position in hex |
| Exit | Escape, or Escape twice to discard unsaved modifications |
The 40-column, 30-row guest display reserves rows 0-1 for header/spacing, rows 2-26 for 25 text rows, row 27 for feedback and rows 28-29 for state/control hints. Long lines wrap visually, with no added newline. At the end of a wrapped row End aims at column 39. Cursor and text update through native BIOS text calls. On a read-only disk, edits are possible in memory but saving is refused.
ahn8_console_key() returns printable values, Enter=10, Backspace=8, Escape=27, or 0 when no key. Extended codes: Left=0x101, Right=0x102, Up=0x103, Down=0x104, Home=0x105, End=0x106, Delete=0x107, F2=0x108. PS/2 set-2 make events only; release events don't insert characters. US physical layout, shifts and caps lock; unsupported keys ignored.
### 4. Writable FAT32 profile
The native reader retains M8C.3 support; writes deliberately accept only the generated AHN-8 geometry. Each mutation remounts and closes the reader cursor. Operate on a known-good exclusive working copy, not important external media. The caller must pass valid memory pointers.
| Field | Required geometry |
|---|---|
| MBR partition | First partition at LBA 64, size 66,594 sectors |
| Sector and cluster | 512 bytes, 1 sector/cluster |
| Reserved area | 32 sectors |
| FAT mirrors | 513 sectors each, LBAs 96 and 609; low 28-bit entries compared |
| Data / root | LBA 1122, cluster 2; LBA = 1120 + cluster |
| Allocator | Clusters 3-4095; check both copies before allocating |
| Root directory | Up to 8 clusters (128 physical 32-byte slots including labels/deleted entries); grows as needed |
| FSInfo | Primary LBA 65, backup LBA 71; verify signatures, invalidate free/next hints before allocation/free |
| File size limit | 0-4096 bytes for create, replace, copy and remove |
| Filename profile | 1-8 basename, optional 1-3 extension; ASCII letters, digits, underscore and hyphen |
Writer refuses protected, directory, hidden, system, volume-label or LFN-associated entries. Rename does not alter the file's chain and may rename larger eligible files. Root entries and affected chains are checked within the bounded pool; arbitrary subdirectory mutation and long filename support are absent. An empty file uses cluster zero. Data sectors are zero-padded beyond EOF. Boot LBAs 0-63 are not written.
### 5. Writable C SDK and failure semantics
Header ahn8_fs.h; runtime implementation ahn8_fs_write.c. All mutations take NUL-terminated validated names, return zero on success or nonzero BIOS/filesystem status. They invalidate open reader cursors, so remount/root before reading again. Caller must ensure source buffer is valid for size bytes. No concurrent access.
| API | Semantics |
|---|---|
| ahn8_fs_create(name,data,size) | Create new root file; fail if exists |
| ahn8_fs_replace(name,data,size) | Create if missing; replace eligible older file by allocating new chain before publishing |
| ahn8_fs_rename(from,to) | Rename eligible short-name root entry, no overwrite |
| ahn8_fs_remove(name) | Delete eligible root file; validate exact bounded chain and release it |
| 0x0102 / 0x0104 | Invalid chain / bounded limit |
| 0x0107 / 0x0108 | Not found / already exists |
| 0x0109 / 0x010A | No free bounded space / unsupported write profile |
| 0x0005 | Read-only media |
Create/replace: validate target and old chain if applicable, find or extend root slot, select free new data clusters, invalidate FSInfo free/next hints, write padded data and link each new cluster in both FATs; publish the new directory entry last. For replace, release old chain after publishing. An existing file is not overwritten in place. Delete validates old chain, invalidates hints, publishes deleted directory entry, then releases old clusters in both FATs. Rename edits only the directory sector. FAT upper nibbles preserved. Root growth initializes a new directory sector and makes its EOC before linking the old tail.
Copy-on-write reduces pre-publication data loss but is NOT a journal or all-or-nothing transaction. Extra free clusters are necessary to replace an existing file. Failure between FAT copies may leave mirror disagreement; before publication it may leak new allocation, after publication it may leak old allocations or return an error despite the new file being visible. Sector-level failure is not power-failure atomic. Do not retry blindly after I/O errors; inspect and repair a backup with a host filesystem tool. The mutator is not a full consistency checker, cross-link detector or recovery utility.
### 6. Rebuild and software development
The release includes all C sources, headers, example disk, boot firmware sources, build tooling and prior architecture/ISA manuals. From the portable folder or source build, invoke Ahn8.Cli with the boot and application targets. The linker resolves needed BIOS/runtime families, with no changes to ISA or BIOS vectors.
```
Ahn8.Cli.exe build --boot examples/system-shell.c -o shell.bin
Ahn8.Cli.exe build --app examples/text-editor.c -o editor.bin
Ahn8.Cli.exe pack-app editor.bin -o EDITOR.A8X
Ahn8.Cli.exe make-disk shell.bin examples/apps/ASTER.A8X examples/apps/COLORS.A8X examples/apps/SYSTEM.A8X EDITOR.A8X -o shell.img
```
Guest test sequence: boot shell, issue EDIT NOTE.TXT, type two lines, move cursor and insert a character, F2, Escape, EDIT NOTE.TXT (verify data), make unsaved edits and confirm discard, COPY NOTE.TXT BACKUP.TXT, TYPE and DIR. A separate native C regression exercises all 4096 bytes, verifies COW on failure, root growth, mirrored FAT and unchanged raw boot sectors.
The final v2.1.0 release retains the IDE, compiler, emulator and debugger; it is cross-published for Windows x64. Setup package integrity and installation engine are tested separately. Windows GUI launch/upgrade/uninstall and physical FPGA implementation remain acceptance tasks on actual hardware.


# 4. Firmware maintenance and release verification

All firmware and application binaries are native AHN-8 instructions. The source archive includes assembler/C sources and host image generators. Rebuild the shipped images with O1 to reproduce the baseline. Use a new output directory; the packers do not overwrite existing outputs. A change to compiler profile may affect instruction counts or device timing, so run firmware tests after changing profiles.

The resident checksum protects against corruption, not untrusted code. A valid application controls the full CPU and MMIO address space. A failed transfer must not execute partial payload. The resident recovery screen and diagnostic bytes aid fault isolation. Use the Computer emulator for protocol testing and then independently verify actual hardware timing, RAM mapping and electrical interfaces when FPGA implementation begins.
