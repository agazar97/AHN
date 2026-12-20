# v0.8.2 damage engine
- 12 bounded packed-pixel-aligned rectangles, containment and equal-span merging, full-screen fallback on queue overflow.
- Flush after input polling; no idle flush dispatch. Initial screen flushed before enabling video.
- Skip lower layers when an opaque window covers the entire damage region; interior damage skips window chrome.
- Menu/dialog and drag-outline changes invalidate bounded regions; direct disk edit strip retained with popup guard.
- Disk scrolling invalidates the list window when the viewport changes even if the selected row index stays fixed.
- Counters damage_passes, damage_regions, damage_full are internal symbols, not a visible diagnostic panel.
- No general rectangle subtraction or double buffering. Partial overlaps can still repaint multiple layers.
- Requires Studio 2.4.0-alpha.1, 256 banks. Target compilation and runtime not verified.
