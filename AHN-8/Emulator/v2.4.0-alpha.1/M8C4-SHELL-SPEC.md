# AHN-8 System Shell & Writable SDK
## Technical Reference v1.0 | M8C.4 | Studio 2.1.0-alpha.4
### 1. System architecture
M8C.4 adds an interactive native shell and an opt-in, constrained FAT32 write profile. The CPU executes the C-generated shell, PS/2 decoder, text console, FAT reader, mutation routines and executable loader using the existing machine ISA. The Studio host only provides emulation, input, and sector-image mounting.
The boot ROM remains v1.2 with BIOS ABI 1.1. No opcodes, MMIO addresses or BIOS jump-table entries are changed. The 16-byte A8X1 executable format and earlier launcher, demo disk and BIOS SDK remain compatible. The new shell disk uses the same raw A8B1 boot area and FAT32 library as the launcher, but contains the shell as the boot stage. When an application returns, its C startup reboots the current disk, returning to its shell.
| Component | Contract |
|---|---|
| Boot ROM | v1.2; ABI 1.1; 0x0000-0x0FFF |
| Shell text | 0x1000-0x7FFF, maximum 28 KiB (this shell: 24,481 bytes) |
| C BSS | 0x8010-0x9FFF (4,225 bytes used); boot metadata 0x8000-0x800F |
| C frames / stack | 0xA000-0xBFFF / 0xC000-0xDFFF |
| Shell ready | Phase 0x0C at address 0x8000 |
| Application loader | M8C.3 staged A8X1, banks 0-6 |
| Shell image | examples/ahn8-shell-demo.img; 66,658 sectors, 34,128,896 bytes |
The shell runs one command at a time; it is not a multitasking OS and has no protection between guest applications. The read-only FAT32 reader retains its previously specified geometry and limits. Write support deliberately accepts a narrower profile than read support.
### 2. Keyboard and text console SDK
Header: ahn8_console.h. The console library is ordinary C code, linked only when a console export is required by a BIOS-target application. It uses the existing BIOS text routine, not host text rendering.
| Function | Contract |
|---|---|
| ahn8_console_clear() | Reset text mode, title, screen and cursor |
| ahn8_console_put(c) | Output one byte; LF advances line, CR ignored |
| ahn8_console_print(text) | Output NUL-terminated string |
| ahn8_console_hex(value) | Output four uppercase hexadecimal digits |
| ahn8_console_backspace() | Erase last visible character and move cursor back |
| ahn8_console_key() | Nonblocking input; 0 means no character |
The 40x30 tile display reserves row 0 for the title; rows 1-29 scroll. Each character uses a native BIOS text write. Scrolling redraws the 29-row software buffer; wrapping occurs after column 39. The BIOS font displays uppercase letters and its existing supported punctuation range; unsupported glyphs become question marks. Original lower-case bytes are preserved in file data.
The keyboard decoder consumes PS/2 scan set 2 make/break bytes via ahn8_key. It uses a US physical-key mapping, accepts letters, digits and ordinary punctuation, tracks both shift keys and caps lock, and discards extended sequences and Pause. Enter returns 10, Backspace 8, Escape 27. Key release never produces a printable character. No synthetic autorepeat, Unicode input, cursor left/right, command history or keyboard layout switching. The shell line buffer accepts up to 79 characters, Backspace erases one, Escape erases the entire pending line.
### 3. Native shell commands
Commands and FAT short-name lookup are case-insensitive. Spaces delimit the command and filename arguments. WRITE treats the remainder as literal text (leading delimiter spaces removed), preserves case, and stores no trailing newline. No quoting, pipes, redirection or command substitution.
| Command | Behavior |
|---|---|
| HELP | Print command summary |
| DIR | Current directory, SFN and 32-bit hex size; up to 20 entries |
| CD NAME / CD / | Enter a subdirectory or return to root; CD .. also returns to root |
| PWD | Root slash and current directory short name (not a full nested path) |
| TYPE FILE | Print at most the first 512 bytes, substituting unsupported control/glyph bytes |
| RUN FILE.A8X | Find file, verify A8X header and payload CRC, run on AHN-8 |
| WRITE FILE TEXT | Create new root file; text from remainder of line; no overwrite |
| REN OLD NEW | Rename existing root short-name file, no overwrite |
| DEL FILE | Delete eligible small root file |
| CLS | Clear terminal |
| MOUNT | Reinitialize SD and mount filesystem, return to root |
| INFO | BIOS version, installed bank count, SD capacity in hex |
| REBOOT | Resident BIOS warm reboot |
The shell displays status codes in hex for uncommon errors; common not-found/exists/no-space/write-protected statuses get human-readable messages. Errors from commands do not halt the shell. Executable validation failures return to the prompt; resident CRC failure remains the documented boot recovery behavior.
### 4. FAT32 write profile
Only the generated AHN-8 partition geometry is accepted by the writer; ordinary supported FAT32 volumes are still readable with the M8C.3 reader. The writer remounts on every mutation and checks the MBR partition, BPB and both FAT entries for root cluster 2. Mutation uses root directory sector 1122 only, and the root chain must end at cluster 2. A root directory can contain at most 16 physical directory entries, including the volume label, apps and any deleted slots. No directory chain extension.
| Field | Required value |
|---|---|
| Partition start, size | LBA 64, 66,594 sectors |
| Logical sector / cluster | 512 bytes / one sector |
| Reserved sectors | 32 |
| FAT geometry | Two mirrored copies, 513 sectors each, LBAs 96 and 609 |
| Root | Cluster 2, data starts LBA 1122; EOC in both FATs |
| FSInfo | Primary LBA 65, backup LBA 71; signatures validated |
| Allocation range | Clusters 3-4095, both FAT entries must be free |
| Name | ASCII 1-8 basename, optional 1-3 extension; letters, digits, underscore, hyphen |
| Data sizes | New files 0-512 bytes; removable files 0-512 bytes |
The mutator refuses directory, read-only, hidden, system, volume-label or LFN-associated entries. Rename supports normal root files of any size without changing their chain; deletion is restricted to empty files or a single allocated cluster in the allocation range. A deleted slot immediately following an orphan live LFN is not reused. The caller must pass valid memory pointers and exclusive access to the mounted image.
### 5. Writable C API and consistency
Header ahn8_fs.h; added functions are linked as ahn8_fs_write.c. All take valid, NUL-terminated name strings. Returns zero on success or a BIOS/FS status. Mutators remount and close any existing cursor before modifying sectors; explicitly mount/root again before using the reader. Create never replaces an existing name (case-insensitive).
| API | Semantics |
|---|---|
| ahn8_fs_create(name,data,size) | Create new root entry, data 0-512 bytes; empty file has cluster zero |
| ahn8_fs_rename(from,to) | Rename the SFN in place; preserve metadata and chain |
| ahn8_fs_remove(name) | Delete eligible root entry, release single cluster |
| 0x0107 | File not found |
| 0x0108 | Destination already exists |
| 0x0109 | Allocation scan or directory slots exhausted |
| 0x010A | Unsupported write profile or protected entry |
| 0x0005 | Host image mounted read-only |
All existing 0x0100-0x0106 and BIOS status codes are unchanged. Mutation checks both FAT copies for the affected free/end-of-chain entry and refuses disagreement. Sector operations use the existing BIOS read/write calls. The routine preserves the FAT entry upper nibble and writes both copies. Free-count and next-free FSInfo hints are set to unknown (0xFFFFFFFF) in primary and backup before allocating/freeing.
Create sequence: validate profile and name, find directory slot, find free cluster if nonempty, invalidate FSInfo hints, write padded data sector, mark EOC in both FAT copies, publish directory entry last. Delete sequence: validate eligible entry and both FAT copies, invalidate FSInfo hints, mark directory entry deleted (0xE5), then release the cluster in both FATs. Rename updates only the validated directory sector. Boot LBAs 0-63 are not written.
This is not a journaled or transactional filesystem. An interrupted write between the FAT copies can leave disagreement, and interruption before final publication or release can leak a cluster. The implementation is not a filesystem repair utility and does not check every FAT mirror entry, cross-link, or directory. Use a copy of a known-good generated disk; after an unexpected I/O error or power interruption, check it with a host filesystem utility before further writes. Do not mount arbitrary important media writable.
### 6. Build and operate
In Studio choose System - Native shell and click Run. Focus Video and type HELP. The bundled template mounts read-only if no other media is mounted. To persist files, pause the machine, open Storage, explicitly check Mount writable, then Copy shell disk and choose a new local filename. The copy is created exclusively, never overwriting an existing file; the template is not modified. Reset and Run the boot ROM with the copy mounted. If another image is already mounted, the example does not eject it automatically.
```
HELP
DIR
WRITE NOTE.TXT Hello AHN-8
TYPE NOTE.TXT
REN NOTE.TXT KEEP.TXT
DIR
RUN COLORS.A8X
DEL KEEP.TXT
```
The three original A8X examples remain on the disk. Use their existing exit controls to return to the shell. The host CLI can regenerate the shell and disk with the boot linker target:
```
Ahn8.Cli.exe build --boot examples/system-shell.c -o shell.bin
Ahn8.Cli.exe make-disk shell.bin examples/apps/ASTER.A8X examples/apps/COLORS.A8X examples/apps/SYSTEM.A8X -o shell.img
```
The new source is compatible with the original ABI; a C project using filesystem mutation and console exports links only the required native runtime families. The release includes the full toolchain and source. Native Windows and FPGA acceptance remain outstanding.
