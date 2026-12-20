# AHN Desktop v0.8.2.1 candidate
Native graphical desktop for AHN-8 Studio 2.4.0-alpha.1 and BIOS ABI 1.3. Build target Application, optimization Os. The executable is an A8X2 banked application, not a PC program.

## Run
1. Open AHN-8 Studio 2.4.0-alpha.1 and mount a bootable FAT32 SD image containing AHNDESK.A8X (import the built executable with Disk Image Manager).
2. Boot the emulated computer using its existing boot ROM. At the A8: shell prompt enter `RUN AHNDESK.A8X`.
3. Escape exits the desktop when there is no menu, dialog, edit or move/resize operation active. The A8X launcher returns to the shell via reboot.
4. To build from source, open desktop.a8proj, choose Application and Os, then build. All C, header and ASM files are in the project root. Alternatively run `python build_project.py` followed by `ahn8 build --app -Os --artifacts desktop.a8proj -o AHNDESK.A8X`.

## Controls
- Arrow keys move the sprite pointer by four pixels; Enter clicks. Gamepad D-pad moves the pointer; A clicks. No native USB mouse reports exist in this Studio version.
- F1 opens the AHN menu; 1 GUI demo, 2 Disk, 3 About, 4 Exit.
- F2 opens Window menu; 1 Move, 2 Resize, 3 Minimize, 4 Maximize/restore, 5 Close. For move/resize, use arrows to adjust the outline, Enter to commit, Escape to cancel.
- F3 opens Help; 1 About, 2 keyboard help.
- Click a visible window to raise it. Click its title bar to begin move, - to minimize, + to maximize/restore, x to close; click the lower-right grip for resize. Click the task strip to restore a minimized window.
- Within GUI demonstration, Tab selects the next widget; Space activates it. Name accepts up to 15 printable ASCII characters after activation; Backspace deletes, Enter commits, Tab advances. When volume or scroll is selected, [ and ] decrease/increase the value. Click along the slider track to set it.
- Message opens a modal dialog; Enter/Escape or pointer click OK dismisses. Apply confirms session settings; settings are not persisted.
- Disk browses FAT32 folders and files using a seven-row cache. Arrows select and scroll, Enter opens a folder or launches an A8X application, Backspace goes up, R refreshes. Clicking a row opens it. File actions are listed below.

## Reusable framework
`gui.h` declares the resident drawing API and the window manager interface. `render.c` provides palette setup and pointer control. Overlay banks 117 and 119 provide clip rectangles, packed 4bpp fill, bevel/frame and slider rendering. Text drawing and controls accepting string pointers stay resident because callers can pass literals stored in an overlay bank. `span.asm` streams packed scanline bytes through the real VDP data register using the native C ABI. Coordinates and widths must be even in X for byte-aligned renderer writes; Y can be arbitrary. The renderer clips to screen and damage rectangle. Label strings are ASCII, using the SDK's DejaVu-derived font subset (license included). Clip and drawing routines use foreground VDP access; do not call from interrupt handlers.

The compositor reconstructs a damaged rectangle in desktop, back-to-front visible windows, popup, outline order. `invalidate_control` requests damage for GUI demo widget rows; window reorder and size changes currently use full redraw. Hardware sprite 0 is used for cursor, independently of bitmap. Window manager has 8 slots and z-order array; this version presents four unique window kinds and four task strip entries. Window contents and focus model are application-specific, not yet a general retained widget object tree. All demo state is resident. Application actions are handled by IDs, not overlay-resident pointers.

### Modules and banking

See OVERLAY-FIX.md for the current allocation. Cross-bank calls use linker-generated resident trampolines. String-consuming drawing functions remain resident.

## Scope of this foundation
No physical mouse report endpoint, independent applications, file explorer, multitasking, persistence, runtime-loaded widgets, complete text editing, actual scrolling document viewport, or on-FPGA validation yet. Scroll demo displays selected item offset only. Four unique windows can coexist; eight slots are reserved for later extension. Large redraws still have visible latency on the 4 MHz emulated CPU; routine widget/menu redraws are smaller. Captured frames and test assertions are emulator results, not hardware measurements.

## Historical build (v0.7.0 only)
Built with the unmodified AHN-8 Studio v2.3.2 compiler source using `--app -Os`. The final emulator run boots the A8X2 file, opens the Disk window, creates `TEST`, and deletes it on a writable disposable FAT32 image. See VALIDATION.md for measurements. The compact desktop keyboard decoder currently follows US physical key positions; Spanish and Hungarian keyboard layout selection is not included in this release.

## v0.7.0 combined Explorer update (source candidate)
The directory view now pages through a directory with seven cached rows. The selected file's low 16-bit size appears in hexadecimal along with its hexadecimal one-based position; D marks directories. Arrow keys page across the entire directory. This is intentionally a small cache rather than an unbounded allocation.

Disk shortcuts: N creates a folder; F2 renames the selected entry; D then Y deletes it (N or Escape cancels). C marks a file to copy, X marks a file to move, navigate to the destination folder, and P pastes. Short names only (8.3, letters/digits/underscore/hyphen). Copy/move are limited to files of at most 512 bytes; paste refuses an existing destination name. Moving is copy then remove: if removing the original fails, the new copy is retained and an error is shown. Deleting a nonempty directory is rejected by the SDK. No overwrite or silent merge occurs. Reopen or refresh the disk window after recovering from an error.

IMPORTANT: SDK writes require its generated AHN-8 FAT32 disk profile. Other FAT32 media may be browsable but return 010A on mutation. The release build and the create/delete flow were emulator validated. Copy, move, rename, and pagination still need dedicated interaction tests before relying on them for important files.

The 512-byte copy limit keeps the implementation within ROM and RAM. Larger file copying requires a bank-staged streaming writer; this application does not implement one yet. Folder rename is unsupported by the SDK write profile.
