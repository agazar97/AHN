# AHN-8 Studio 2.3.1 — System Software Upgrade

## Getting started
Install or extract Studio 2.3.1. Open **Disk Images** and choose **Copy demo shell** or **New empty shell**. Save copy, choose writable mount if you want to edit files, then **Boot saved image** / Run. The new empty shell includes the native editor. For existing AHN-8 FAT32 images: open a private snapshot, choose **Upgrade system**, confirm replacement of root EDITOR.A8X, and save a new copy. This updates the raw boot shell and font while retaining user files, directory structure, MBR, and sector 63. Keep backups. Do not mount writable while editing the same image on the host.

## Shell
- Color-coded HELP with clear categories and per-command help for CD, MKDIR, RMDIR and EDIT.
- DIR [PATH], CD absolute/relative path, CD .., PWD. Up to eight directory levels.
- MKDIR NAME, RMDIR NAME (empty only); short names (ASCII 8.3, letters/digits/_/-).
- WRITE, REN, DEL, TYPE, EDIT and RUN operate in the current folder. COPY SRC DST supports relative/absolute paths, up to 4096 bytes; TYPE previews up to 512 bytes. DEL supports normal files up to 16 KiB; the editor/program loader can load larger A8X packages within program RAM. REN is for writable files; directory rename is available in the host manager. No recursive deletion, long-name mutation or general cross-directory move.
- KEY US / ES / HU sets keyboard layout for the shell and passes the layout to the editor. Returning from a native app reboots the shell (root, default US layout), as before.

## Native text editor
Open from any folder with EDIT FILENAME.TXT. It supports a 16 KiB document in banks 8–11, and a one-step undo/redo snapshot in banks 12–15. The clipboard is 512 bytes. Input and text display use AHN-8/23 native encoding, not UTF-8. LF line endings are written; CRLF is normalized on open. Binary control bytes are rejected. Tabs are accepted and displayed as spaces.
- F1 help, F2 / Ctrl-S save, F3 next search, Esc exit (second Esc discards unsaved changes).
- Arrow keys, Home/End, Page Up/Down, Shift+navigation select, Ctrl+A select all.
- Ctrl+C/X/V copy/cut/paste, Ctrl+Z/Y one-step undo/redo.
- Ctrl+F find, Ctrl+H find and replace one match, Insert toggle overwrite, Ctrl+W toggle fixed-column wrapping.
- Ctrl+N new, Ctrl+O open in current directory (save first if modified), Ctrl+R save as new name (does not overwrite existing files). File-name input uses 8.3 short names. The editor displays line/column and byte length; wrapped mode reports visual row/column.
- No syntax highlighting, recursive file picker, multilevel undo stack, or global replace in this release. Very large documents may redraw/snapshot slowly at 4 MHz. Wrapping is fixed-column, not word-aware.

## BIOS and SDK
BIOS ABI 1.2 keeps all sixteen existing jump table addresses (0xF88–0xFB5). The 4 KiB resident ROM retains its uppercase recovery font, then optionally loads the AHN-8/23 font after successful boot validation and on text reset. Sector 58 holds A8F1 + little-endian 16-bit additive checksum; sectors 59–62 hold 2048 packed glyph bytes, expanded in VRAM by guest firmware. Missing/corrupt font falls back to the basic ROM glyphs. Sector 63 remains available for Studio's one-shot marker. Text write preserves native printable bytes when the font is ready. Old raw A8B1 and FAT32 media remain bootable with recovery text until upgraded. Existing SDK console retains its embedded font fallback, as before. No CPU/ISA/FPGA memory-map changes.
- New SDK ahn8_fs_create_at, replace_at, rename_at, remove_at, mkdir_at, rmdir_at; first argument is the low cluster of a validated directory (root=2). Zero means success, AHN8_FS_NOT_EMPTY rejects nonempty deletion.
- Bank-staged create_banked_at/replace_banked_at use banks 8–11 up to 16 KiB. Existing legacy root-only 4 KiB APIs retain their limits. Existing general reader and stream APIs remain available.
- Native bundled shell/editor link examples/system-fs.c, a compact reader for the generated FAT32 layout, allocation clusters 2..4095 and files below 64 KiB. Native mutators are limited to that allocation pool; the host manager may read/write larger regular files and images in the generated geometry. FATs mirrored; data before file entry on create/replace, entry before FAT release on deletion. Not journaled; never remove power during writes and back up media.

## Studio
Disk Image Manager shows folder path and contents, Open folder / double-click, Up, New folder, empty-folder Delete, directory Rename, Import/Export, Build & add A8X in current folder, and Upgrade system. Save copy preserves the original image. Previous build targets, audio defaults, compiler, emulator and SDK remain. Installer is unsigned. Windows launch/install/audio and physical FPGA acceptance must be performed separately.
