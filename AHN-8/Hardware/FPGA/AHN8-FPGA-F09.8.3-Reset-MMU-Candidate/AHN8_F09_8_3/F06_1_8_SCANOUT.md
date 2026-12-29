# AHN-8 F06.1.8 — shared video scanout buffer

Open AHN8_F06_1_8.gprj and run synthesis and place & route with the F06.1.7 settings. Retain the previous project for comparison. Only rtl/ahn8_vdp_bitmap_scanout.v changed in the active synthesis list. The board top, audio/sprite demo, CPU, timers, memory interface, pins and timing constraints are unchanged.

## Changes

- One 128-bit response register holds either a tile map block or bitmap data. A separate 32-bit pattern row remains stable while rendering a sprite or tile. This replaces two 128-bit registers and removes the bitmap shift on every pixel. Only accepted responses and pattern loads supply consumed data, so these buffers need no reset.
- Both modes use the same 16-bit word selector. Bitmap pixels select a word with pixel index bits 4 through 2, then use nibble order 1, 0, 3, 2. Bits 4 through 0 also identify the last pixel of each 32-pixel burst.
- One 12-bit block address replaces two byte addresses. Bitmap rows start at ten blocks per line. Tile rows start at D600 hex plus 128 bytes per wrapped world tile row. The three block-column bits wrap within that row.
- Sprite painting and background clearing share the delayed overlay read address. The priority rules, two line buffers, publication handshake and 1600-clock deadline are unchanged.

Declared storage falls by 130 bits (96 data, 20 address, 5 pixel counter and 9 overlay address). Constant bits may already have been optimized away. Actual register, LUT and slice changes require Gowin. The new selector can affect timing. Idle bus values and unused palette and pattern addresses may differ. Only compare requests and reads when consumed.

## Validation

From the project directory with Verilator 5.054 and C++20 run these commands.

- bash tools/run_scanout18.sh
- bash tools/run_bitmap_tests.sh
- bash tools/run_tile_tests.sh
- bash tools/run_audio_tests.sh

The direct test runs the prior renderer and candidate side by side. It covers every horizontal scroll offset and all logical lines across four mode combinations, randomized OAM, flips, clipping, priority, overflow, stalled transactions and error, timeout and disable recovery. It checks state, counters, requests, overlay operations, consumed palette and pattern addresses, line write addresses and publication. Separate full-frame tests check actual RGB and TMDS output with the simulated memory interface. See validation/F0618 for this revision. Earlier milestone logs are historical.

Vendor-stub top lint retains the existing MMU width and timer case warnings. No vendor build or board qualification is included.

## Routing review

Compare scanout against 694 LUTs, 497 registers, 60 ALUs and 2 BSRAM blocks. Check for changes to line and overlay RAM inference and paths from burst through the word selector to pattern and palette logic. Compare total logic 7359, CLS 4010, registers 3375, BSRAM 24 and DSP 1.5. Prior system Fmax was 28.821 MHz, serial Fmax 137.479 MHz, ordinary setup +0.663 ns and hold +0.479 ns. PSRAM reset recovery remains open at a baseline of -1.459 ns.
