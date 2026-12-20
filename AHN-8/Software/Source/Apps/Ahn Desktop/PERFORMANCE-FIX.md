# AHN Desktop v0.7.1 — redraw candidate

Replaces global repaint calls for open/close/minimize/maximize/raise/move with rectangle invalidation. It retains full redraw for global palette/theme changes and certain modal/menu operations. The underlying renderer still erases and repaints affected rectangles; true flicker-free rendering requires backbuffering or retained/window-layer rendering.

**Not compiled or emulator tested.** Overlay bank 118 may exceed 4096 bytes; if so, place `dirty_*` functions in an overlay with room and re-run the build.

Check overlapping windows, drag/resize, titlebar focus, taskbar, menus and modal dialogs; ensure uncovered areas restore correctly. Test on a copy of the SD image.
