# AHN Desktop 0.7.2 — direct widget painting, phase 1

This is a source candidate, not a fully validated renderer replacement.

Changes:
- Disk Manager filename typing now draws its opaque input strip directly to VRAM. It no longer calls `repaint()` for each key.
- Opening rename/new-folder and marking a file also update the status/editor strip directly.
- Up/down at the selection boundaries no longer causes a full window repaint.
- `desktop.a8proj` embeds the updated sources.

Remaining limitations:
- Selecting another row still calls the clipped compositor; it redraws window contents within the two row rectangles.
- Opening, closing, resizing and changing directory still repaint larger regions.
- No framebuffer/page flip or VBlank support was established; do not claim tear-free display.
- Existing compositor still redraws the entire scene for its repaint regions. A full retained renderer is a larger architectural change.
- Not compiled or emulator-tested in this environment. Verify overlay capacity and ROM fit in Studio.
