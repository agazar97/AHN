# AHN-8 F09.4.0b — PSRAM reset routing recovery candidate

**Open AHN8_F09_4_0b.gprj.** This is a physical-constraint-only
candidate based on F09.4.0a. The optimized UART, all other RTL, all
generated IP, all clocks, all pin assignments and the SDC are byte-for-
byte unchanged. INFO remains numeric F09.4.0 / capability 0x3F.

## Failure analysis

F09.4.0a generated a bitstream but failed timing. Its worst recovery
path launches from psram_instance/u_psram_sync/dll_rst_s0 on the
27 MHz initialization clock through ddr_rsti_s0 to BSRAM RESETB in the
40.5 MHz PSRAM user domain. The applicable clock interval is 6.173 ns.

| Path component | F09.4.0 | F09.4.0a |
| --- | ---: | ---: |
| Launch clock-to-Q | 0.458 ns | 0.458 ns |
| Q to combining LUT | 0.420 ns | 0.422 ns |
| Combining LUT | 0.822 ns | 1.099 ns |
| Distribution net to BSRAM | 3.933 ns | 4.426 ns |
| Reported data delay | 5.633 ns | 6.405 ns |
| Worst recovery slack | +0.305 ns | -0.467 ns |

The 752 loads in the supplied zero-delay IP netlist are 701 CLEAR,
10 PRESET, 39 RESET and 2 RESETB. They are all reset inputs. The
Gowin global-clock table reports psram_instance/ddr_rsti on LW.
Seven of eight PRIMARY resources and all eight LW resources were
used in both F09.4.0 and F09.4.0a.

## Proposed physical fix

One new CST line requests a primary clock network for the reset net:

```text
CLOCK_LOC "psram_instance/ddr_rsti" BUFG = SR;
```

This is a distribution constraint, NOT a generated clock, PLL change,
logic change, false path, multicycle, or recovery exception. The SR
signal type selects reset/set/clear/preset loads. The existing R18C3
cluster for both reset sources and the combining LUT is retained;
HDMI reset stays requested at R2C40. The eighth PRIMARY resource is
a candidate for the reset fanout; actual routing, legal connectivity
and delay must be determined by Gowin. A primary route may not
improve delay or may redistribute other high-fanout nets.

Reference: Gowin Design Physical Constraints SUG935E, Appendix A.8,
pp. 63–64 (document pagination):
https://cdn.gowinsemi.com.cn/SUG935E.pdf
The earlier SUG101E physical-constraint syntax also describes SR for
reset/clear/preset fanout:
https://www.gowinsemi.com/upload/database_doc/372/document/5e86b34feeaee.pdf

## Last measured builds

| Measure | F09.4.0 (routed pass) | F09.4.0a (routed fail) |
| --- | ---: | ---: |
| Logic | 8376/8640 | 8325/8640 |
| CLS | 4303/4320 | 4296/4320 |
| BSRAM | 25/26 | 25/26 |
| Setup | +0.783 ns | +0.389 ns |
| Hold | +0.570 ns | +0.479 ns |
| Recovery | +0.305 ns | -0.467 ns |
| Removal | +1.538 ns | +1.556 ns |
| Setup-category violations | 0 | 752 |

No F09.4.0b Gowin timing report or bitstream is included. F09.4.0
remains the known routed fallback.

## Build and accept

1. Extract the entire ZIP into a clean folder and open AHN8_F09_4_0b.gprj.
   Use ahn8_tang9k_f04_top, GW1NR-LV9QN88PC6/I5, and the same settings as
   before (including Use SSPI as regular IO for P56, retaining JTAG).
2. Clean & Rerun All. Confirm no CST errors or unresolved net names.
   If the BUFG SR assignment is not supported or cannot be routed,
   retain the reports and do not silently delete it or waive timing.
3. Save synthesis and full PnR directories. Run:

```sh
python tools/check_route.py impl/pnr
python tools/check_reset_routing.py impl/pnr
python tools/check_psram_timing.py impl/pnr/AHN8_F09_4_0b_tr_content.html
```

4. The clock table should show psram_instance/ddr_rsti on PRIMARY.
   Verify all five previously primary clock nets and both HCLK routes
   are retained. The other automatically routed control signals may
   move; check all clocks and all timing groups.
5. Require zero timing violations and positive setup, hold, recovery
   and removal slack. Check both reset sources, all DDR reset targets,
   both BSRAM RESETB pins, all four HDMI RESET pins, and constraint
   resolution. Export more paths if necessary. A passing global-network
   binding check alone is not timing sign-off.
6. Recheck resource use; do not assume the previous 24 free CLS will
   be retained. Do not advance to memory writes without closure.

## Local validation

Fresh logs under validation/F0940b. Static comparison checks identical
RTL, SDC, generated IP and project contents, except the single CST
addition and project filename. Clock binding, exact reset pin count,
zero-delay IP reset sequencing, UART regression, CPU debugger stepping,
Python CLI and combined HDMI/PSRAM reset test are included. Previous
full PSRAM core/engine regression results remain applicable to the
unchanged RTL but are not newly measured hardware timing.

The new report parser is tested using real older reports and synthetic
fixtures solely to validate the parser; none is a F09.4.0b PnR result.
