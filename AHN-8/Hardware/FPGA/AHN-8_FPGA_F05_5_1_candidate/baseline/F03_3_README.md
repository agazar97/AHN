# AHN-8 FPGA F.0.3.3 - vendor timing model comparison
Target: Tang Nano 9K GW1NR-LV9QN88PC6/I5; existing Gowin V1.9.11.03 Education IP.
**Diagnostic build, not timing sign-off. Do not program as a verified release.**

## Run first
1. Extract this archive into a new directory. Open AHN8_F03_3.gprj.
2. Keep the included generated IP and PLL unchanged. They target this device.
   Do not add the _tmp.v or simulation .vo files alongside the synthesis files.
3. Keep the top module ahn8_tang9k_psram_top; use GowinSynthesis, default
   place and route algorithms, timing driven and hold correction enabled.
4. Synthesize and run Place & Route. ZIP impl/pnr and impl/gwsynthesis.
   Send the ZIP, including the logs and *_tr_content.html. If any constraint
   or clock fails to resolve, send the log without deleting the constraint.
5. For a useful controlled comparison, copy
   constraints/profiles/reference_without_group.sdc.example over
   constraints/tang9k_psram.sdc (do not change the linked filename), rerun
   Place & Route and archive the new reports separately.
   strict_inferred_f032.sdc.example restores the prior strict comparison.

## What changed
Only the timing configuration, documentation and project filename changed.
All RTL, simulation sources, ROMs, physical constraints, user-generated IP
and PLL are identical to the validated F.0.3.1 source package.
The user IP is still fixed at 81 MHz memory and 40.5 MHz user frequency.
The system input is 27 MHz; the CPU design is unchanged.

The 2026 standard HS dual-channel reference uses separate base clocks on
the actual clock nets and an asynchronous clock-group constraint between
the PHY and user clocks. We reproduce that analysis model at 27 / 81 / 40.5
MHz, using the net names memory_clk and mem_clk in our F.0.3.2 clock resource
report. The current hardware still derives both clocks from one PLL. This
model is a diagnostic; it must not be interpreted as physical asynchronous
clocking or proof that crossings are safe. No system-to-memory clock-group
cut or blanket false-path constraint has been added. Related-clock analysis
may nonetheless disappear because clocks are declared independently.

Our previous 15 ns request and response bundled-data path limits, targeted
hold-only exceptions, and the 10 ns limit and first-stage hold-only exception
on the response toggle are retained. The next report must show ALL three
max-delay constraints active AND actual timed paths with positive slack.
The 2-stage synchronizer and all same-domain checks remain required.

## Why this is not sign-off yet
The 2026 reference uses IP version 2.1 (template header) in V1.9.12.02,
with cmd_rdy outputs and temperature/delay adjustment. The earlier installed
IP does not expose cmd_rdy and its generated simulation netlist differs.
The reference is also for GW1NR-LV9LQ144PC6/I5 rather than QFN88.
Its reports show zero setup and hold violations but its P&R log warns
TA1117 (relationship between reference and each memory clock cannot be
calculated) and PR1014 (clock routing). The reference's async grouping
explicitly removes cross-clock analysis between PHY and user logic.
Neither a clean report with those paths excluded nor the newer reference
is a vendor approval for our specific old generated core.

Acceptance before sign-off:
- Confirm correct clocks, no unexplained or unconstrained clocks.
- Review actual path coverage (including recovery, removal and calibration)
  compared with strict F.0.3.2, not just zero-violation counters.
- All three explicit mailbox max-delay reports have actual paths and pass.
- Obtain matching-version vendor timing guidance or establish a correct
  related-clock timing model for remaining PHY paths. If necessary use a
  newer supported IP regenerated for QFN88; do not copy LQ144 IP binaries.
- Run full 8 MiB BIST and repeated cold/warm reset on physical hardware.

See validation/F03_3_reference_comparison.txt for the evidence and
baseline/F03_1_README.md for the previous release and source test details.
