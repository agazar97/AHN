# AHN Commander v0.6.0
Native dual-panel file manager for AHN-8. Combined v0.4.0, v0.5.0 and v0.6.0 development release.

## Run
Requires AHN-8 Studio v2.3.2 and an A8X2-capable BIOS 1.3 shell/launcher (128 or 256 banks). No Studio modification is required.
- To build: open `commander.a8proj` in Studio; select A8X Application and Os. Build/Run with a disposable writable disk image.
- To deploy: import `AHNCMD.A8X` (8.3 name) via Disk Image Manager into an upgraded v2.3.2 disk and enter `RUN AHNCMD.A8X` in the native shell.
- To try without changing your disk: extract `COMMANDER_DEMO.img`, keep an unmodified backup, mount a copy with write enabled, boot the native shell and run `RUN AHNCMD.A8X`. Sample files are README.TXT, SAMPLE.BIN (17,000 bytes, fragmented, including a high cluster), EMPTY.TXT, and an empty DEST folder.
- CLI: `ahn8 build --app -Os commander.a8proj -o AHNCMD.A8X`. Do not deploy the flat image.bin alone; it omits the overlays. All C/header modules are at the root and embedded in the project.

## Controls
| Key | Action |
|--|--|
| Tab | Switch panels |
| Up / Down, Home / End, PgUp / PgDn | Move cursor |
| Enter / Backspace | Enter folder / parent |
| F2 | Cycle name, extension, size, date sort (ascending; directories first) |
| F3 | View file (inside viewer F2 changes text/hex, PgUp/PgDn and Home/End, Esc closes) |
| Insert | Toggle file tag and advance |
| Ctrl+A | Tag all files; if any tags exist, clear tags |
| Ctrl+R | Reload active panel |
| F5 | Copy highlighted file or tagged files to other panel |
| F6 | Rename highlighted entry (same directory) |
| F7 | Make directory |
| F8 | Delete highlighted entry or tagged files |
| F10 / Esc | Return to launcher/shell |

To test copy: enter DEST in the right panel, select SAMPLE.BIN on the left, F5, Y. Confirm replacement with Y when requested. ESC cancels a current copy between sectors; earlier completed files in a batch remain. F8 accepts files or a single empty, single-cluster directory. Filesystem mutations require writable media. Names are uppercase short names (letters, digits, hyphen; existing underscores can be retained when renaming). Directory names may have an extension. Tagging is for files, not folders; rename applies to the highlighted item. Kilobyte display rounds upward; status gives exact bytes. File timestamps shown are FAT modified dates. New directories use a fixed valid date because this version does not obtain the RTC time. Existing modification timestamp is preserved by copies.

## Architecture / limits
The standard generated FAT32 layout (512-byte clusters, mirrored FAT, root cluster 2, valid FSInfo/backup and 65,525–65,536 data clusters) is validated from the MBR/BPB. 32-bit on-disk cluster/LBA addressing covers the full generated image including clusters above 65535. Not a generic FAT32 driver. The file viewer retains its original 512 KiB size limit; streaming copy is not limited by this viewer size. Each panel holds up to 256 cached entries in banks 16–19; a + indicates truncation, and batch operations are refused on a truncated list. Maximum path depth is 15. Viewer cluster index uses bank 24; resident two-sector FAT cache accelerates scanning. Sorting is independent per panel.

A8X2 uses eight 4 KiB overlays, physical banks 112–119. All data-bank transfers use SDK safe helpers that restore the caller's bank. See LINK-MAP.txt and BUILD-STATS.txt for measured sizes. Viewer controls and renderer are separate groups; the mutation group and viewer/status group are close to full and should be repartitioned before adding more functionality.

Copy validates source chain length, checks free clusters, allocates a new chain, streams and verifies sector writes, and publishes only after all data has been written. Replacement preserves the previous destination chain until the new directory entry is published. Deletion unlinks before freeing. FAT copies are checked and updated, FSInfo hints invalidated, and uncertain writes lock subsequent mutations in the session. This is not a journaled filesystem: sudden power loss or hardware errors may leave orphan clusters or inconsistent FAT mirrors, and cross-links with unrelated corrupt files are not comprehensively detected. Full recovery/fsck is not implemented. Mutation of entries with associated LFNs is refused (copy may use the short alias of a source); read-only attributes and active directory deletion are protected. Never test on your only copy of valuable disk contents.

## Verification
- Actual Studio v2.3.2 compiler, Os, A8X2 container: 57,256 bytes, 24,456 resident ROM bytes (85.3%), 2,840 resident BSS bytes (34.7%).
- AHN-8 emulator with real BIOS, writable FAT32 and auto launcher: see test-support/emulator-results.txt. It exercised the compiled guest, not a C simulation; copied bytes and FAT mirrors checked against disk.
- Host-native logic tests on a disposable disk fixture: see test-support/native-results.txt. These cover large transfers, overwrite, cancellation, directory expansion, disk-full and simulated write failure. They do not measure emulator performance or prove fault tolerance on hardware.
- Physical hardware was not available. No power-loss/journaling guarantee.
- The demo image is generated from the v2.3.2 shell; the emulator regression itself uses an isolated one-shot launcher to exercise the same A8X2 loader.

## Deferred to later versions
Cross-directory moves and recursive operations, editor, larger viewer, search, F1/F9 menus, persistent settings, general FAT32 profiles and long filenames. Both panels use the same mounted SD volume. Directory paging past 256 items and recursive deletion are not yet supported.

## Test support
The provided test sources are not part of the guest project. Native test uses the actual filesystem and directory C modules compiled with GCC and a mocked disk/bank adapter. From the project root:
```
gcc -O2 -Itest-support -I. test-support/test.c fs.c ovl1_directory.c ovl2_slots.c ovl3_mutate.c ovl4_copy.c ovl8_create.c -o test-native
./test-native test-support/fixture.img
```
The C# emulator harness targets the local Studio source build. To reproduce, place this project in a workspace as commander060, the Studio source tree as src232 (Release net10.0 assemblies built), and copy Test.csproj/Program.cs into commander-test. Create commander-test/native first. Run `dotnet run --project commander-test/Test.csproj -- <absolute workspace path>`. It generates its own writable fixture and destroys its contents during regression.

## Error codes shown in status line
7201 unsupported/invalid layout; 7202 invalid/mismatched FAT chain; 7203 entry not found; 7204 collision; 7205 insufficient space; 7206 protected/unsupported operation; 7207 cancelled; 7208 failed verification; 7209 limit exceeded; 720A directory not empty/unsupported multi-cluster deletion. Low numeric codes are BIOS SD errors (e.g. 0005 write-protected). If mutation locks or verification fails, stop and inspect a backup copy of the disk.
