# AHN-8 FPGA F.0.4.2.1 — tile graphics and hardware scrolling

Target: Sipeed Tang Nano 9K, GW1NR-LV9QN88PC6/I5, Gowin Education 1.9.11.03.
Development candidate based on verified F04.2.0a. RTL tests pass; actual
F04.2.1 Gowin synthesis/P&R and physical board validation are pending.
See PROJECT_CHECKPOINT_2026-12-19.md for the overall project progress/roadmap.

## Build in Gowin

1. Extract the complete archive to a separate directory; open
   AHN8_F04_2_1.gprj. Top module ahn8_tang9k_f04_top.
2. Keep the existing PSRAM IP and memory PLL files; no new IP generation,
   pin assignments, or timing constraints. Use the same timing-driven
   placement and hold correction settings as F04.2.0a.
3. Run synthesis, then place and route. Send complete impl reports.
4. Check 27 MHz system, 40.5 MHz PSRAM user, 81 MHz PSRAM PHY,
   25.2 MHz pixel and 126 MHz serial, ordinary setup/hold, removal and
   recovery. All eight carried-over max-delay CDC constraints need real
   paths and positive slack. If Gowin renames registers, resolve from the
   actual reports, not by deleting the constraints.
5. Check full-board logic/CLS utilization, BSRAM, and clock resources.
   F04.2.0a used 64% logic, 81% CLS, 17/26 BSRAM, 2/2 PLL and 8/8 LW.
   F04.2.1 actual resource utilization is not yet known. Vendor PSRAM
   recovery timing remains open and physical performance is unqualified.

## Implemented

- Existing 320x240 4bpp bitmap mode retained, doubled to 640x480 HDMI.
- Tile mode: 512 8x8 4bpp patterns, 64x64 map, 16 RGB444 palette banks,
  horizontal/vertical flips, 9-bit pixel scroll and wrap across 512x512.
  Control bit 0 enable; bit 1 selects bitmap instead of tile; sprites
  (control bit 2 and tile entry front-priority bit) are not rendered yet.
- Tile pattern storage at 0x9600..0xD5FF (32 bytes/tile). Map
  0xD600..0xF5FF, two little-endian bytes per entry:
  bits 8:0 pattern number, 12:9 palette bank, 13 H flip, 14 V flip,
  15 front priority (reserved for sprite compositor). Color zero is
  opaque for the background. VRAM physical base is PSRAM 0x010000.
  The existing MMIO map and palette registers are unchanged.
- Single reused dual-clock RGB444 scanline RAM and palette lookup.
  Each tile map burst supplies eight descriptors; each pattern burst
  yields the selected 32-bit row. The next fetch overlaps emitting the
  previous tile's pixels. A one-row pending register handles early
  completion. No persistent tile/pattern cache or additional frame RAM.
- Each tile-aligned row touches 40 patterns and five or six map bursts; unaligned
  scroll may touch 41 patterns and up to six map bursts. Reservation
  grants the VDP priority for the tile fetch sequence, including short
  address-generation gaps. Accepted CPU/debug commands finish normally;
  their next transactions run when tile reservation releases. This lowers
  available CPU throughput in tile mode. Reservation is masked during
  warm-reset quiesce so a CPU instruction can reach its boundary.
- Deadline remains 1600 system cycles; a missed logical line is entirely
  black, then normal scanout resumes when requests can be serviced.
  The nominal two-line period is about 1714 cycles at 27 MHz. VDP
  request completion and palette/line publication use existing CDC.

## Compatibility and known limitations

Control/scroll/palette shadow values latch at physical line 523
(~63.5 us before active frame, same as F04.2.0a), not emulator line 0.
Raster-event behavior itself is unchanged. Map/pattern bytes and palette
are sampled during the one-logical-line-ahead fetch, not atomically
at the emulator's compose edge; writes at this boundary may affect a
subset of that row. No persistent tile cache introduces multi-row staleness.
Existing palette write-through forwarding is unchanged. Sprite priority
and overflow, PIC, APU, SD, USB input transport, GPIO/expansion interfaces
and physical debugger are not implemented in the FPGA yet. Debug traffic
in these tests is via a simulated physical-memory client, not Studio
on a connected board. No BIOS/Studio/ISA/SDK/PCB change.

## Expected board demonstration

Default diagnostic ROM (VIDEO_DEMO=2) executes the original CPU/MMU/VDP
diagnostics then programs 256 palette entries, 16,384 pattern bytes
and 8,192 tile map bytes using the CPU's VDP MMIO. It selects tile
mode with scroll (509,507), exercising both horizontal and vertical wrap.
Pattern and palette design yields a multicolored test grid. It writes
success 0x2A to FF00 and keeps accessing RAM. This ROM is separate
from the frozen BIOS. Failure 0x15; BIST and diagnostic startup may
show a black screen until the full initialized scene is ready.
A simulated physical write of 0xA7 to 0x8008 causes the guest to write
scroll (0,0) through MMIO, write 0x2B to FF00 and resume normal traffic.
This is a test hook, not a physical debug interface. The old bitmap
diagnostic ROM remains selectable via VIDEO_DEMO=1.
See demo/tile-demo.asm, binary and listing; validation/tile_frame.png
and validation/tile_frame_aligned.png for verified logical images.

## Local validation

Verilator 5.x and C++20:
  bash tools/run_tile_tests.sh
  bash tools/run_bitmap_tests.sh
  bash tools/run_tests.sh
  bash tools/run_vdp_tests.sh
  bash tools/run_video_tests.sh
Tile tests verify every guest-written map and pattern byte, exact pixel
and TMDS alignment on a full scrolled frame, a runtime scroll update
with shadow-latch behavior on a full aligned frame, concurrent CPU and
simulated debug transactions, deadline failure/recovery, and warm reset
during tile reservation. Both frame images match the frozen Studio v2.3.1
VideoDevice byte for byte. Golden generator uses the unmodified
Ahn8.Core.dll (SHA256 in RESULTS.txt); pre-generated RGB files in sim/.
Regeneration:
  dotnet run --project sim/tile_golden_generator/Golden.csproj \
    -p:Ahn8Core=/absolute/path/Ahn8.Core.dll -- \
    /absolute/path/tile_golden.rgb /absolute/path/tile_golden_aligned.rgb
Nominal tile maximum: 1359/1600 cycles; with ten added PSRAM user-clock
read-delay cycles: 1462/1600, no dropped lines in either test. Independent
standalone Yosys mapping estimates more logic but no additional block RAM;
see validation/renderer_mapping_check.txt. Actual Gowin fit remains pending.
The PSRAM tests use a cycle-level user-port model, not an electrical model.
No actual F04.2.1 device bitstream or FPGA measurement is claimed.

## Next

Review the F04.2.1 Gowin result before implementing sprites. The nominal
tile fetch reserves much of each scanline; it is not acceptable to stack
sixteen extra sprite fetches on this assumption. First prove a bounded,
fairer fetch/composition budget and adequate slice headroom (or optimize
the memory/renderer/CPU logic), then add sprites, priority and overflow.
Physical PSRAM and video qualification still required.
