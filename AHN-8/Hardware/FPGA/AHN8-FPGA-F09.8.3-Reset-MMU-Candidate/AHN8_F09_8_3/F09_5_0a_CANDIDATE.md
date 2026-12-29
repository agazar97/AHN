# AHN-8 FPGA F09.5.0a — staged debugger register write, area candidate

Open **AHN8_F09_5_0a.gprj** in Gowin. This source release addresses the
reported F09.5.0 placement failure (PR0003, 28 equivalent LUT/MUX/ALU
unplaced). F09.4.1 remains the last successfully routed baseline.

## Optimization
* Retain WRITE_REG for all eleven targets: R0–R7, PC, SP and FLAGS.
* Reuse the CPU instruction operand registers and normal execution
  writeback instead of adding independent register write mux paths.
  First qualified edge stages a private operation in op/sel/lo/hi.
  Second qualified edge applies it at BOUND and acknowledges it.
* No guest instruction fetch, bus transfer, retirement or guest mode
  change. PC/SP remain atomic 16-bit updates. Invalid, reset or
  abandoned preparation is rejected. Prepare expires after one edge.
* UART range tests use bit predicates instead of arithmetic compares;
  register readback uses one shared byte selector for RF, PC and SP.
* Keep all external protocol fields identical to F09.5.0: numeric INFO
  remains 09 05 00 with FF capability byte. Existing host CLI works.
* All pin assignments, constraints, clocks, PSRAM reset PRIMARY request,
  generated IP and other functional subsystems remain unchanged.

## Local mapping comparison

Standalone Yosys synth_gowin -nowidelut mapping (not Gowin PnR).
The CPU top includes the ALU via synthesis flattening. All top outputs
are retained, including debug/test signals unused on the board.

| Module | F09.5.0 LUT | F09.5.0a LUT | F09.5.0 ALU | F09.5.0a ALU |
| --- | ---: | ---: | ---: | ---: |
| CPU | 1354 | 1315 | 263 | 256 |
| UART | 501 | 500 | 62 | 53 |
| Total | 1855 | 1815 | 325 | 309 |

40 LUT + 16 ALU = 56 fewer mapped cells in this isolated comparison,
not an estimate of CLK/CLS packing or a guarantee of placement.
No new physical FPGA utilization or timing measurement is available.
The added staged control changes CPU timing paths; rerun timing.

## Last routed baseline F09.4.1 (Gowin)

Logic 8308/8640, CLS 4288/4320, registers 3603/6771, BSRAM 25/26.
Setup +0.503 ns, hold +0.479 ns, recovery +0.524 ns, removal +1.713 ns.
Zero violating endpoints. Only 32 CLS free. F09.5.0 did not place.

## Build and accept
1. Extract the full ZIP; use AHN8_F09_5_0a.gprj and the same
   GW1NR-LV9QN88PC6/I5 settings (SSPI as regular IO for P56, JTAG retained).
2. Clean & Rerun All. Confirm resource fit, no constraint errors,
   bitstream generation, positive setup/hold/recovery/removal slack
   and zero timing violations. Save synthesis and full PnR reports.
3. Verify PSRAM reset PRIMARY binding and inherited clock/reset paths:
   
```sh
python tools/check_route.py impl/pnr
python tools/check_reset_routing.py impl/pnr
python tools/check_psram_timing.py impl/pnr/AHN8_F09_5_0a_tr_content.html
```

4. If routing passes, retain F09.4.1 as rollback. On real hardware
   initially use a disposable test program, confirm halt, edit registers,
   verify readback, restore values as needed, and single-step to check
   execution.

## Validation

Fresh logs in validation/F0950a: UART regression, CPU boundary and
register tests, reference equivalence, end-to-end serial integration,
8 MiB PSRAM/core regression with four asynchronous clock configurations,
HDMI/PSRAM reset sequencing and Python host CLI, plus area mapping logs
and structural checks. Prior version logs are retained separately.
No physical board tests or proprietary Gowin PnR were performed here.
