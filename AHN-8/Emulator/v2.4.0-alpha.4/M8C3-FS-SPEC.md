# AHN-8 Filesystem & Executable Reference Manual
## Version 1.0 | M8C.3 | Studio 2.1.0-alpha.3
### 1. Architecture and compatibility
The resident boot ROM v1.2 implements BIOS ABI 1.1. It retains all 15 ABI 1.0 jump-table slots and the M8C.1 A8B1 boot format. The new slot at 0x0FB5 supports staged executable loading. The existing BIOS and boot firmware manuals remain normative except where this extension adds behavior.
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
One cached sector and one foreground cursor are maintained. Opening a file or entering a directory replaces the preceding cursor. No concurrent traversal, seeking, FAT updates, LFN, GPT, superfloppy or exFAT. Multi-node cycles are bounded by the traversal limit; this is not a full-volume consistency checker. A normal mount reads FAT 1, not a reconciliation of both copies.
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
