# 1. Resident BIOS and linked HAL

> Studio v2.3.2 candidate: IRQ and resident ABI details are superseded by IRQ-SDK-v1.3.md. The original memory map and stable BIOS entry addresses are retained.

## 1. Architecture and compatibility
The fixed 4096-byte ROM now implements BIOS ABI 1.1 (ROM v1.2) in addition to the A8B1 protocol from the Boot Firmware Specification v1.0. The boot protocol, ISA v1.0, hardware addresses, reset entry 0208 and previous stage2 assembly demo remain unchanged. The BIOS is genuine AHN-8 instructions and executes through the CPU bus. There is no host syscall interception. C functions are resolved as ordinary absolute symbols by the linker. The C HAL is native linked application code, not a second resident ROM.
| Region (hex) | Purpose |
|---|---|
| 0000-0207 | Reset, NMI, IRQ, INT vectors and padding |
| 0208-0F7F | Resident boot loader, font, data, BIOS implementation |
| 0F80-0F87 | BIOS descriptor (8 bytes) |
| 0F88-0FB7 | ABI 1.1 jump table (16 entries, 3 bytes each) |
| 0FB8-0FFF | Reserved ROM extension space |
| 1000-7FFF | Boot application text, constants, startup (28 KiB) |
| 8000-800F | Volatile boot diagnostics, preserved by boot C startup |
| 8010-9FFF | Boot C global/static BSS (8176 bytes) |
| A000-BFFF | C automatic variable frames |
| C000-DFFF | Machine stack |
| E000-EFFF | Selected expansion RAM bank |
| F000-FFFF | Existing MMIO and reserved space |

Boot applications are privileged trusted code with no MMU or process isolation. They must own their buffers and avoid overwriting live code, frames, stack and diagnostics. Valid C applications use --boot; standalone builds keep their original BSS map, reset vector and behavior. BIOS/HAL imports in a standalone build are rejected. Raw A8B1 boot and the linked FAT32 SDK/A8X loader support a single foreground native application. This is not a multitasking OS.

### 2. Discovery and calling convention
Descriptor at 0F80: 41 38 42 49 (ASCII A8BI), major 01, minor 01, entry count 10, entry stride 03. An entry is an absolute JMP to a resident routine. Addresses, signature, major and stride are stable for ABI 1.x; later minor revisions may append compatible entries. Do not depend on private routine addresses.
C startup linked with --boot verifies the signature, major=1, count>=15 and stride=3 before initializing globals. An incompatible BIOS halts with RP0=E001; it never calls the stale table. The bootloader can still launch older native assembly stages.
Arguments are 16-bit words pushed left-to-right, using the existing C calling convention. CALL pushes a return word. Argument i of N (zero-based) is at SP+2*(N-i). Caller reclaims arguments. RP0 holds the 16-bit result; RP1/RP2 and arithmetic flags are caller-clobbered, RP3 is preserved and SP is balanced. Reboot never returns. No new instructions are required.
All functions are foreground/polled, not reentrant or interrupt-safe. Boot leaves interrupts disabled and PIC mask 0. BIOS does not install an application ISR dispatcher or enable interrupts; NMI/IRQ/INT remain resident RETI stubs. Caller must not share device pointers, registers or SD buffers concurrently. Services may change peripheral address/voice selectors as documented. A timer advances with guest virtual time, not the host wall clock.
Example native assembly: arguments are a literal word x, y, palette and text pointer. The assembler entry address for text_write is 0F94.
```asm
    LDI16 RP0,3
    PUSH16 RP0
    LDI16 RP0,2
    PUSH16 RP0
    LDI16 RP0,1
    PUSH16 RP0
    LDI16 RP0,message
    PUSH16 RP0
    CALL 0x0F94
    ADJSP 8
message:
    .byte 72,69,76,76,79,0
```
The example shows the call sequence only; place message outside the executed instruction path. RP0 returns 5 if successful.

### 3. Fixed ROM API — system, text, input
Header: <ahn8.h>. All parameters and returns are uint16_t unless a pointer or void is specified. Coordinates and counts are unsigned. The register-level contract applies equally to C and assembly.
| Entry / C function | Parameters | Result and behavior |
|---|---|---|
| 0F88 ahn8_bios_version | none | 0101 (major high, minor low) |
| 0F8B ahn8_bank_count | none | 128 or 256 banks, each 4 KiB |
| 0F8E ahn8_bank_select | bank | 0 or 82; select only an existing bank, invalid leaves old bank unchanged |
| 0F91 ahn8_text_reset | none | 0; initialize font, palettes, scroll=0, clear 30x64 map entries, enable tile-only output |
| 0F94 ahn8_text_write | x, y, palette, const char* text | count or FFFF for invalid x>=40, y>=30, palette>=3; stop at NUL or right edge |
| 0F97 ahn8_pad | index 0 or 1 | sampled 12-bit state, invalid FFFF |
| 0F9A ahn8_key | none | one raw keyboard scan byte 00-FF, FFFF if empty |
| 0F9D ahn8_millis | none | low 16 bits of latched 32-bit uptime in ms, wraps every 65536 ms |
| 0FA0 ahn8_audio_stop | none | 0; disable APU, kill 8 voices and noise, restore previous voice selector |
| 0FAF ahn8_reboot | none | never returns; jump to the resident reset routine |
| 0FB2 ahn8_bank_current | none | selected bank 0-255 |
| 0FB5 ahn8_launch_staged | length, CRC | Invalid length returns 82; otherwise nonreturning, verifies staged banks 0-6 and copies into program RAM |

Text uses the original 320x240 tile display (40x30 visible 8x8 cells, 64x64 backing tile map), physically doubled to 640x480. Glyph IDs 32-90 are boot font patterns; lowercase is uppercased, bytes outside the supported range are replaced by '?'. Some unused ASCII glyphs have blank patterns. Palette 0 normal, 1 accent, 2 alert. Tile address = D600 + 128*y + 2*x. text_write changes VRAM pointer and increment to 1; text_reset overwrites font patterns and first three palettes. No scrolling terminal, line wrapping or cursor state.
Pad bits 0-11: B, Y, Select, Start, Up, Down, Left, Right, A, X, L, R. Pad reads use the controller's coherent low/high snapshot. Keyboard data is raw scan set 2 (including break/extended prefixes and command replies), not ASCII. Empty and invalid return FFFF, so byte 00 is unambiguous. Reboot is the existing warm software retry routine, not a complete hardware reset; it disables the APU and resets boot diagnostics, bank, mapping and boot video, but does not reset all device state.

### 4. Fixed ROM API — storage
| Entry / C function | Parameters | Result and behavior |
|---|---|---|
| 0FA3 ahn8_sd_init | none | 0 or controller/BIOS error; initialize mounted media |
| 0FA6 ahn8_sd_read | LBA low, LBA high, uint8_t* buffer | 0 or error; read 512 bytes into buffer only after successful command |
| 0FA9 ahn8_sd_write | LBA low, LBA high, const uint8_t* buffer | 0 or error; write exactly 512 bytes using explicit opt-in write service |
| 0FAC ahn8_sd_capacity | half (0 low word, 1 high) | capacity word, FFFF for invalid half; capacity is zero when not ready |

32-bit sector numbers use two 16-bit words, low first; LBA = high*65536 + low. Sector buffer must be owned by calling application and start within 8010-BE00 (inclusive), so all 512 bytes fit in 8010-BFFF. Invalid pointers are rejected before issuing any command. This restriction excludes diagnostics, return stack, ROM, expansion window and MMIO. The caller must not pass a pointer into another live variable or frame. Global 512-byte arrays are recommended.
The routines reject an already busy controller before updating the LBA. They use the existing F504-F507 LBA register, F500 command, F501 status and F600-F7FF window. POLL BUSY is bounded to 65535 iterations. The receive buffer remains unchanged after controller error, busy, timeout or invalid buffer. On write, the 512 bytes are copied into the controller buffer, guest write-enable bit is temporarily set and previous F502 control is restored after completion or software timeout. Host mount write permission always governs persistence; read-only media return error 05. SD writes are not transactional if a host I/O failure prevents rollback. A polling timeout is not a cancellation of an outstanding operation; after timeout wait, eject or hardware reset before further commands.
| Status (hex) | Meaning |
|---|---|
| 00 | Successful completion |
| 01-07 | No media, not initialized, unsupported, range, write protected, timeout, I/O respectively |
| 80 | Firmware polling limit exceeded |
| 81 | Unexpected controller completion |
| 82 | Invalid argument |
| 83 | Controller already busy |
No partition or boot-sector write protection is added on writable media. Do not write to LBA0-57 if preserving the current raw boot image. Demo media is mounted read-only. Use the filesystem SDK for managed file allocation. The raw sector functions remain privileged, and do not enforce partition protection.

### 5. Native linked C HAL
The linked HAL implements additional convenient abstractions using the architecture's normal MMIO. It is included automatically when imported by boot-linked C. All status-returning calls use 00 success, 82 invalid argument, and (where stated) 80 timeout. The caller owns source/destination pointers and counts; no memory protection beyond explicit checks is implied.
| API | Arguments | Behavior |
|---|---|---|
| ahn8_video_mode | mode 0-7 | Set VDP CTRL; 1 tile, 3 bitmap, 5 tile+sprites, 7 bitmap+sprites; bit 0 enables display |
| ahn8_vram_write | address, const uint8_t* data, count | Write count bytes, reject crossing FFFF, increment=1 |
| ahn8_vram_read | address, uint8_t* data, count | Read count bytes, reject crossing FFFF, increment=1 |
| ahn8_palette_set | index 0-255, RGB444 000-FFF | Set single 12-bit palette color |
| ahn8_tile_set | x,y each 0-63, entry | Write 16-bit tile map entry |
| ahn8_sprite_set | index 0-63, int16_t x,y, entry, control 0-3 | Write 8-byte sprite record; clear reserved byte |
| ahn8_scroll | x,y 0-511 | Set scroll coordinates |
| ahn8_delay_ms | ms 0-32767 | Poll modulo uptime; reject larger delays |
| ahn8_wait_vblank | none | Wait for next VBlank rising edge; timeout 100 ms |
| ahn8_tone | voice 0-7, pitch low, pitch high 0-127, volume 0-255 | Simple centered sine patch, enable APU and set master 255; kill old voice and start new note |
| ahn8_note_off | voice 0-7 | Release selected voice (patch-dependent) |
| ahn8_gpio_config | uint8_t direction, output | void; set output latch before direction |
| ahn8_gpio_read | none | uint8_t sampled pin levels (include output pins) |
| ahn8_gpio_write | uint8_t output | void; write output latch |

Tile entry: bits 0-8 tile, 9-12 palette, 13 horizontal flip, 14 vertical flip, 15 priority. Sprite entry uses same bit packing; coordinates signed, control bit0 enable, bit1 16x16 versus 8x8. Sprite record starts at F600 in VRAM (not SD buffer MMIO at the same numeric CPU address). Mode/scroll changes latch at frame boundary; tearing is possible if writing visible VRAM outside VBlank.
Pitch increment = round(frequency * 16777216 / 48000). Pass split 24-bit increment in low word and high byte represented by a word; limited to 7FFFFF. Example A4 440 Hz increment 0258BF. The tone helper selects the voice, uses sine carrier/no FM modulation, one 8-ms attack and 16-ms release, no clipping prevention beyond hardware mixing. Full FM, envelopes and custom music remain accessible via existing APU MMIO. The hardware GPIO is digital only; this SDK does not specify electrical behavior.

### 6. Build, run and debug
Use the self-contained Windows x64 portable release. It includes Ahn8.Studio.exe, Ahn8.Cli.exe, SDK header, C HAL source, generated absolute imports, BIOS source, tests in source package and prebuilt boot media. The unchanged standalone toolchain remains supported. All commands below run from the extracted portable folder; use a new output filename for pack-boot, which refuses overwrite.
```powershell
.\Ahn8.Cli.exe build --boot examples\bios-dashboard.c -o stage.bin
.\Ahn8.Cli.exe pack-boot stage.bin -o my-boot.img
.\Ahn8.Cli.exe debug examples\boot-rom.bin --system --disk my-boot.img
```
The build target reserves 8000-800F, emits descriptor guard and C startup at 1000, and preserves normal call/frame ABI, zeroing BSS and replaying initializers before main. A return from main halts with return value in RP0. --boot works with build or link (compile -c creates ordinary relocatable objects); --map and --asm export source-map/assembly artifacts. --artifacts with .a8proj saves linked objects and stats. The packer accepts a 1000-based flat file with zero prefix or reset word 1000 and otherwise zero prefix, strips the prefix, pads to sectors, writes A8B1 header with CRC-16 and never changes the input. Outputs fixed 64-sector image. It checks address padding and size, not executable correctness. Use the boot linker for C.
Studio: choose BIOS · C SDK dashboard, which assembles the resident ROM, mounts the supplied disk read-only only if no image is mounted and opens Video, Audio, Input, GPIO, Storage, System. Press Run; arrows move the sprite, Z plays a tone and increments GPIO, Enter/Start reboots. Existing disk is retained; eject and mount the desired demo to switch boot programs.
To export your own C, open a C source or multi-file project, then use Build SD in the source header. It links and packs a new image (no overwrite; no silent mount). The ordinary Compile/Build button remains for standalone programs and rejects BIOS imports. Select ASM · Boot computer, use Storage to mount your new file read-only, Reset and Run. Prefer <ahn8.h>; for local headers import them into a project.
The editor/disassembler initially uses ROM source. Disassembly follows the real CPU into RAM. C debug mapping across the SD boot handoff is not yet attached automatically; C source-level breakpoints and C variables are not automatically attached to loaded boot/application binaries. Standalone C debug remains as before.

### 7. Validation and limitations
The compiler regression runs genuine boot-linked C machine code with all five profiles at both expansion sizes, verifies the original fixed slots and all 14 HAL functions, C frame/stack preservation, descriptor guard, BSS reservation, text clipping and glyph conversion, both pad snapshots and raw keyboard data, timer delay/VBlank, SD error and bounded timeout cases, read-only and writable storage byte-for-byte, palette/VRAM/tile/sprite/scroll, audible PCM and GPIO. The interactive dashboard boots from disk, responds to pad reports, changes real sprite and GPIO state, emits audio and reboots. Prior boot assembly and other CPU/VDP/APU/input/storage/GPIO tests remain. No host firmware shortcuts or revised ISA. Native Windows acceptance and FPGA hardware validation remain; application interrupt dispatch and automatic C metadata attachment across disk handoff are not implemented. The separate native filesystem, console and A8X services are specified below.

# 2. FAT32 SDK: read and write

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


# 3. Native console SDK

Header ahn8_console.h; implementation runtime/src/ahn8_console.c. A foreground console uses 40 columns, 29 scrolling rows plus title, one instance. It uses BIOS text services and raw PS/2 scan-set-2 input. No host terminal or host file I/O is called.

| Function | Contract |
|---|---|
| ahn8_console_clear(void) | Clear/reset console state |
| ahn8_console_put(uint8_t c) | Output a character |
| ahn8_console_print(const char *text) | Output NUL-terminated string |
| ahn8_console_hex(uint16_t value) | Output 16-bit hex |
| ahn8_console_backspace(void) | Remove preceding character |
| ahn8_console_key(void) | Nonblocking key; 0 means no character |

ASCII printable keys, Enter=10, Backspace=8, Escape=27. Extended key values are LEFT=0x101, RIGHT=0x102, UP=0x103, DOWN=0x104, HOME=0x105, END=0x106, DELETE=0x107, F2=0x108. Uses US physical layout, shift and caps lock; unsupported keys ignored.

# 4. Build a native SDK application

The following example uses BIOS text without direct MMIO. Build as an application, then package it as A8X. A normal main return reboots the disk shell; use a loop or deliberate return after the user acts.

    #include <ahn8.h>
    #include <ahn8_console.h>
    int main(void) {
        ahn8_text_reset();
        ahn8_text_write(2, 2, AHN8_TEXT_ACCENT, "HELLO AHN-8");
        while (ahn8_console_key() == 0) {}
        return 0;
    }

    Ahn8.Cli.exe build --app hello.c -O2 -o hello.bin
    Ahn8.Cli.exe pack-app hello.bin -o HELLO.A8X
    Ahn8.Cli.exe make-disk examples/system-shell.bin HELLO.A8X -o hello.img

Mount hello.img read-only under the resident boot ROM, Reset, Run, and enter RUN HELLO.A8X in the guest shell. The disk in this minimal example does not include EDITOR.A8X or the bundled games; add them as additional make-disk arguments if desired.

The compiler embeds headers and native runtime source. For local project-specific headers use the project import facility. Check Stats and map output; 28 KiB program ROM, 8176-byte boot BSS, 8 KiB frame and 8 KiB machine stack still constrain each program. No shared-library ABI, process isolation, reentrant filesystem cursor or user/supervisor mode exists.
