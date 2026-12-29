# AHN-8 F09.2.0 — CPU single-step candidate

Full Tang Nano 9K project based on routed F09.1.0. Adds STEP and STEP_STATUS
to the existing USB-UART monitor. The CPU RTL, MMU, memory system, peripheral
RTL, PLL/clock definitions, HDMI reset implementation and pin/timing
constraints are unchanged. Only the debugger monitor, core wrapper and
top-level wiring change in the active RTL.

## Build in Gowin

1. Extract the entire ZIP into a clean directory, open AHN8_F09_2_0.gprj.
2. Select top ahn8_tang9k_f04_top, device GW1NR-LV9QN88PC6/I5 and the
   previous synthesis and routing options. Enable Use SSPI as regular IO for
   P56 and retain JTAG. Clean & Rerun All.
3. Save synthesis and full PNR reports. Run
   `python tools/check_route.py impl/pnr` and
   `python tools/check_psram_timing.py impl/pnr/AHN8_F09_2_0_tr_content.html`
   (both accept a one-build ZIP).
4. Confirm zero violations and clock/pin/constraint coverage. Inspect
   STEP release to CPU boundary, token comparator, boundary-result feedback,
   audio reset, PSRAM and all serializer resets. Keep R2C40 and R18C3
   placement requests unchanged.

## Routed F09.1.0 baseline

| Resource | F09.1.0 | Total | Free |
| --- | ---: | ---: | ---: |
| Logic | 8015 | 8640 | 625 |
| CLS | 4248 | 4320 | 72 |
| Registers | 3556 | 6771 | 3215 |
| BSRAM | 25 | 26 | 1 |

Previous report pnr(20261226-235854).zip: zero setup/hold category failures,
worst setup +0.413 ns, hold +0.562 ns, recovery +0.541 ns, removal +1.258 ns.
F09.2.0 uses the existing CPU BOUND mechanism and UART CRC/byte engine, adds
a one-cycle step pulse, small result state and an 8-bit replay token. No new
CPU execution states, BSRAM or timing exceptions. Actual utilization and
timing are pending Gowin. F09.1.0 remains the timing-clean fallback.

## Hardware test

After programming use the actual BL702 COM port, not the Pico UART:

```sh
python -m pip install pyserial
python tools/ahn8_debug.py --list
python tools/ahn8_debug.py --port COM5 --halt
python tools/ahn8_debug.py --port COM5 --step
python tools/ahn8_debug.py --port COM5 --step-status
python tools/ahn8_debug.py --port COM5 --resume
```

INFO should advertise F09.2.0, capabilities 0x0F. STEP requires a confirmed
debugger halt and architectural RUN mode. It normally executes one
instruction, but if an interrupt is eligible, it stops at the interrupt
vector before executing the handler. Status reports completion or abort.
The persistent hold remains active; peripherals continue throughout.
Guest HALT/illegal mode rejects new STEP requests. Token-based duplicate
protection covers ordered retransmissions within the same connection/epoch,
not arbitrary delayed replay after wrap or system reset. See full protocol
in F09_2_0_PROTOCOL.md. On uncertainty, inspect --step-status before
another STEP.

## Local validation

Fresh logs under validation/F0920. Reproduce with Verilator 5.054/C++20:

```sh
python tools/check_clock_binding.py
bash tools/run_debug_tests.sh
python tools/test_debug_cli.py
bash tools/run_tests.sh
bash tools/run_hdmi_reset.sh
```

Core integration verifies 12 consecutive single-instruction steps in each
of four independent system/memory clock configurations, checking retirement,
PC and SP stability between steps. Directed CPU test exercises stalled word
store, NMI entry, RETI and IRQ entry with the one-edge release. UART tests
cover all step tokens, wrap, invalid CRC, retry, busy, stale and reset cases.
The prior F09.1.0 full CPU regression is historical (CPU RTL unchanged).
PSRAM BIST uses behavioral memory; board-top reset simulation substitutes
physical clocks and serializers. They do not prove physical timing or
electrical correctness; no new Gowin bitstream or board qualification included.
