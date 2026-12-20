# AHN-8 FPGA F.0.4.2.0a — bitmap palette RAM hotfix

Target: Sipeed Tang Nano 9K, GW1NR-LV9QN88PC6/I5, Gowin Education 1.9.11.03.
**Development candidate: RTL simulation and regressions pass. Gowin synthesis,
place-and-route, timing closure and physical validation are pending.**

## F04.2.0a compatibility hotfix

The user-provided F04.2.0 Gowin synthesis succeeded and extracted both
palettes and line RAM, but netlist processing failed with PA2122:
DPB WRITE_MODE0=10 (read-before-write) on palette_low and palette_high.
The new RTL makes the CPU RAM ports hold the read output on writes
(normal/no-change mode), and suppresses conflicting renderer reads while
forwarding the new written byte synchronously. When reading the other
half of that RGB444 entry it reads memory normally. Neither CPU-visible
MMIO read semantics nor the renderer's one-system-clock lookup latency
change. The previous color is no longer returned for the written half
on a coincident CPU write / renderer lookup.
The bitmap renderer loop variable is declared at module scope to
remove the Verilog-2001-mode EX3261 warning.

Only two RTL files change: `rtl/ahn8_vdp_mmio.v` and
`rtl/ahn8_vdp_bitmap_scanout.v`. Existing project users can replace
these two files and do a fresh synthesis/P&R, or use this whole project
in a separate folder. No generated vendor IP or constraints changed.
Do not hand-edit a synthesized netlist. Check actual Gowin palette
WRITE_MODE0 parameters and active CDC constraints in the new build.
The local independent Yosys Gowin-family mapping selected mode 00 on
both write ports (see validation/palette_mapping_check.txt); this is
not a substitute for GowinSynthesis or the actual device P&R.

This is the first step of F04.2. The FPGA now renders guest-written VRAM
rather than the F04.0 fixed test pattern. The second step, F04.2.1, will
add tile-based rendering and scroll after validating this baseline.

## Build in Gowin

1. Extract the entire archive to a new folder. Open `AHN8_F04_2_0a.gprj`.
2. Top module: `ahn8_tang9k_f04_top`. The two included user-generated
   memory IP files, video PLL, pin assignments and TMDS serializer are reused.
   Do not generate any new IP or change the device.
3. Keep the same timing-driven placement and hold-correction settings as
   the successful F04.1 build. Run synthesis, then place and route.
4. Send the synthesis / P&R logs, the resource report and timing report
   (ideally the entire impl directory). Check all eight scoped CDC constraints
   in `constraints/tang9k_f042.sdc`: the six validated F04.1 bounds plus
   two new completed-line publication bounds. Gowin can rename or optimize
   registers; if TA2003 occurs, send the synthesized netlist and log for
   resolving the exact names rather than deleting the bounds.
5. Check clock timing: 27 MHz system, 40.5 MHz PSRAM user, 81 MHz PSRAM
   PHY, 25.2 MHz pixel and 126 MHz serializer. Check RAM inference
   (especially split palette and dual-clock line RAM), logic/CLS resources,
   setup/hold/recovery/removal and bitstream generation. The previous
   vendor PSRAM recovery failures are an explicitly open item.

Do not use as a production bitstream on the basis of simulation alone.

## Hardware architecture

- 320 x 240 logical pixels, 4 bits per pixel, 16 colors from one of
  16 banks of the 256-entry RGB444 palette. First pixel of each byte is
  the high nibble. 160 bytes per logical row; 38,400 bytes in the framebuffer
  at VRAM offsets 0000..95FF (physical PSRAM 010000..0195FF).
- 640 x 480 active video at 25.2 MHz, 800 x 525 total timing; each logical
  pixel is duplicated horizontally and vertically. RGB444 is expanded
  to RGB888 by replicating each channel nibble. HDMI connector carries
  the inherited DVI-compatible TMDS output (no HDMI audio in this stage).
- The bitmap renderer reads ten 16-byte aligned bursts per logical line,
  looks up colors and writes a pair of line buffers. One 1024 x 12 dual-clock
  RAM has two 512-entry banks (320 used entries each). The display reads
  one bank while the renderer writes the other. A bundled-data toggle
  publishes the completed line tag after its final RAM write. Pixel
  domain accepts only a matching tag at the next logical row boundary.
  Missing rows are black, not torn or partly updated.
- Normal round-robin CPU/VDP/debug arbitration; deadline urgency is asserted
  on a pending VDP read after 800 system cycles. Deadline is 1,600 system
  cycles; at the nominal clock ratio two physical lines give approximately
  1,714 system cycles before the next logical row. The 114-cycle reserve
  covers CDC, scheduling and readiness margins; physical timing still
  needs validation. An already accepted transaction is not preempted.
  Cancellation drains outstanding reads, so a response cannot be mistaken
  for a new job's data.
- Split 256x8 / 256x4 synchronous palette memories provide simultaneous
  CPU access and RGB lookup. Existing MMIO addresses, increment and
  write masks retained, as are cold clear and warm-reset palette retention.
- No changes to the frozen CPU ISA, Studio, assembler, BIOS or PCB.

## Frame timing and compatibility

The normal 27 MHz board clock drives CPU/system control; the guest CPU's
slot cadence is unchanged. F04.2.0 latches frame controls at physical
line 523 instead of line 0, approximately 63.5 us before active scanout,
to prepare row zero in blanking. The guest-visible VBlank, line status,
raster compare and IRQ logic retain their existing timing. The default
standalone VDP parameter keeps line-0 latching for prior golden tests.

Rows 1..239 are prepared one logical line ahead. VRAM and palette values
are sampled during the fetch and lookup operations, rather than as an
atomic emulator-style scanline snapshot; writes during prefetch may affect
a subset of pixels in that row. A palette write coincident with lookup forwards the new written byte
while the unchanged byte is read normally; physical RAM inference and
collision avoidance still need Gowin qualification.
An already published row can stay visible briefly across guest reset.
The new hardware render mode is active only with control bits 1:0 equal
to 11 (display enabled and bitmap selected); disabled/tile modes show
black. Bitmap does not use scroll, matching the emulator. No tile renderer,
sprite compositor, sprite overflow source or PIC delivery is implemented
yet. Physical debug transport is not yet attached; the concurrent debug
client is exercised in simulation only.

See `baseline/F04_1_README.md` for the inherited MMIO map and the rest of
the frozen VRAM layout. Existing CPU/PSRAM diagnostic and full cold BIST
remain in place.

## Expected initial hardware demo

With a working PSRAM interface the diagnostic ROM executes its old CPU,
MMU and VDP checks, then uses ordinary AHN-8 instructions and VDP MMIO
to program eight palette colors and write the entire framebuffer.
The result is eight vertical bars: white, yellow, cyan, green, magenta,
red, blue and orange. There are two exceptional pixels at the top-left
because address 0000 is restored to the original diagnostic value 3D.
The guest then enables bitmap display, writes diagnostic success 2A to
FF00 (active-low board LEDs), and continually accesses external RAM
while scanout operates. Failure code 15 retains its prior meaning.
The monitor may initially show black during the full PSRAM BIST and
CPU initialization of the framebuffer.

See `demo/video-demo.asm`, assembled binary and listing, and
`validation/bitmap_frame.png` (simulation-verified logical pixel image,
not a physical monitor photograph).

## Validation

Run at the extracted project root with Verilator 5.x and C++20:
- `bash tools/run_bitmap_tests.sh`: integrated CPU/MMU/VDP/arbiter/CDC/
  PSRAM user-port model/HDMI raster. Validates all 38,400 VRAM bytes,
  a complete 420,000-period frame and three TMDS lanes, with concurrent
  CPU and debugger traffic. Maximum observed render cycles 1,016/1,600;
  forced timeout displays an entirely black logical line and recovers
  at the next row. Not an electrical or post-route simulation.
- `bash tools/run_tests.sh`: full 8 MiB PSRAM engine BIST, masked-write
  and fault cases, four clock schedules of CPU/MMU/VRAM integration.
- `bash tools/run_vdp_tests.sh`: frozen Studio v2.3.1 golden MMIO,
  directed raster/IRQ and reset/restart across three clock schedules.
- `bash tools/run_video_tests.sh`: legacy test pattern timing / TMDS
  code, disparity and control-token verification.
- `validation/top_lint.log`: full board syntax/port elaboration against
  port-only vendor stubs, not a physical simulation. No stubs in the
  Gowin project.

All above tests were rerun and passed locally after the hotfix. A new
256-entry directed palette collision/forwarding test also passed. Detailed results in `validation/RESULTS.txt`.

## Next stages

The F04.1 local Gowin build passed synthesis/P&R/bitstream generation;
58% logic, 75% CLS, 14/26 BSRAM; CPU/system Fmax 32.162 MHz.
F04.2.0 adds two logical line banks and palette lookup memory. Whether
the expected modest extra BRAM usage and logic fit is a Gowin build gate.
The F04.1 vendor PHY recovery timing issue remains unresolved.

F04.2.1: tile and scroll scanout. A worst-case scrolled row can touch 41
different tile pattern rows plus tile-map fetches. Roughly 47 burst accesses
with the observed 27-cycle worst accepted-response latency would already
consume ~1,269 cycles, before pixel lookup, scheduling and arbitration
overhead; adding 320 pixel cycles leaves essentially no margin.
This is a budget estimate, not a measured tile time. Implement optimized
map/pattern buffering or a more efficient fetch pipeline and validate
adversarial tiles under CPU contention before enabling the mode.

F04.3: sprite priority/overflow, write-coherency tests and emulator golden
frames. F04.4: hardware video, reset and timing qualification.
