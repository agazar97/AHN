# AHN-8 F06.2.0c | PSRAM and HDMI reset timing

Open **AHN8_F06_2_0c.gprj** in a clean extraction. Use the same GW1NR-9C device, speed grade and build settings as F06.2.0b. Select ahn8_tang9k_f04_top. Rebuild synthesis and place & route. Save the full PNR directory and synthesis log.

This is a source candidate. The new hardware routing, calibration, clock phase and timing margins still need Gowin and board verification. No new bitstream is included.

## What to compare

F06.2.0b reported 44 setup-category and zero hold violations. Of 25 recovery paths shown, one went to the HDMI preset (−3.347 ns) and 24 to the PSRAM PHY (worst −1.346 ns). The remaining 19 violations were outside that list. Ordinary setup had only +0.215 ns margin on the audio reset. Hold was +0.523 ns and removal +2.244 ns. Resources were 7108 logic units, 3899 CLS, 3258 registers and 24 BSRAMs.

| Signal | Frequency | Function |
| --- | ---: | --- |
| clk_27m | 27 MHz | Board clock, CPU, PLL monitoring and sticky loss |
| psram_phy | 81 MHz | Memory PLL CLKOUT to IP memory_clk |
| psram_init | 27 MHz | Same PLL CLKOUTD3 to IP clk |
| psram_user | 40.5 MHz | Gated PHY clock divided by two inside the IP |
| video_serial | 126 MHz | HDMI serializer and audio link |
| video_pixel | 25.2 MHz | Raster and HDMI reset release |

## PSRAM

The active project uses rtl/ahn8_psram_pll.v. It exposes the existing rPLL divide-by-three output and retains all 22 original rPLL parameters. Leave the old src/gowin_rpll files outside the project. They are the reference for the binding check. The generated PSRAM IP, memory PLL ratios, R18C3 placement requests, pin constraints and existing CDC exceptions are unchanged.

The lock monitor still runs from the independent board oscillator. After the two-stage lock synchronizer and 256 good samples, a three-stage pipe transfers qualification to the initialization clock. Its last stage releases IP rst_n. The engine reset then waits four user-clock edges. A detected loss after qualification latches lost in the board domain. This asynchronously clears the startup pipe and asserts user reset even if both memory clocks stop. Recovery requires FPGA reconfiguration. The existing monitor can miss a loss pulse that is too short to sample. Guest warm reset leaves PLL and calibration alone.

The intent is to remove the board input buffer from the launch clock path of the two reset sources in the IP. The actual change in skew must be measured after routing. Gowin UG286, section 5.1, Figure 5-2 describes CLKOUTD3 rising on the first CLKOUT falling edge. The new SDC uses source edges 2, 5 and 8 per SUG940 section 5.2.2. Expect a rise near 6.173 ns, fall near 24.691 ns and period near 37.037 ns. F06.2.0b showed an unused automatic D3 clock at zero phase. Check the explicit waveform before trusting slack. If the SDC is rejected, a duplicate clock appears or the target is unresolved, save that log and stop timing sign-off.

## HDMI

The serializer reset register now has its asynchronous preset driven by video_reset_pipe[2]. This stage asserts on divider disable even with the pixel clock stopped. It releases on pixel rise three while stage 3 still holds the register data input high. All four lanes release on the first falling pixel edge after rise four. The previously failing serial-clock to falling-pixel preset path should now launch in the pixel domain. Check that the mapped circuit retains this behavior.

## Gowin checks

1. Confirm all clock targets, physical constraints and existing CDC bounds resolve. Check the new PLL output can reach the required clock network, both reset source registers and their LUT map to R18C3, and no active clock or endpoint has silently lost coverage.
2. Check qualified to init_release[0], the new startup pipeline, IP reset, the user reset pipe, divider reset and gating. Check recovery and removal from both dll_rst_s0 and cs_memsync_3_s0 through ddr_rsti_s0 to all 39 DDR resets. Inspect coincident falling PHY edges for removal and all applicable FCLK and PCLK edges for recovery. Check launch from psram_init. Keep the 81 MHz PHY unchanged.
3. Inspect the HDMI preset from pixel rise to pixel fall, the D input from the final reset stage and all four serializer resets against both clocks. Recheck the audio reset path and pulse widths. Require nonnegative setup, hold, recovery and removal and zero violated endpoints with coverage intact.
4. Export at least 100 paths per check or use individual endpoint reports. A worst-path list alone may omit an entire source. The optional helper reads a PNR ZIP or a single *_tr_content.html. Exit 1 requests review. Exit 2 signals an input problem. Exit 0 still requires the checks above.
5. After timing review, check repeated cold starts, both-channel calibration and BIST, HDMI reacquisition, audio, guest warm reset retention and the sticky fault after detected lock loss.

## Reproduction

Run these commands from the project directory. Local tests used Verilator 5.054, C++20 and Python 3.

```sh
python tools/check_clock_binding.py
python tools/trace_phy_reset.py
bash tools/run_hdmi_reset.sh
bash tools/run_tests.sh
bash tools/run_video_tests.sh
bash tools/run_i2s15.sh
python tools/check_psram_timing.py path/to/pnr.zip
```

Results are in validation/F0620c. baseline_20b.log deliberately applies the new checker to the previous PNR, so it flags the old clock and preset. The combined board test uses the real top and memory PLL binding with driven primitive outputs and a substitute PSRAM interface. It checks wiring and sequencing over 162 memory cases and five HDMI phases. The engine uses behavioral memory for the full 8 MiB test. CPU integration uses a shortened BIST. The controller trace evaluates only the digital startup cells of the supplied .vo. These tests do not model physical PLL behavior, metastability, board timing, actual calibration or DDR signal integrity. Top lint has the existing MMU width and timer case warnings. Earlier version notes and validation folders are historical.

Reference manuals

- [Gowin Clock User Guide UG286](https://cdn.gowinsemi.com.cn/UG286E.pdf)
- [Gowin Design Timing Constraints User Guide SUG940](https://cdn.gowinsemi.com.cn/SUG940E.pdf)
