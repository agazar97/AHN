# AHN-8 F09.1.0 — CPU execution control candidate

Complete Tang Nano 9K project based on the timing-clean routed F09.0.2.
Adds debugger HALT and RESUME using the existing CPU instruction-boundary hold.
The CPU RTL, MMU, memory system, peripheral RTL, PLL clocks, pin constraints,
SDC and HDMI reset timing implementation are unchanged. Only the monitor,
core wrapper and top-level debugger connections are changed in the active RTL.

## Build in Gowin

1. Extract the entire ZIP into a fresh directory, open AHN8_F09_1_0.gprj.
2. Select top ahn8_tang9k_f04_top, device GW1NR-LV9QN88PC6/I5 and the
   previous synthesis and routing options. Enable Use SSPI as regular IO for
   P56 and retain JTAG. Clean & Rerun All.
3. Save synthesis and full PNR reports. Run
   `python tools/check_route.py impl/pnr` and
   `python tools/check_psram_timing.py impl/pnr/AHN8_F09_1_0_tr_content.html`
   (both accept a one-build ZIP).
4. Confirm zero violations and clock/pin/constraint coverage. Inspect the
   new debugger_hold to CPU boundary logic and boundary/status capture
   paths, the previously tight audio reset path, PSRAM and all serializer
   reset pins. Keep R2C40 and the three R18C3 placement requests.
5. The prior F09.0.2 project is a validated routing fallback. F09.1.0 is a
   source candidate; no new bitstream or board qualification included.

## Routed baseline from pnr(20261226-234550).zip

| Resource | F09.0.2 | Total | Free |
| --- | ---: | ---: | ---: |
| Logic | 7942 | 8640 | 698 |
| CLS | 4240 | 4320 | 80 |
| Registers | 3553 | 6771 | 3218 |
| BSRAM | 25 | 26 | 1 |

Zero setup- and hold-category violated endpoints. Worst setup +0.043 ns,
hold +0.560 ns, recovery +0.301 ns, removal +0.874 ns. The narrow audio
reset setup margin requires special attention after rerouting. No change to
timing constraints or addition of clocks. New resource usage is not a measured
Gowin result. The design adds one persistent request register, two snapshot
bits, a command decode, status logic and one hold OR; no new memory or
CPU execution states. Packing may change elsewhere.

## Try it on hardware

After Gowin programming and selecting the BL702 USB-UART COM port (not the Pico
port), install pyserial once:
```sh
python -m pip install pyserial
python tools/ahn8_debug.py --list
python tools/ahn8_debug.py --port COM5
python tools/ahn8_debug.py --port COM5 --halt
python tools/ahn8_debug.py --port COM5 --watch
python tools/ahn8_debug.py --port COM5 --resume
```
Replace COM5 with the actual port. INFO F09.1.0 should advertise capabilities
0x07. After HALT, requested and halted are both true, and ordinary guest
execution pauses while the display/audio/peripherals continue. RESUME clears
both flags but does not force the architectural HALT mode to run. The halt
persists across client disconnect and guest warm reset; only RESUME or system
reset clears it. Confirm the status shows bit 7 asserted before considering
the CPU held. A fault or reset can prevent confirmation. Commands do not
depend on the guest running. No single-step or register access yet.

## Local validation

Fresh logs in validation/F0910. Reproduce with Verilator 5.054/C++20:
```sh
python tools/check_clock_binding.py
bash tools/run_debug_tests.sh
python tools/test_debug_cli.py
bash tools/run_tests.sh
bash tools/run_cpu16.sh
bash tools/run_hdmi_reset.sh
```

UART tests cover all unsupported commands, flags, CRC and malformed requests,
immediate retry and cold reset. Directed CPU test stalls each byte of a
two-byte store during a pending halt, checks exactly-once completion and frozen
architectural state, NMI/IRQ deferral, and guest HALT preservation. Full CPU
comparison covers opcode/selector combinations and randomized hold/stall cases.
Core integration exercises independent clocks, CPU stop/resume, live timer
and physical memory debug client, and warm reset while held. Full PSRAM engine
BIST uses behavioral memory; board-top reset simulation substitutes physical
clock and serializer primitives. Neither substitutes for routing, actual PLL
and DDR timing, electrical UART verification or physical hardware testing.
Historical notes and validation directories describe their own revisions.
See F09_1_0_PROTOCOL.md for full wire semantics and retry limitations.
