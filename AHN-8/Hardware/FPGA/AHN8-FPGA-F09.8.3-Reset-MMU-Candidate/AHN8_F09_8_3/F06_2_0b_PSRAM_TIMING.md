# AHN-8 F06.2.0b | PSRAM reset timing

**Build AHN8_F06_2_0b.gprj first.** Extract to a short, clean path. Use the same Gowin device and build options as F06.2.0a. Run synthesis and place & route from scratch. Save the PNR directory and synthesis log. Timing closure and board operation remain open.

## What changed

- The active SDC uses a 27 MHz reference, its ×3 memory PLL output and the downstream ÷2 user clock. The previous report treated all three clocks as independent base definitions. The generated clocks describe the nominal frequency chain through the gated path. No hardware frequencies or PLL settings changed.
- Three physical constraints request tile R18C3 for the two reset sources and their combining LUT. Gowin can choose the subsites. The last two routes already placed the LUT here. This targets the long connection into that LUT.
- The RTL, generated IP, board pins, existing CDC constraints, HDMI reset logic and data rates are unchanged. No false path, clock group, multicycle, latency or phase adjustment was added.
- For a control run, use AHN8_F06_2_0b_clocks_only.gprj in a separate clean extraction. It uses the same SDC and the original F06.2.0a physical constraints. Use this if Gowin rejects the internal placement names or the tile, or to measure the effect of clustering. Do not mix the two CST files. If either clock target fails to resolve, both builds need review.

## Why these paths matter

In F06.2.0a, the worst reported recovery path launched at the rising 27 MHz edge from cs_memsync_3_s0 in R26C7 and reached an IDES4 RESET at IOL27 through ddr_rsti_s0 in R18C3. The next falling 81 MHz edge was 6.173 ns away. The detailed clock paths took 2.332 ns for launch and 0.375 ns for capture. After skew, uncertainty and recovery, approximately 4.141 ns remained for data. Gowin measured 6.012 ns and reported −1.870 ns slack. Printed values are rounded.

| Segment | Delay in ns |
| --- | ---: |
| Register clock to Q | 0.458 |
| Route to reset LUT | 1.799 |
| Reset LUT | 1.099 |
| Route to DDR reset | 2.655 |

Even eliminating the complete first route would leave the path slightly short on this budget. Review the input buffer and PLL delays in the new launch and capture paths. Do not assume the tool will cancel a particular delay. The divider can stop and restart. Check the reported clock relationships and possible startup phase with the IP behavior before accepting any improvement from the clock model alone.

The supplied simulation netlist shows 39 DDR RESET connections to the OR of dll_rsti and cs_memsync[3]. With stable lock the zero-delay controller releases DDR reset on the first enabled reference edge via dll_rst_s0. It asserts reset again on edge 16421 and releases on 16425 via cs_memsync_3_s0. The gate control named stop is high from edge 16417 through 16428. The trace makes no assumption about clock-gate polarity or which physical edge is safe. Both sources have appeared on failing paths in previous builds.

## Inspect the routed result

1. Confirm all constraints resolved. Verify psram_phy is generated from clk_27m at pll/rpll_inst/CLKOUT (81 MHz), and psram_user from psram_phy at psram_instance/clkdiv/CLKOUT (40.5 MHz). Check for ignored constraints, duplicate clocks, unmatched objects, unconstrained paths and missing clock relationships. Confirm all three target cells in R18C3 for the primary build.
2. Increase the path limit to at least 100 per check if available. The previous report showed 44 setup-category violations but only 25 negative recovery destinations. The other 19 were unidentified. The report commands below follow the previous Gowin report header with a larger path limit. Use the timing analyzer or equivalent GUI options.

```tcl
report_timing -recovery -max_paths 100 -max_common_paths 1
report_timing -removal -max_paths 100 -max_common_paths 1
report_timing -setup -max_paths 100 -max_common_paths 1
report_timing -hold -max_paths 100 -max_common_paths 1
```

3. Inspect both launch registers separately through ddr_rsti_s0 to all 39 DDR resets, including FCLK and any applicable PCLK checks. Check divider reset, user-domain crossings, clock-gate controls and all four HDMI OSER10 resets separately if omitted from the worst paths. Require zero violated endpoints and nonnegative setup, hold, recovery and removal with coverage intact. Verify the pulse-width checks. Baseline ordinary setup was +1.504 ns, hold +0.490 ns and removal +1.792 ns.
4. Save the full PNR ZIP including *_tr_content.html and logs. Compare routed delay and skew separately. If recovery still fails, capture the complete worst path from each source. A clean summary with a missing clock or reset check is inconclusive.
5. After timing review, verify repeated cold-start calibration, both PSRAM channels, full BIST, HDMI lock, warm-reset retention and the sticky fault on loss of qualified lock on hardware.

## Local checks

Run from the project directory. The Python scripts use the standard library. The shell tests used Verilator 5.054 and C++20.

```sh
python tools/trace_phy_reset.py
bash tools/run_tests.sh
bash tools/run_hdmi_reset.sh
python tools/check_psram_timing.py path/to/pnr.zip
```

The timing script also accepts a single *_tr_content.html. Exit 1 requests review and exit 2 indicates a parsing or input error. Exit 0 means no flags in the inspected summary. Check placement and coverage manually even then. The script does not invoke Gowin or sign off the design.

See validation/F0620b for the candidate logs. baseline_20a.log summarizes the previous routed design. The memory regression used a behavioral memory model, including an 8 MiB engine BIST and a shortened integration BIST with four clock schedules. The HDMI test used substitute clocks and serializer probes. The Python trace evaluates only the 104 digital controller cells in the supplied .vo under steady PLL lock. Top lint used vendor stubs and retains the existing MMU width and timer case warnings. No vendor timing simulation, new Gowin route, hardware test or bitstream is included.

Physical constraint syntax follows Gowin SUG935, Appendix A.3. The mapped cell and clock names come from the supplied IP and the F06.2.0a timing report. Other versioned notes and logs are historical.
