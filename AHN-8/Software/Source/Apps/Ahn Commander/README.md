# AHN Commander v0.9.0
Combined v0.8.0 and v0.9.0 development release. v0.7.0 (move and recursive operations) is intentionally deferred. For AHN-8 Studio v2.3.2, BIOS ABI 1.3, 128 or 256 banks.

## Install / run
**Install both files in the root of the same writable upgraded SD disk:**
- `AHNCMD.A8X` — dual-panel file manager
- `AHNTOOLS.A8X` — integrated utility companion (viewer/editor, file info and application menu).

Run `RUN AHNCMD.A8X` from the native shell. Do not start AHNTOOLS directly. The manager automatically validates and loads AHNTOOLS when needed; on closing a tool, it reloads AHNCMD and restores the panel paths, active panel, sort modes and cursor positions using a reserved data-bank mailbox (bank 30). Directory lists are refreshed on return, so tags are cleared and selection is restored by index, not identity. Other applications launched from Commander normally return to the shell after exit. The tool reloading takes time on the emulator and hardware; it is not instantaneous. Both binaries must retain their exact 8.3 names in root.

The supplied `COMMANDER_DEMO.img` contains both binaries, updated v2.3.2 shell and disposable sample files (README.TXT, SAMPLE.BIN, EMPTY.TXT, DEST directory). Make a writable copy, mount it and launch from shell. Never test on your only valuable disk.

## Source build
- Open `commander.a8proj` and select A8X application, Os.
- Open `tools-project/commander.a8proj` separately and select A8X application, Os.
- Each project has flat C/header sources and embedded project source text. Both depend only on the current Studio SDK. Build both and import the compiled A8X files with exact names as above.
- CLI: `ahn8 build --app -Os commander.a8proj -o AHNCMD.A8X`; from tools-project: `ahn8 build --app -Os commander.a8proj -o AHNTOOLS.A8X`.
- Studio Build & Run with only the primary application can show the manager, but it does not install the companion automatically. Test the complete release on the included demo disk or import both binaries. The one-shot test harness uses MYAPP.A8X as the primary alias; normal use requires AHNCMD.A8X.
- No changes to Studio, BIOS, ISA, or FPGA project are required.

## Controls
| Key | Action |
|--|--|
| F1 | Help |
| F2 | Cycle name, extension, size, date sort (ascending; directories first) |
| F3 | View highlighted file |
| F4 | Edit highlighted text file |
| F5 | Copy highlighted file or tagged files to other panel |
| F6 | Rename highlighted entry (same directory) |
| F7 | Make directory |
| F8 | Delete highlighted entry/selected files |
| F9 | Menu: find, new text file, disk information, save settings, root application menu, file information |
| F10 / Esc | Return to launcher/shell |
| Ctrl+F | Find first short-name substring in active panel (case-insensitive) |
| Ctrl+N | Make and edit a new text file |
| Ctrl+A / Insert | Tag all or toggle file tag |
| Ctrl+R | Reload active panel |
| Tab | Switch panels |
| Up / Down, Home / End, PgUp / PgDn | Move cursor |
| Enter / Backspace | Open directory or view file / parent |
| Enter on A8X | Confirm application launch (returns to shell on exit) |

## Viewer
- Text and hex mode; F2 toggles; arrow keys scroll by text line or 8 hex bytes; PgUp/PgDn scroll by pages; Home/End jump. Long lines wrap at 40 characters. Backward line discovery is bounded to 4096 bytes for very long unbroken lines.
- F7 prompts for search; text search is byte-exact and case-sensitive, hex search accepts pairs of digits (spaces optional). F3 repeats from the last match. Escape cancels a running search or closes the viewer. Search query is limited to 24 typed characters.
- 512 KiB file limit, banked cluster index in bank 24; full 32-bit disk cluster/LBA addressing retained.
- Tabs display as a single space; printable ASCII is shown directly; other display bytes as dots. Text and hex use the same streaming sector cache, no entire-viewer file buffer required.

## Integrated editor
- F4 edits existing regular text files; Ctrl+N or menu option 2 creates a new 8.3 named file.
- Supports printable ASCII, LF/CRLF and tabs, 4096 byte maximum. Preserves existing bytes, inserts LF on Enter, allows insertion, Backspace/Delete, arrows, Home/End. Up/down navigate visual line starts; this is a basic editor, not a full advanced word processor.
- F2 or Ctrl+S saves to a newly allocated chain, then publishes (same verified filesystem writer used by file copy). Escape or F4 exits; unsaved changes prompt for discard confirmation. Binary, read-only and LFN-associated files are refused.
- Bank 25 holds the editable text; 512-byte chunks handle shifts and save. Tool errors show status and existing file is kept on ordinary pre-publication errors. A failed/uncertain media write locks further mutations for the session.

## Utilities
- File finder searches the current panel's cached names only (first substring match; no recursive search).
- Disk information scans mirrored FAT for actual free bytes and displays capacity/bank count; Escape cancels scan. File information displays short name, bytes, first cluster, attributes and FAT modification date/time. Attributes are informational; no attribute editing.
- User application menu lists up to 16 root A8X apps (excluding AHNTOOLS). Enter confirms launch. It is automatically generated, not a user-editable menu.
- Direct A8X1/A8X2 loader checks size/header, validates the file chain and CRC of resident/overlay records before staging the program, then verifies each record again during staging. The resident loader reboots on failure after staging has begun. Other launched applications return to the normal shell, not Commander.
- Save settings explicitly via F9 option 4: stores active panel and each panel's sort mode in root AHNCMD.CFG (6-byte signature/checksum), loaded at cold startup. A conflict with unrelated content is refused. No persistent paths, theme or user menu customization in this release.

## Memory / filesystem
Both foreground executables use eight code overlays in banks 112–119 and are **not resident simultaneously**. Main resident code: 27,903 bytes (97.3%); BSS 2,854 bytes (34.9%). Companion resident code: 26,760 bytes (93.3%); BSS 2,860 bytes (35.0%). Main container 60,703 bytes; companion 59,560 bytes. A8X2 loader validation scratch bank 60, directory caches banks 16–19, index bank 24, editor/settings buffer bank 25, return mailbox bank 30. Main panel border now uses ASCII line characters, keeping the prior palette/layout while reducing code size.

Same standard FAT32 profile as v0.6.0 (512-byte clusters, mirrored FAT, root cluster 2, 65,525–65,536 data clusters, FSInfo/backup). Full generated volume cluster range, 256 cached entries/panel (truncation indicated), 15 nested folder levels, FAT 8.3 names. Copy is streaming; directory expansion and deleted-slot reuse remain. Deletion of a single empty, single-cluster directory only. Move and recursive folder copying/deletion are intentionally deferred. Directory metadata and copy safeguards are retained. The filesystem is not journaled; uncertain writes can leave orphaned allocations or mirror inconsistency. Do not use valuable originals.

## Verification
Build statistics/map in each project folder. Results are in test-support. Real guest emulator harness uses actual BIOS, A8X2 and disposable writable disk, with on-disk byte verification and overlay transfer tests. Host-native tests (GCC) exercise actual common filesystem code via a simulated storage/bank adapter, including 600,000-byte transfer, out-of-space, fault injection and free-space counting. These tests do not establish physical hardware compatibility or power-loss safety.

Test-support is not part of either guest project. Native test from project root:
```
gcc -O2 -Itest-support -I. test-support/test.c fs.c ovl1_directory.c ovl2_slots.c ovl3_mutate.c ovl4_copy.c ovl5_free.c ovl6_copy_entry.c ovl8_create.c -o test-native
./test-native test-support/fixture.img
```
To reproduce C# tests, use workspace directories commander090 (this project), src232 (Studio v2.3.2 source build, Release net10.0 assemblies), and commander090-test (copy test-support/Test.csproj and Program.cs). Run `dotnet run --project commander090-test/Test.csproj -- <absolute workspace path>`. It generates its own writable disposable fixture. Test support fixture.img is intentionally separate from demo disk.
