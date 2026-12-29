# AHN-8 FPGA F.0.4.1 — VDP MMIO, palette and PSRAM VRAM
Target: Sipeed Tang Nano 9K, GW1NR-LV9QN88PC6/I5, Gowin Education 1.9.11.03.
**Development candidate. RTL tests passed; Gowin build and physical verification pending.**

## Build the project
1. Open `AHN8_F04_1.gprj` in a fresh extracted directory. The top module is
   `ahn8_tang9k_f04_top` (same module name as F04.0).
2. Keep the included generated PSRAM and memory PLL IP. No new IP wizard work.
   The video PLL and CLKDIV, pinout and video encoder/serializer implementation
   are unchanged from the successful F04.0 Gowin build.
3. Use GowinSynthesis, with timing-driven placement and hold correction enabled
   as before. Run synthesis, then place and route.
4. Send impl/gwsynthesis and impl/pnr (logs, timing and resource reports).
   In particular inspect the three previous mailbox bounds and three new raster
   CDC bounds in tang9k_f041.sdc. All must be active and have actual reported
   paths; wildcard names may need adjustment to the actual Gowin netlist.
   No blanket async group or vendor reset waiver has been introduced.
5. Check system clock >= 27 MHz, PSRAM user >= 40.5 MHz, pixel >= 25.2 MHz
   and serializer >= 126 MHz, setup/hold/recovery/removal, resource budgets,
   and BSRAM inference for palette memory. The old vendor PHY recovery
   violation remains an open issue until a vendor-supported resolution.
   Do not assume the registered-reset optimization has improved post-route
   timing until the actual report confirms it.

## Hardware changes
- CPU addresses F100–F1FF now decode to the frozen AHN-VDP MMIO interface.
- VRAM DATA transactions use the existing CPU external-memory request path;
  the pointer is translated to PSRAM 0x010000–0x01FFFF (64 KiB).
  CPU reads and writes reuse the existing 16-byte burst engine, byte masks,
  and coherent one-line cache. The address counter advances once at CPU
  commit on both reads and writes, including wraparound. A backend failure
  prevents CPU commit; external writes occur at backend completion, as
  with other MMU RAM transfers. Scanout concurrency and precise write/line
  visibility are to be qualified in F04.2/F04.3.
- Palette: synchronous 512x8 byte RAM (256 RGB444 entries), auto-increment and
  high-byte nibble mask. Cold start sweeps all 512 bytes, rather than resetting
  the array in a loop; CPU readiness waits for palette, program RAM and
  PSRAM initialization. Warm reset retains palette and physical VRAM, resets
  pointers/controls/pending/enables. PSRAM BIST clears the entire physical RAM.
- Shadow control, scroll and bitmap palette bank plus frame-boundary active
  latch behavior implemented in the register module. Active outputs are
  currently unused by the renderer and can be optimized out in synthesis.
- Real raster line notifications from existing HDMI timing: held 10-bit line
  snapshot, source toggle, two-flop synchronization plus a settling cycle.
  VBlank/scanline readback, compare event, W1C pending, interrupt enable and
  IRQ output implemented. IRQ output is not yet connected to a PIC/CPU
  interrupt path, and sprite overflow remains inactive until sprite rendering.
  A simultaneous raster event and W1C keeps the new event. Hardware raster
  runs continuously (including guest reset); a reset guest sees line zero
  until the next delivered line, not an emulator-style restart of HDMI.
  On video lock loss line status may remain stale until link restarts.
- Register CPU-reset distribution (one system-edge assertion/release delay)
  and register POR release, retaining immediate MMU bus gating on fault/reset.
  This targets the F04.0 POR/MMU/CPU combinational timing path without
  changing the CPU clock or core ISA. Gowin optimization not yet measured.
- Extend the original boot diagnostic with 51 VDP register/data checks;
  LED code 0x2A still means CPU/memory/VDP diagnostic pass, 0x15 failure.
  Existing full 8MiB PSRAM BIST and prior CPU/memory checks are retained.

## MMIO map (F100 base)
| Offset | Function | Reset / mask |
|---|---|---|
| 00 | Control, shadow | 0 / 0x07 |
| 01 | VBlank flag | read-only bit 0 |
| 02 | IRQ pending | W1C bits 0–2 (sprite overflow reserved) |
| 03 | IRQ enable | 0 / 0x07 |
| 04–05 | VRAM pointer | 0, little endian |
| 06 | VRAM byte data | PSRAM, increment on read/write commit |
| 07 | Increment selector | 1; codes 0,1,2,3,4 → 0,1,2,128,160; others → 0 |
| 08–09 | Scroll X | 0, 9 bits |
| 0A–0B | Scroll Y | 0, 9 bits |
| 0C | Bitmap palette bank | 0 / 0x0F |
| 0D | Logical scanline | 0–239; 0xFF in VBlank |
| 0E | Raster compare | 0xFF |
| 10–11 | Palette pointer | 0, 9 bits |
| 12 | Palette byte data | wraps at 512, odd byte masked 0x0F |
| others | Reserved | 0xFF read, writes ignored |

VRAM layout remains 38400-byte 4bpp bitmap (0000–95FF), 512 patterns
(9600–D5FF), 64x64 tile map (D600–F5FF), 64 sprite descriptors (F600–F7FF).

## Scope and compatibility
HDMI continues to show the F04.0 test pattern, not guest VRAM. The palette,
VRAM interface and raster registers are present, but no framebuffer scanout,
tile compositor, sprite compositor, or PIC delivery yet. The future physical
VDP burst-read client remains disabled in the board wrapper; the simulation
proves it reads data written by the CPU coherently. The 25.2 MHz output (~60Hz)
differs slightly from Studio's 25.175 MHz reference, and raster snapshots
arrive a few system cycles after physical line changes. This is not a claim
of cycle-exact raster compatibility. No Studio/SDK/PCB redesign necessary.

## Validation
Run the included scripts with Verilator 5.x and a C++20 compiler:
- `bash tools/run_tests.sh`: full 8 MiB engine BIST; four CPU/MMU/PSRAM
  clock schedules (with 128KiB BIST for integrated cold-clear coverage);
  51 added VDP checks via frozen assembler diagnostic; writes/readback at
  both ends of VRAM, coherent VDP line read and concurrent debug ownership,
  warm-reset retention, lock-loss halt. The simulated PSRAM is a cycle-level
  user-port model, not an electrical model.
- `bash tools/run_vdp_tests.sh`: 24,647 deterministic golden operations
  generated by the exact unmodified Studio v2.3.1 Ahn8.Core.dll, all MMIO
  offsets, 11,026 register/palette reads and 1,276 VRAM DATA read pointer
  side effects (actual VRAM data tested by CPU integration). Directed
  raster/IRQ/shadow/W1C checks and two frames of line snapshots at three
  clock ratios, reset/restart.
- `bash tools/run_video_tests.sh`: original two complete video frames,
  TMDS code/disparity/control/timing verification.
- `validation/top_lint.log`: full board syntax/port lint with port-only
  Gowin stubs. The stubs are never registered in the project or used to
  establish physical behavior.
- Golden regeneration using the original Studio DLL:
  `dotnet run --project sim/golden_generator/Golden.csproj -p:Ahn8Core=/absolute/path/Ahn8.Core.dll -- /absolute/path/vdp_golden.txt`
  (.NET 10 SDK, no external NuGet packages). Source DLL SHA256 in results.
  No .NET installation is needed to run pre-generated RTL vectors.

F04.0 local baseline: synthesis/P&R/bitstream successful. 54% logic, 70% CLS,
13/26 BSRAM, 2/2 PLL, 8/8 LW resources. System Fmax 27.507 MHz (margin
0.684 ns). Worst hold +0.434 ns. All reported ordinary clock setup and
hold pass; recovery failures remain in vendor IP. See F04_0_Gowin_review.txt.

## Next
F04.2: line-buffered 4bpp bitmap/tile scanout, scroll and palette lookup,
bandwidth instrumentation, renderer deadline policy and contention tests.
Integrate verified CPU reset/clock timing and resolve any new path issues.
F04.3: sprite priority/overflow, write coherency and emulator golden frames.
F04.4: hardware video, reset and timing qualification.
