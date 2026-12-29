# F09.5.1b — audio reset timing candidate

See F09_5_1b_CANDIDATE.md for changes and current validation limitations. The following is historical F09.5.1a documentation.

# AHN-8 FPGA F09.5.1a — PSRAM CDC area recovery candidate

Open AHN8_F09_5_1a.gprj in Gowin. This candidate replaces failed F09.5.1
(PR0003, 19 LUT/MUX/ALU equivalents unplaced), using the successfully
routed F09.5.0a as its source baseline. F09.5.1 CPU/ALU changes are not
included. No functionality has been removed.

## Implementation
- The PSRAM engine already owns a 128-bit registered line cache. The
  integrated mailbox formerly copied that line to a second 128-bit
  memory-clock register, then captured it in the system domain. The
  extra memory-clock copy is removed in DIRECT_LINE mode.
- The cache is immutable after a successful read completes until a new
  command reaches the engine. With one outstanding request, the next
  command cannot be launched until the system-side capture completes.
  The original response toggle, 2FF synchronizer, two settling cycles
  and system-clock destination registers are retained.
- Error and write responses continue to return zero through a registered
  memory-domain response_zero flag. Error flag and response toggle
  are unchanged. Fault priority, response data lifetime, lock loss,
  warm-reset draining, timeout and request sequencing are unchanged.
- Common destination reset/enable control is explicitly factored out
  of the 128-bit data path, letting synthesis share the clear logic.
  DIRECT_LINE defaults off for standalone mailbox users. The integrated
  core enables it together with RAW_LINE. Do not use DIRECT_LINE on a
  backend that cannot hold its data until the round trip is complete.
- The existing line register has a keep attribute to assist constraint
  binding. The CPU, ALU, MMU, APU, video, SD, input, timers, debugger
  commands, physical pins and generated IP remain unchanged.

## Area proxy (isolated PSRAM engine + mailbox)
Local Yosys synth_gowin with and without wide LUTs, identical settings
and wrapper I/O, no vendor IP or full FPGA packing:

| Mapping | F09.5.0a LUT | F09.5.1a LUT | FF old/new | ALU old/new | Wide MUX old/new |
|---|---:|---:|---:|---:|---:|
| -nowidelut | 495 | 369 | 637 / 510 | 154 / 154 | 0 / 0 |
| default | 671 | 538 | 637 / 510 | 154 / 154 | 207 / 206 |

The reduction (126–133 LUTs and 127 FFs) appears in both local mappings.
These are not full-chip Gowin PnR results. F09.5.1 showed that even a
standalone LUT saving can fail to improve physical packing.
An MMU duplicate-address and an APU arithmetic trial were rejected:
they did not show a meaningful consistent LUT reduction.

## Timing change — required review
The active SDC is now constraints/tang9k_f0951a.sdc. It preserves all
existing constraints and adds 15 ns maximum data-path delays and
hold exceptions for cache line_data and response_zero to s_rsp_data,
the same bundled-data treatment as the existing response_payload.
The request/response toggle constraints and settling behavior are
unchanged. No whole-clock false paths or clock changes were added.
Verify each wildcard resolves in Gowin; inspect all 128 data endpoints,
the zero/error flag paths, constraints coverage and all timing categories.
The source register names may differ after Gowin mapping; if they do,
do not accept a report with unmatched constraints. Correct the names
using the actual mapped register hierarchy and rerun.

## Build and accept
1. Clean & Rerun All using GW1NR-LV9QN88PC6/I5 with SSPI regular IO enabled.
2. Share synthesis and PnR reports. F09.5.0a baseline:
   Logic 8403/8640, CLS 4303/4320, registers 3604/6771, BSRAM 25/26.
   Worst setup +0.783 ns, hold +0.363 ns, recovery +0.524 ns,
   removal +1.643 ns; zero endpoint violations; DDR reset on PRIMARY.
3. Run:
   ```sh
   python tools/check_route.py impl/pnr
   python tools/check_reset_routing.py impl/pnr
   python tools/check_psram_timing.py impl/pnr/AHN8_F09_5_1a_tr_content.html
   python tools/check_direct_cdc0951a.py impl/pnr/AHN8_F09_5_1a_tr_content.html
   ```
   The last checker requires reported constrained setup paths for all
   three launch groups but does not certify coverage of all bits.
4. Keep F09.5.0a as rollback; verify on hardware before final release.

## Validation
See validation/F0951a/RESULTS.txt and fresh logs. Reproduce with
tools/run_direct0951a.sh, tools/run_response_direct0951a.sh,
tools/run_tests.sh, tools/run_debug_memory_integration.sh,
tools/run_hdmi_reset.sh and tools/run_audio_tests.sh.
Local synthesis: python tools/compare_area0951a.py /path/to/AHN8_F09_5_0a
(requires pyosys). Earlier validation folders are historical.
