# AHN-8 F06.2.0a — HDMI serializer reset candidate

Open AHN8_F06_2_0a.gprj in Gowin. Rebuild synthesis and place & route with the F06.1.8 device and options. Keep the prior routed project for comparison. The only active RTL change is in rtl/ahn8_tang9k_f04_top.v. The clock definitions, PLL, divider, CST, SDC, PSRAM IP, I²S and pixel logic are unchanged.

## Change and timing hypothesis

In F06.1.8 the pixel reset register drove 38 loads. Its path to all four OSER10 resets had -1.120 ns recovery slack. At the clock lane, routing alone took 4.435 ns against a nominal 3.968 ns rising-pixel to falling-serial edge interval.

The existing four-stage rising-edge pixel reset pipe now feeds one dedicated falling-edge pixel register for the four serializers. Loss of divider enable asynchronously asserts this register even with a stopped pixel clock. After the pipe releases, the next falling pixel edge releases all lanes together, nominally 19.84 ns later and before the next rising pixel edge. No clock is gated or inverted in fabric RTL.

Under the existing generated clock model, a falling edge of the divide-by-five pixel clock coincides nominally with a falling serial edge. This targets a full 7.937 ns interval to the following falling serial edge. The coincident edge also requires a removal check. Other edges may become limiting. No timing exceptions were added.

## Gowin acceptance checks

1. Verify the four RESET endpoints vc/ser, vr/ser, vg/ser and vb/ser are driven by the common tmds_reset register. Check that the mapped source uses the falling video_pixel edge.
2. Check both recovery and removal for all four endpoints against all reported PCLK and FCLK edges. Also check the new register's async control from video_div_en and the path from video_reset_pipe into its D pin. Require nonnegative slack. Confirm that video_serial and video_pixel remain related at 126 and 25.2 MHz.
3. If possible export at least 100 worst paths per check or individual endpoint reports. The previous report listed only 25 recovery paths for 43 setup-category violations. Disappearance from the first 25 alone cannot prove closure.
4. Compare ordinary setup +0.939 ns and hold +0.479 ns. Compare 7132 logic units and 3950 CLS. Track PSRAM PHY recovery separately (previous worst -1.081 ns). No change to that subsystem is intended here.
5. On hardware check repeatable display lock at cold power-up and reacquisition after video PLL relock. A guest warm reset does not reset the video PLL.

## Reproduction

Run from the project directory with Verilator 5.054 and C++20.

- bash tools/run_hdmi_reset.sh
- bash tools/run_video_tests.sh
- bash tools/run_i2s15.sh

Results for this candidate are under validation/F0620a. The reset test instantiates the board top and actual lane wrappers. Test-only substitutes drive clocks and expose the four OSER10 RESET pins. The test stops and resumes clocks, sweeps five start phases and interrupts the release sequence. It checks logical sequencing only. The video regression checks encoded symbols before serialization. Neither test models analog PLL behavior, physical DDR serialization, routing or asynchronous timing. Keep sim/hdmi_reset_probe.sv outside synthesis. Top lint retains the existing MMU width and timer case warnings. No new bitstream or board qualification is included.
