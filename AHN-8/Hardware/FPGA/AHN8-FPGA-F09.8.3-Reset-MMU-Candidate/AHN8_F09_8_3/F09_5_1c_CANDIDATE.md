# F09.5.1c — I2S LRCLK timing candidate
Source baseline: F09.5.1b (Gowin routed, zero timing violations).
Open AHN8_F09_5_1c.gprj and Clean & Rerun All.

## Change
LRCLK previously used separately registered left/right channel-end flags,
priority data selection and conditional hold. Replace them with one
register containing the fully decoded next LRCLK value. At a falling BCLK
edge the output captures that value. Positions 14 and 15 select the next
slot; all other positions select the current slot. The predecode is
stable before the falling edge (at least 41 serial clocks between
edges), and the reset value is zero as in the previous design.
No other RTL, clock frequencies, interface timing, pin assignments or SDC
constraints change. No new timing exceptions or BSRAM/DSP resources.
The alternative registered falling-edge enable was rejected because it
increased wide mapping resources.

## Local synthesis
Standalone I2S, Yosys synth_gowin -noiopads, all ports exposed.
| Mapping | LUT old/new | FF old/new | Wide MUX old/new |
| --- | ---: | ---: | ---: |
| -nowidelut | 66 / 63 | 104 / 103 | 0 / 0 |
| default | 80 / 77 | 104 / 103 | 18 / 18 |

Both mappings show the new lrclk output D directly driven by a register
(lrclk_next), whereas the old D was driven by a LUT. Clock enable and
reset paths still require physical timing analysis. Local area/timing
structure does not guarantee a physical fit or positive timing.
Reproduce with python tools/compare_area0951c.py.

## Verified prior physical baseline (F09.5.1b)
Logic 8234/8640, CLS 4271/4320, registers 3478/6771, BSRAM 25/26.
Setup +0.150 ns, hold +0.479 ns, recovery +0.524 ns,
removal +1.536 ns, zero violating endpoints. The prior worst path was
audio_link/at_right_last_s0/Q -> audio_link/lrclk_s0/D.
The goal is better setup margin (ideally +0.5 ns) with no CLS regression.
Gowin validation and physical board test are outstanding for F09.5.1c.

## Tests
See validation/F0951c/RESULTS.txt and fresh logs.
Run tools/run_i2s0951c.sh (exact F09.5.1b reference),
tools/run_i2s_reset_stress_0951c.sh, tools/run_i2s15.sh,
tools/run_hdmi_reset.sh, tools/run_direct0951a.sh, tools/run_tests.sh,
tools/run_debug_memory_integration.sh, and tools/test_debug_cli.py.
The older validation folders are historical.
The report tools now recognize both F09.5.1b and F09.5.1c.
