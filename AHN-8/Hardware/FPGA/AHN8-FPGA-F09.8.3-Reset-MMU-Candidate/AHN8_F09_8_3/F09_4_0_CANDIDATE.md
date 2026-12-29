# AHN-8 F09.4.0 — physical memory inspection candidate

Full Tang Nano 9K Gowin project based on routed F09.3.0. Adds debugger
READ_MEM, a CRC-checked, debugger-halted, read-only physical PSRAM byte
request through the existing arbiter and CDC mailbox. The existing byte
selector is shared by the CPU and debugger using the arbiter's accepted
address. Debugger writes are hard-wired disabled at the board top.
No additional BSRAM, IRQ source, CPU instruction, MMU register, or pin.

## Build in Gowin

1. Extract the entire ZIP into a clean directory and open AHN8_F09_4_0.gprj.
2. Select top ahn8_tang9k_f04_top, device GW1NR-LV9QN88PC6/I5, and the
   previous synthesis and routing options. Enable Use SSPI as regular IO
   for P56; retain JTAG. Clean & Rerun All.
3. Save both synthesis and PNR reports. Run
   `python tools/check_route.py impl/pnr` and
   `python tools/check_psram_timing.py impl/pnr/AHN8_F09_4_0_tr_content.html`.
4. Check zero timing violations and full clock/pin/constraint coverage.
   Inspect CPU and debug memory-response/arbiter paths, PSRAM timing,
   audio and HDMI reset timing and placement R2C40/R18C3.

## Routed F09.3.0 baseline

| Resource | F09.3.0 | Total | Free |
| --- | ---: | ---: | ---: |
| Logic | 8261 | 8640 | 379 |
| CLS | 4273 | 4320 | 47 |
| Registers | 3573 | 6771 | 3198 |
| BSRAM | 25 | 26 | 1 |

Previous report pnr(20261227-132504).zip: zero setup/hold category failures,
worst setup +0.662 ns, hold +0.479 ns, recovery +0.541 ns, removal +1.301 ns.
F09.4.0 is a source candidate, not a routed release. The added address
register, request state and activated arbiter multiplexer may exceed the
very small CLS headroom. New utilization and timing must be measured, not
estimated from simulation. F09.3.0 remains the known routed fallback.

## Hardware test

Use the actual BL702 COM port:

```sh
python -m pip install pyserial
python tools/ahn8_debug.py --list
python tools/ahn8_debug.py --port COM5 --halt
python tools/ahn8_debug.py --port COM5 --regs
python tools/ahn8_debug.py --port COM5 --mem 0x010000 --count 32
python tools/ahn8_debug.py --port COM5 --step
python tools/ahn8_debug.py --port COM5 --resume
```

INFO should advertise F09.4.0, capabilities 0x3F. Memory reads require
confirmed debugger halt and no pending STEP, are physical addresses
0x000000–0x7FFFFF, and have no automatic halt or resume. The CLI
reads one byte per request; ranges of up to 4096 bytes are supported.
This is PSRAM inspection, not CPU logical address-space/MMIO/ROM
inspection. Other peripherals can continue operating; multiple byte
requests are not an atomic snapshot. See F09_4_0_PROTOCOL.md.

## Validation

Fresh local results under validation/F0940. Reproduce using Verilator
5.054/C++20, Python 3:

```sh
python tools/check_clock_binding.py
bash tools/run_debug_tests.sh
python tools/test_debug_cli.py
bash tools/run_tests.sh
bash tools/run_hdmi_reset.sh
```

Behavioral simulation uses physical clock/serializer and PSRAM models.
It cannot establish physical board operation or Gowin timing closure.
No new bitstream is included.
