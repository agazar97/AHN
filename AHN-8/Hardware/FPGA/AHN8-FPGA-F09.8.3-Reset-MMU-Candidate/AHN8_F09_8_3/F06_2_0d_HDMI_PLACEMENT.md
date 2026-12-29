# AHN-8 F06.2.0d | HDMI reset placement

**Open AHN8_F06_2_0d.gprj** in a clean extraction. Select ahn8_tang9k_f04_top and use the F06.2.0c device and tool options. Rerun synthesis and place & route. Retain the PNR directory and synthesis log.

This build changes a single placement constraint. The active CST now requests the shared TMDS reset register at R2C40. Gowin can select any legal flip-flop there. The board pins, three R18C3 PSRAM constraints, source RTL, vendor IP, PLL settings and SDC are unchanged. The reset still releases all four lanes on the same falling pixel edge.

## Why R2C40

F06.2.0c placed tmds_reset_s0 at R2C18[2][A]. The routed timing report showed four negative recovery checks from its Q output to the OSER10 reset pins. The receiver locations in the Gowin pin report agree with the GW1NR-9C QFN88P pin map in the Apicula 0.36 device database. R2C40 is the central logic tile directly below that group. The device database indicates six flip-flop sites there. Only the new Gowin route can confirm placement and timing.

| Lane | RESET endpoint | Pins P/N | Mapped receiver |
| --- | --- | --- | --- |
| Red | vr/ser/RESET | 75/74 | IOT38[A] |
| Green | vg/ser/RESET | 73/72 | IOT39[A] |
| Blue | vb/ser/RESET | 71/70 | IOT41[A] |
| Clock | vc/ser/RESET | 69/68 | IOT42[A] |

Each F06.2.0c path had 0.458 ns clock-to-Q delay and 3.451 ns routing delay. The falling-pixel to rising-serial interval was 3.968 ns. Subtracting the 0.142 ns skew penalty, 0.030 ns uncertainty, 0.045 ns recovery requirement and clock-to-Q leaves about 3.293 ns for routing. The old route missed that budget by 0.158 ns. These rounded numbers apply to the previous placement. Use reported slack after rerouting because skew and other delays may change.

## Review the routed build

1. Confirm the new INS_LOC resolved to R2C40. If the register no longer appears in the worst paths, check its mapped location in FloorPlanner. Check the original PSRAM placement requests at R18C3 too.
2. Require zero violated endpoints. Check setup, hold, recovery, removal and pulse width. In F06.2.0c the worst setup was +2.142 ns, hold +0.570 ns, recovery −0.158 ns and removal +1.579 ns.
3. Inspect both recovery and removal for all four lane resets. Check the rising and falling serializer edges and the applicable pixel checks. The shorter output route can reduce removal margin. Also inspect the incoming pixel reset pipe paths to the shared register's D and PRESET pins.
4. Verify the 81 MHz PSRAM PHY, 27 MHz initialization and 40.5 MHz user clocks. The initialization waveform should rise near 6.173 ns and fall near 24.691 ns. Check both reset sources through ddr_rsti_s0, including all 39 DDR resets. F06.2.0c had no reported PSRAM violations, but its 25-entry tables omitted the individual DDR reset margins.
5. Export the full PNR results including *_tr_content.html. Use at least 100 paths per check if practical, plus individual endpoint reports for paths absent from the tables. Keep the 126 MHz serial and 25.2 MHz pixel clocks related.
6. After timing review, check repeated cold starts, memory calibration and BIST, HDMI lock and reacquisition, audio and guest warm resets on hardware.

## Local verification

From the extracted project directory, use Python 3.8+ for the checkers and Verilator 5.054 with C++20 for the simulations.

```sh
python tools/check_clock_binding.py
bash tools/run_hdmi_reset.sh
bash tools/run_video_tests.sh
bash tools/run_tests.sh
python tools/check_psram_timing.py path/to/pnr.zip
```

The timing checker accepts a PNR ZIP or a single *_tr_content.html. It prints per-lane clock edges and slack when reported. Exit 1 requests review and exit 2 indicates input errors. Exit 0 means no flags in the inspected tables. Confirm missing paths manually.

The F06.2.0d logs are in validation/F0620d. baseline_20c.log is the previous routed report evaluated against this candidate's placement target. Its four failures and old placement are expected. Earlier version notes and logs are historical.

The testbench uses substitute clock and serializer primitives, behavioral memory and an abbreviated integration BIST alongside the full engine BIST. Simulation checks functionality only. The top-level lint run retains the existing MMU width and timer case warnings. No new Gowin bitstream, routed timing or hardware validation is included.
