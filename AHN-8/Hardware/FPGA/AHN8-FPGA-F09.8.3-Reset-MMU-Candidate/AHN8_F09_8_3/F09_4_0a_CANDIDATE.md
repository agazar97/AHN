# AHN-8 F09.4.0a — debugger area optimization candidate

Conservative resource-only follow-up to the Gowin-routed F09.4.0.
No new instructions, ports, features, memory writes, wire commands or
packet format. Open AHN8_F09_4_0a.gprj. The debugger still identifies
as F09.4.0 / capability 0x3F on the wire, because the protocol build
fields are numeric and there is no protocol change.

## What changed

The CRC16-CCITT-FALSE byte engine previously used an indexed bit
selector (and index subtraction) connected to the existing RX/TX
shift register. The new implementation always consumes bit 7 and
rotates the existing byte left once per CRC clock, exactly eight
times. This restores the original byte before the next UART bit.
The UART starts and completes the same byte intervals; CRC seed,
feedback polynomial, bit order and counter are unchanged.

The register serializer, physical-memory address register, memory
arbiter and all remaining design modules are unchanged. More
aggressive response mux, address-register reuse and arbiter rewrites
were evaluated but not retained because the mapping comparisons did
not show a consistent saving. The objective here is to reduce risk
on an FPGA with only 17 free CLS, not add functionality.

## Local technology mapping (estimated, not Gowin PnR)

Yosys 0.72 / GW1N standalone debugger, identical target and commands:

| Mapping | F09.4.0 LUT1–4 | F09.4.0a LUT1–4 | Change |
| --- | ---: | ---: | ---: |
| synth_gowin -nowidelut | 470 | 460 | -10 |
| synth_gowin default | 786 | 723 | -63 |

Default-mode wide mux cell count: 412 -> 329. Both modes retain 124
mapped FF and 49 ALU. These are separate synthesis proxies and cannot
be converted directly into routed Gowin logic or CLS counts.
The originally desired 50–100 free CLS recovery is NOT established.
Only a real Gowin report can confirm actual headroom and timing.

Reproduce with `python tools/compare_area0940a.py` (set YOSYS to the
native Yosys executable if necessary). Original module sources in
sim/f0940 are for verification only, never included in the Gowin project.

## Last routed baseline — F09.4.0

| Resource | F09.4.0 | Total | Free |
| --- | ---: | ---: | ---: |
| Logic | 8376 | 8640 | 264 |
| CLS | 4303 | 4320 | 17 |
| Registers | 3603 | 6771 | 3168 |
| BSRAM | 25 | 26 | 1 |

Previous report pnr(20261227-141351).zip: zero setup/hold category
violations; worst setup +0.783 ns, hold +0.570 ns, recovery +0.305 ns,
removal +1.538 ns. F09.4.0 remains the known routed fallback.

## Build in Gowin

1. Extract the full archive in a clean folder and open AHN8_F09_4_0a.gprj.
2. Select top ahn8_tang9k_f04_top, device GW1NR-LV9QN88PC6/I5,
   previous routing options; enable Use SSPI as regular IO for P56,
   retain JTAG. Clean & Rerun All.
3. Save synthesis and place-and-route reports. Run
   `python tools/check_route.py impl/pnr` and
   `python tools/check_psram_timing.py impl/pnr/AHN8_F09_4_0a_tr_content.html`.
4. Confirm no violations, compare CLS headroom with F09.4.0, and
   inspect debugger CRC, CPU/PSRAM, audio and HDMI timing.
   Check constraint coverage and reset placements R2C40/R18C3.
   No F09.4.0a Gowin result or bitstream is included.

## Regressions

Fresh local tests under validation/F0940a, using Verilator 5.054/C++20:

```sh
python tools/check_clock_binding.py
python tools/test_debug_cli.py
bash tools/run_debug_tests.sh
bash tools/run_arbiter_0940a.sh
bash tools/run_tests.sh
bash tools/run_hdmi_reset.sh
```

UART tests now include every possible READ_MEM response byte, in
addition to the original CRC, malformed-packet, framing, sequence and
STEP wrap/retry tests. The core/PSRAM model and full board-top HDMI reset
simulations are regression checks, not electrical or board qualification.
The arbiter reference comparison is included for future optimizations;
its active RTL is byte-for-byte unchanged in this candidate.

See F09_4_0_PROTOCOL.md for the unchanged wire protocol and CLI usage.
