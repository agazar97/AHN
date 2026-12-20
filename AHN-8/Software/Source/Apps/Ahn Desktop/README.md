# AHN Desktop v0.3.0
Native graphical desktop for AHN-8 Studio 2.3.2 and BIOS ABI 1.3. Build target Application, optimization Os. The executable is an A8X2 banked application, not a PC program.

## Run
1. Open AHN-8 Studio 2.3.2 and mount AHN-Desktop-Demo-v0.3.0.img as the virtual SD card (or import AHNDESK.A8X into an existing bootable disk with Disk Image Manager).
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
- Disk is a placeholder for the future GUI file browser. Use AHN Commander for actual file management.

## Reusable framework
`gui.h` declares the resident drawing API and the window manager interface. `render.c` provides palette setup, clip rectangles, packed 4bpp fill, bevel/frame, opaque 6x8 label, button, checkbox/radio and slider rendering. `span.asm` streams packed scanline bytes through the real VDP data register using the native C ABI. Coordinates and widths must be even in X for byte-aligned renderer writes; Y can be arbitrary. The renderer clips to screen and damage rectangle. Label strings are ASCII, using the SDK's DejaVu-derived font subset (license included). Clip and drawing routines use foreground VDP access; do not call from interrupt handlers.

The compositor reconstructs a damaged rectangle in desktop, back-to-front visible windows, popup, outline order. `invalidate_control` requests damage for GUI demo widget rows; window reorder and size changes currently use full redraw. Hardware sprite 0 is used for cursor, independently of bitmap. Window manager has 8 slots and z-order array; this version presents four unique window kinds and four task strip entries. Window contents and focus model are application-specific, not yet a general retained widget object tree. All demo state is resident. Application actions are handled by IDs, not overlay-resident pointers.

### Modules and banking
- main.c resident: window state, compositor, event loop, focus invalidation
- render.c / span.asm / font.c resident: reusable graphics
- ovl1_content.c bank 112: window content
- ovl2_shell.c bank 113: desktop background, menu and modal painting
- ovl3_input.c bank 114: move/resize and widget actions
- ovl4_click.c bank 115: pointer hit testing / menu dispatch
- ovl5_keys.c bank 116: keyboard event routing
- Calls crossing a bank use linker-generated resident trampolines. No manual bank switching; never pass overlay-local literal pointers into a different overlay, as that bank is displaced. Resident label routines can consume literals from the calling overlay synchronously.

## Scope of this foundation
No physical mouse report endpoint, independent applications, file explorer, multitasking, persistence, runtime-loaded widgets, complete text editing, actual scrolling document viewport, or on-FPGA validation yet. Scroll demo displays selected item offset only. Four unique windows can coexist; eight slots are reserved for later extension. Large redraws still have visible latency on the 4 MHz emulated CPU; routine widget/menu redraws are smaller. Captured frames and test assertions are emulator results, not hardware measurements.
