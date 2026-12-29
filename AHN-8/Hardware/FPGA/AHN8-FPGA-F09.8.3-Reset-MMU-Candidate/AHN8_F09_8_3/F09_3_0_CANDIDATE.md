# AHN-8 F09.3.0 — CPU register inspection candidate

Full Tang Nano 9K project based on routed F09.2.0. Adds coherent read-only
R0–R7, PC, SP, flags and mode inspection while debugger-held. CPU RTL,
memory system, MMU, peripherals, clocks, HDMI reset implementation,
pin assignments and timing constraints remain unchanged. The monitor
streams the existing CPU registers through its existing UART byte
selector and CRC unit; no register snapshot array or new BSRAM.

## Build in Gowin

1. Extract the complete ZIP into a clean directory, open AHN8_F09_3_0.gprj.
2. Select top ahn8_tang9k_f04_top, device GW1NR-LV9QN88PC6/I5, and the
   previous synthesis and routing options. Enable Use SSPI as regular IO for
   P56 and retain JTAG. Clean & Rerun All.
3. Save full synthesis and PNR reports. Run
   `python tools/check_route.py impl/pnr` and
   `python tools/check_psram_timing.py impl/pnr/AHN8_F09_3_0_tr_content.html`
   (both accept a one-build ZIP).
4. Confirm zero violations and clock/pin/constraint coverage. Inspect CPU
   register-to-debugger TX paths, CPU operational path timing, previous
   audio/PSRAM/HDMI resets and placement R2C40/R18C3.

## Routed F09.2.0 baseline

| Resource | F09.2.0 | Total | Free |
| --- | ---: | ---: | ---: |
| Logic | 8176 | 8640 | 464 |
| CLS | 4267 | 4320 | 53 |
| Registers | 3572 | 6771 | 3199 |
| BSRAM | 25 | 26 | 1 |

Previous report pnr(20261227-130841).zip: zero setup/hold category failures,
worst setup +1.189 ns, hold +0.490 ns, recovery +0.303 ns, removal +0.830 ns.
The new selector and one sticky validity bit are intended to minimize area;
actual synthesis packing may change significantly elsewhere. No measured
Gowin resource utilization or timing for F09.3.0 yet. F09.2.0 remains the
routing-validated fallback.

## Hardware test

After programming use the actual BL702 COM port:

```sh
python -m pip install pyserial
python tools/ahn8_debug.py --list
python tools/ahn8_debug.py --port COM5 --halt
python tools/ahn8_debug.py --port COM5 --regs
python tools/ahn8_debug.py --port COM5 --step
python tools/ahn8_debug.py --port COM5 --regs
python tools/ahn8_debug.py --port COM5 --resume
```

INFO should advertise F09.3.0, capabilities 0x1F. READ_REGS rejects running
or step-pending CPUs; inspect only after confirmed debugger halt. A trailing
validity byte protects against inconsistent reads interrupted by warm reset
or fault; the CLI rejects invalidated responses. The register file, PC, SP,
flags and CPU mode are read-only. The debugger does not automatically resume.
See F09_3_0_PROTOCOL.md for wire layout and limitations.

## Local validation

Fresh logs under validation/F0930. Reproduce with Verilator 5.054/C++20:

```sh
python tools/check_clock_binding.py
bash tools/run_debug_tests.sh
python tools/test_debug_cli.py
bash tools/run_tests.sh
bash tools/run_hdmi_reset.sh
```

UART tests cover all previous commands and STEP tokens, register byte
order, flags/mode, running/pending denial, reset invalidation even if
halt is restored, CRC rejection and a successful subsequent read.
Core integration checks actual architectural register and flag stability
while held and across each of 48 steps. Full PSRAM BIST behavioral model
and board-top reset simulation run with test substitutes for physical
clocks/serializers. These tests do not establish physical timing,
electrical interface operation or board qualification. No new bitstream
is included.
