# AHN-8 F09.0.2 — Video reset timing candidate

Full Tang Nano 9K FPGA project. This is a focused timing-closure revision of
F09.0.1. All resource optimizations and guest-visible interfaces are retained.
The debugger INFO build identifies F09.0.2 (wire protocol remains 1).

## Build in Gowin

1. Extract into a fresh directory; open **AHN8_F09_0_2.gprj**.
2. Select top ahn8_tang9k_f04_top, device GW1NR-LV9QN88PC6/I5 and the
   previous build settings. Enable Use SSPI as regular IO for P56, keep JTAG
   enabled. Retain the supplied CST and SDC. Clean & Rerun All.
3. Save the full synthesis and PNR reports, particularly the timing HTML.
4. Run `python tools/check_route.py impl/pnr` and
   `python tools/check_psram_timing.py impl/pnr/AHN8_F09_0_2_tr_content.html`
   (both accept a single-build ZIP).
5. Inspect clock coverage, pulse widths, constraints and the reset endpoints
   listed below; zero violations and nonnegative slack are required.

## F09.0.1 routed baseline

Source: pnr(20261226-232142).zip, same resource and timing summary as the
233024 report.

| Resource | F09.0.0 | F09.0.1 | Total |
| --- | ---: | ---: | ---: |
| Logic | 8305 | 7988 | 8640 |
| CLS | 4281 | 4242 | 4320 |
| Registers | 3591 | 3553 | 6771 |
| BSRAM | 25 | 25 | 26 |

| Timing | Worst (ns) |
| --- | ---: |
| Setup | +0.237 |
| Hold | +0.396 |
| Recovery | -0.868 |
| Removal | +1.494 |

Two setup-category violations; zero hold-category violations. Both negative
paths launch from video_div_pipe_7_s0/Q at R14C6[1][B] and terminate at
video_reset_pipe_0_s0/PRESET and video_reset_pipe_1_s0/PRESET at R15C4[2].
The detailed path includes 0.458 ns clock-to-Q, 2.931 ns routing to inverter
n685_s2 at R2C2, 1.099 ns LUT delay with 64 loads, and 4.241 ns routing to
the preset. Total 8.729 ns against a 7.937 ns clock relation, minus recovery,
uncertainty and skew. The other two pixel pipe presets had only +0.094 and
+0.112 ns. The original four HDMI serializer reset violations were no longer
reported. PSRAM recovery was nonnegative in the reported tables.

## Timing correction

- PLL LOCK now directly asserts the four pixel reset stages asynchronously.
  This removes the divider-enable-to-pixel-PRESET dependency and the shared
  64-load inverted audio reset network from those paths.
- The original first pixel stage is replaced by a positive-polarity
  video_ready_stage, asynchronously cleared on lock loss. Its D input samples
  the positive divider enable. The following three stages retain their
  original active-high reset polarity, with the low-fanout complement of the
  sampled ready stage supplying stage 1. There are still four pixel stages.
- CLKDIV RESETN, its eight-serial-edge startup qualification, the audio
  reset, and the shared two-edge serial TMDS release remain unchanged.
  PCLK is held by CLKDIV until the eight serial edges have qualified lock,
  providing separation between raw LOCK deasserting the asynchronous controls
  and pixel clock startup. The first pixel D input still requires a valid
  routed setup/hold check against the related serial clock.
- At normal startup, after divider qualification, pixel rise 3 drops the
  common TMDS preset; pixel rise 4 drops raster reset. Two subsequent serial
  rising edges release all four HDMI lanes. PLL lock loss reasserts the
  chain even if the clocks stop. Early test-only pixel edges before divider
  enable cannot qualify the first stage.
- No clocks, timing exceptions, pin assignments, ROMs, memory or peripheral
  functionality changed. No additional pipeline registers are intended;
  actual LUT/CLS utilization depends on synthesis and routing.

## Acceptance targets

* Zero setup-category and hold-category violations and nonnegative ordinary
  setup, hold, recovery and removal. Do not waive remaining failures.
* Verify that raw PLL LOCK directly controls the asynchronous clear/preset
  inputs of the four pixel stages, and no divider-enable Q-to-pixel PRESET
  path remains. Inspect the new video_div_pipe_7 Q to video_ready_stage D
  path, video_ready_stage Q to stage 1 D, the stage 2/3 outputs, audio reset
  and all four serializer reset pins. Confirm the related 126/25.2 MHz clocks.
* Retain the R2C40 shared TMDS position and all three R18C3 PSRAM constraints.
  Check PSRAM reset recovery/removal and 81/27/40.5 MHz clock relationships.
* Use individual endpoint reports or at least 100 paths where practical.
  Missing rows in a worst-25 report do not prove endpoint coverage.
* On the board, test repeated cold starts, PLL loss/reacquisition, HDMI
  display, audio, PSRAM calibration/BIST, SD and the debugger identification.

## Local validation

See validation/F0902 for fresh results and the F09.0.1 baseline report checker
output. Earlier notes and validation directories remain historical. Run:

```sh
python tools/check_clock_binding.py
bash tools/run_hdmi_reset.sh
bash tools/run_video_tests.sh
bash tools/run_i2s15.sh
bash tools/run_debug_tests.sh
python tools/test_debug_cli.py
```

The board reset simulation uses test substitutes for physical clocks and
serializers. It checks logical reset sequencing, including stalled clocks,
premature pixel edges and interrupted releases, not analog PLL behavior,
metastability, physical timing, calibration or signal integrity. The
standalone video and I2S tests verify digital data behavior. No Gowin
synthesis, routed timing or hardware validation has been run for this
revision. No new bitstream is included. F08.1.0 remains the timing-clean
fallback; F09.0.1 and F09.0.2 are candidates until routed and tested.
