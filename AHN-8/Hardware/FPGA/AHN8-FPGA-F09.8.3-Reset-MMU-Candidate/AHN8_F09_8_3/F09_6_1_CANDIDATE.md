# F09.6.1 — I2S edge-control timing candidate

## Starting point
The supplied F09.6.0 Gowin reports completed placement, routing and bitstream
generation on GW1NR-9C. Logic 8308/8640, CLS 4288/4320, registers
3397/6771, BSRAM 25/26, DSP 1.5/10. Setup +0.232 ns, hold +0.569 ns,
recovery +0.524 ns, removal +1.515 ns, zero violated endpoints. The
reported worst setup path is audio_link/bclk_s1 -> audio_link/half_lfsr_0_s0
through two intermediate nodes. BCLK also feeds the DATA/LRCLK enables.
This package preserves the verified F09.6.0 APU and every other production
RTL file, pin assignment, clock and SDC exception.

## Change
Only rtl/ahn8_i2s_link.v is changed in production RTL.

1. Register reload_long = !bclk && at_frame_last one serial clock before it
   can be consumed. The reload choice is stable for the many cycles before
   the next half boundary. The original seed 17 (41 clocks) or seed 40
   (42 clocks) is loaded at precisely the old boundary.
2. Predecode half_lfsr == 48 into prepare_due. The next LFSR state is
   32, so prepare_due equals (half_lfsr == 32) at the following clock
   boundary. BCLK qualification of that decoded phase produces the
   original prepare_shift at state 1. The shift/load event is unchanged.
3. Delay that pulse one serial clock into fall_due (state 2 on falling
   intervals). It directly enables the channel bit rings, DATA, LRCLK,
   sample request and frame underrun handling instead of combining
   half_due and BCLK in the output enable cone.
4. Reset sets reload_long, prepare_due and prepare_shift to 0; fall_due
   is 1, just like (half_due && bclk) in the prior reset state. Thus the
   special first falling edge, initial silence and recovery remain exact.

Normal falling interval pipeline:
| Current LFSR state | prepare_due | prepare_shift | fall_due | Action at next clock |
| --- | --- | --- | --- | --- |
| 48 | 0 | 0 | 0 | decode next state |
| 32 | 1 | 0 | 0 | qualify preparation |
| 1 | 0 | 1 | 0 | shift/load and capture eligibility |
| 2 | 0 | 0 | 1 | toggle BCLK and emit bit |

The 48 kHz rate, 2625 serial clocks/frame, 63 x 41 + 42 clocks,
32 BCLK periods/frame, one-bit LRCLK lead, data, sample latency, CDC
mailbox, reset and underrun semantics are unchanged. No added latency.

## Synthesis proxy and timing cone
Standalone actual RTL, all ports exposed, Yosys synth_gowin -noiopads.

| Mode | LUT before/after | FF before/after | wide MUX before/after |
| --- | ---: | ---: | ---: |
| no-wide | 63 / 63 | 103 / 106 | 0 / 0 |
| default | 77 / 71 | 103 / 106 | 18 / 11 |

Tradeoff: use three extra FF to cut combinational paths. No extra BSRAM,
DSP or clock domains. The default mapping saves six LUT and seven wide
MUX, while no-wide mapping is LUT-neutral. This is not a prediction of
whole-chip Gowin utilization.

Both mappings verify a conservative combinational reachability check:
| BCLK Q reaches register inputs/enables | F09.6.0 | F09.6.1 |
| --- | ---: | ---: |
| interval LFSR | 4 | 0 |
| DATA | 1 | 0 |
| LRCLK | 1 | 0 |
| bit_low ring | 4 | 0 |
| bit_high ring | 4 | 0 |

Reachability stops at all FF. The new prepare_shift D no longer has a
combinational dependency on the LFSR either (its phase is registered).
BCLK may still reach reload_long/prepare_shift; these have simple
registered-input qualification. Physical routing delay and the new worst
path remain unknown. Reproduce with python tools/compare_area0961.py
(requires pyosys). Several other explored seed/edge choices were rejected
for higher LUT/wide-MUX cost or a shallower timing cut; see exploration.txt.

## Gowin acceptance
1. Clean & Rerun All on AHN8_F09_6_1.gprj with the same device, settings,
   and Use SSPI as regular IO.
2. Require bitstream generation, positive setup/hold/recovery/removal,
   zero violating endpoints, and correct existing reset/clock bindings.
3. Target setup margin >= +0.5 ns, compared to +0.232 ns in F09.6.0.
   Check the new worst path, all clocks and coverage, not just I2S.
4. Compare resource packing with 32 free CLS in F09.6.0. If packing worsens
   or timing fails, the routed F09.6.0 remains available as fallback.
5. Save impl/pnr and impl/gwsynthesis and use the updated check_route.py
   and check_reset_routing.py scripts. They are report checks, not a
   substitute for a full timing review or hardware validation.

Gowin implementation and board test of F09.6.1 remain outstanding.
Fresh local validation is recorded in validation/F0961/RESULTS.txt.
