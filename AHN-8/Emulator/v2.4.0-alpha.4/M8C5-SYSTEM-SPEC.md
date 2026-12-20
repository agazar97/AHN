# AHN-8 System Software
## Technical Reference Manual v1.0 | Studio 2.1.0 | M8C.5
### 1. Architecture and compatibility
This release completes the emulated system-software milestone: resident boot and BIOS services, native executable loading, shell, a constrained writable filesystem, text editor, C SDK and disk-image tooling. The shell/editor are AHN-8 programs compiled from C; the Studio host emulates hardware and mounts the disk image. No host filesystem API is used by the guest.
The ISA, MMIO map, boot ROM v1.2, BIOS ABI 1.1 and A8X1 executable format remain unchanged. The earlier M8C.1-M8C.3 reference manuals govern boot, BIOS and read-side FAT32/loader protocols. This document supersedes the write limits and shell input behavior in M8C.4's shell reference.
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
Single foreground program. No multitasking, application isolation or protection. Returning from a --app BIOS-target C application invokes warm reboot of the current disk; --boot halts. The shell disk boots into the shell; the previous launcher disk remains separate and unchanged.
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
