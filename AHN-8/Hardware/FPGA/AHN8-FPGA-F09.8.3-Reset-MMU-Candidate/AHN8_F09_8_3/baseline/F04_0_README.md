# AHN-8 FPGA F.0.4.0 — video timing / DVI output proof
Target: Sipeed Tang Nano 9K, GW1NR-LV9QN88PC6/I5, Gowin Education 1.9.11.03.
**Development candidate, not final timing sign-off or physical validation.**

## Build
1. Open AHN8_F04_0.gprj from a fresh extraction. Set top ahn8_tang9k_f04_top
   if needed. Use GowinSynthesis, default placement/routing algorithms,
   timing-driven and hold-correction enabled as before.
2. Keep the included PSRAM IP and memory PLL. Do not regenerate them and
   do not add *_tmp.v or simulation .vo files alongside synth sources.
3. Video PLL is a new, directly instantiated Gowin rPLL primitive; no IP wizard
   generation needed. Its candidate settings are 27 MHz to 126 MHz,
   IDIV_SEL=2, FBDIV_SEL=13, ODIV_SEL=4, internal feedback, static phase,
   LOCK enabled; CLKDIV mode 5 supplies 25.2 MHz.
4. Synthesis then Place & Route. Archive impl/pnr and impl/gwsynthesis.
   Review the full report, not only TNS. If parser, placer, or pin assignment
   fails, send the log without silently disabling a constraint.
5. Do not treat the board as timing qualified until F03 recovery issues and
   new video timing checks are resolved; physical board tests follow delivery.

## What this implements
- 640x480 at 60.000 Hz nominal, 800x525 total, 25.2 MHz pixel clock.
- 320x240 logical test pattern rendered as 2x2 physical pixels.
- Negative sync: H [656,752), V [490,492). Active [0,640) x [0,480).
- Three registered TMDS encoders and four Gowin OSER10 + ELVDS_OBUF lanes
  (blue/control, green, red, forwarded clock). 252 Mbit/s/lane.
- Local white border, color bars, RGB gradient, and checkerboard.
- Autonomous raster; the original PSRAM BIST/CPU diagnostic LEDs continue
  to operate independently. No video reads/writes or new guest MMIO.
- This sends DVI-compatible video through HDMI, not HDMI audio/data islands.
- No changes to the motherboard A25 design, software, SDK, CPU, MMU or
  existing PSRAM controller implementation.

The second PLL and its divide-by-five clock use matched clock resources.
Divider release is qualified by eight serial cycles after PLL lock.
The pixel domain reset asserts when divider enable is lost and is released
after four pixel clock cycles. Timing of primitive reset paths must be
checked by Gowin. No external pin is used for the extra clock.
The previous F03 build used 8/8 local wide clock resources and 1/2 PLLs;
this build may require clock placement/routing optimization. No fit or
electrical-compliance claim is made before the local build and hardware test.

## Timing baseline
F03.4 removed the reference clock group. All three explicitly bounded
mailbox crossings are analysed and pass, all actual reported hold paths
pass, and 39 reset/recovery violations remain inside vendor PSRAM IP.
Its no-group SDC is retained; new related video clock declarations use
the second PLL and CLKDIV primitives. There is NO clock-group exception.
No PSRAM internal reset or calibration paths are waived.
The global path count is not by itself evidence of adequate coverage: check
actual path tables, recovery/removal, active constraints, mailbox bounded
paths, clock relationships and the PLL/CLKDIV/OSER physical assignments.
A vendor-supported solution to PHY reset recovery is still required.
Keep F03.4 source/report as the separate development baseline.

## Verification
- Run tools/run_video_tests.sh (Verilator 5.x, C++ compiler).
- Run tools/run_tests.sh (Verilator 5.x, C++20 compiler).
- See validation/video_test.log, validation/top_lint.log, and engine/core
  test logs. The top-level lint stubs are port-only placeholders; they do
  not model Gowin primitives or the encrypted PSRAM PHY. NEVER synthesize
  them. No proprietary tool or physical monitor was available locally.
- Before programming hardware confirm the assigned pin pairs against
  the delivered board/revision, provide normal power, and check the new
  video clock/PHY recovery reports. Real bring-up needs monitor lock,
  correct color ordering, stable image, and all memory startup tests.

## F04 follow-ups
F04.1: VDP MMIO and palette/VRAM semantics, 16-byte physical burst path.
F04.2: line-buffered 4bpp bitmap/tile scanout, scroll and palette,
        raster compare/VBlank events and memory bandwidth instrumentation.
F04.3: sprite priority/overflow, write coherency, emulator golden tests.
F04.4: full integrated stress, physical timing closure, actual monitor
        and cold/warm reset testing. Order within these substeps is
        provisional; the VDP ABI remains frozen to Studio v2.3.1.

## References
Gowin Programmable IO UG289E (OSER10, differential buffers):
https://cdn.gowinsemi.com.cn/UG289E.pdf
Gowin HCLK guide (CLKDIV /5 and RESETN):
https://www.gowinsemi.com/upload/database_doc/56/document/5c3db6614e9a1.pdf
Sipeed board pin assignment (HDMI example):
https://github.com/sipeed/TangNano-9K-example/blob/main/hdmi/src/hdmi.cst
Gowin timing constraints SUG940:
https://cdn.gowinsemi.com.cn/SUG940E.pdf
