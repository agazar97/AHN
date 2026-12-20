# AHN-8 FPGA F04.3 — sprites and graphics bandwidth optimization

Target: Sipeed Tang Nano 9K, GW1NR-LV9QN88PC6/I5, Gowin Education 1.9.11.03.
Development candidate based on successful F04.2.1 Gowin build.
See validation/RESULTS.txt for current simulation results, and
PROJECT_CHECKPOINT_2026-12-19.md for the project-wide status.

## Build
Extract into a separate directory; open AHN8_F04_3.gprj. Top:
ahn8_tang9k_f04_top. Run Gowin synthesis and P&R, then send all impl reports.
No new PLL, PHY IP, constraint changes or motherboard changes are required.
Retain existing timing-driven placement and hold correction settings.
Verify ordinary timing, all eight CDC max-delay paths, and vendor recovery
violations (still unresolved on F04.2.1). Check fit, inferred primitive
write modes and actual BSRAM count before using a new bitstream on hardware.
F04.3 actual Gowin fit and physical validation are pending.

## Complete sprite compositor
- Guest OAM remains 512 bytes at VRAM F600..F7FF, 64 descriptors of 8 bytes.
  Bytes 0..1 signed LE X, 2..3 signed LE Y, 4..5 LE pattern/attributes,
  6 control (bit0 enable, bit1 16x16), 7 reserved.
- 8x8 or 16x16 patterns; 16x16 aligns pattern index to a group of four.
  Pattern word bits 8:0 index, 12:9 palette bank, 13 H flip,
  14 V flip, 15 sprite high priority (tile front priority).
- First 16 enabled vertically overlapping entries selected in ascending table
  order, even when clipped horizontally. 17th sets overflow. Transparent
  color index 0; signed clipping, no coordinate wrap.
- Ascending sprite paint with overlay validity/high/palette tag. First
  nonzero index wins within each priority; high replaces low. Tile front
  nonzero pixels mask low sprites, high sprites overlay both. Bitmap
  background has no front priority. All 16 palette banks supported.
- Overflow pending bit 2 and its enable/W1C semantics implemented; event
  is issued at corresponding active raster line (from prefetched selection).
  PIC/CPU interrupt delivery remains a later milestone.
- Whole logical line is prefetched and published after final RGB write;
  deadline miss is black, no partial data, then recover.
- Existing scroll, tile/bitmap modes, palette, TMDS and physical raster
  unchanged. Frame shadows latch line 523. Live VRAM/attributes are sampled
  during prefetch, not atomically at the emulator's compose edge.

## Bandwidth and resource design
Full PSRAM pattern and OAM backing stays authoritative. New local synchronous
write-through mirror ahn8_vdp_local keeps 16 KiB patterns (four 4096x8 byte
banks, eight BSRAM expected) and 512-byte OAM (one BSRAM expected).
Every successful accepted physical CPU/debug PSRAM byte write updates the
mirror, including byte writes via any physical address route; no reflection
of failed requests. Explicit cold clear before guest release and retention
across drained warm reset. Same-address reads forward the written byte.
Map and bitmap pixels still use PSRAM. Sprite overlay consumes one BSRAM
(512x10) and is cleared as background pixels are consumed; explicit
clear after canceled/faulted line and cold startup. Palette and video
line RAM unchanged; share pattern shift register and palette pixel pipeline.
Sprite selection and painting use local memory, allowing CPU/debug PSRAM
traffic during this phase. Background bursts are reserved for bounded
line service. Typical tile-only fetch count drops from 45-47 to 5-6
PSRAM bursts per line.

To free block RAM, board PROGRAM_PAGES=2 instead of 4. Resident fast program
RAM now 8 KiB (logical 1000..2FFF); remaining program pages 3000..7FFF
backed by external PSRAM, preserving guest-visible addresses and capacity.
This is a performance tradeoff for upper program RAM, not an ISA change.
Independent mapping expected +10 BSRAM for mirrors/overlay, -4 for program
RAM; from 17 to estimated 23/26. Actual Gowin mapping can differ; remaining
logic and BRAM are tight. No new clock resources used.

## Board demo
VIDEO_DEMO=3 is default. Guest ROM executes CPU/MMU/VDP diagnostics, fills
bitmap, palette, all tile patterns and map, all 64 sprite descriptors,
enables tile/sprite mode and verifies overflow pending/W1C via MMIO.
Success LED 2A; fail 15. Scrolled tile background shows clips, flips,
transparent pixels, both priorities, overflow and 16 full-size sprites
late in table. Debug write A7 to physical 8008 requests scroll 0,0
(result 2B); B7 requests bitmap+sprites (2C). Debug clients in tests are
simulated; no connected physical debugger exists yet. Old bitmap and tile
ROMs selectable via VIDEO_DEMO=1/2, but no software SDK or BIOS changes.

## Reproduce simulation
Build tools: Verilator 5.x and C++20. Run tools/run_sprite_tests.sh,
tools/run_local_vram_tests.sh, tools/run_tile_tests.sh,
tools/run_bitmap_tests.sh, tools/run_vdp_tests.sh, tools/run_tests.sh,
tools/run_video_tests.sh from bash. Sprite and tile scripts run nominal,
+3 and +10 memory user-clock read delay. The PSRAM model is cycle-level,
not an electrical PHY model. Golden frame files generated from exact
Studio v2.3.1 released Ahn8.Core.dll with:
  dotnet run --project sim/sprite_golden_generator/Golden.csproj \
    -p:Ahn8Core=/absolute/path/Ahn8.Core.dll -- demo/sprite-oam.bin \
    sim/sprite_golden.rgb sim/sprite_golden_aligned.rgb sim/sprite_golden_bitmap.rgb
Pre-generated golden data and images included, no external SDK needed for
normal Gowin synthesis. Assembly ROM is pre-generated. No new user IP.
