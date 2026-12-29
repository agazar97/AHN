# AHN-8 F09.0.0 — USB-UART debugger identification candidate

Full Gowin source project based on the user-validated F08.1.0 routing baseline.
The existing audiovisual/SD/input demonstration is still the reset program.
This milestone adds a read-only PC monitor; it performs no CPU execution
control, guest memory access, or writes. Studio integration remains future work.

## Build and validate in Gowin

1. Extract the complete archive to a clean directory, open **AHN8_F09_0_0.gprj**,
   select GW1NR-LV9QN88PC6/I5 and top ahn8_tang9k_f04_top.
2. Keep the successful F08.1.0 project options, CST and SDC. Under Project >
   Configuration > Place & Route > Dual-Purpose Pin enable **Use SSPI as regular
   IO** for the existing Pico link on P56. Leave JTAG enabled. Clean & Rerun All.
3. Review the pin report, logic/CLS utilization, BSRAM and all timing checks.
   The new monitor runs on the existing 27 MHz system clock; no new clock or
   timing exception was added. Verify the input synchronizer and normal
   timing between its stages. The route checker accepts impl/pnr or a ZIP
   containing a single build: `python tools/check_route.py impl/pnr`.
4. Preserve F08.1.0 as a known-routed fallback. Do not treat this candidate as
   accepted until Gowin confirms fit, pin assignment and timing closure.

| F08.1.0 prior Gowin report | Used | Total |
|---|---:|---:|
| Logic | 7932 | 8640 |
| CLS | 4206 | 4320 |
| Registers | 3510 | 6771 |
| BSRAM | 25 | 26 |

Prior worst slack in ns: setup +1.437, hold +0.562, recovery +0.491,
removal +0.875. These are historical results from the user's F08.1.0 report,
not measurements of F09.0.0.

## New interface

The Tang Nano 9K's BL702 USB-UART uses P17 (FPGA TX output) and P18 (FPGA RX
input), both LVCMOS33, following the [Sipeed reference UART constraints](https://github.com/sipeed/TangNano-9K-example/blob/main/uart/src/top.cst).
The Pico link remains on P56/P57 at 1 Mbaud. The debugger link uses 115200 baud,
8N1 with no flow control (234 fabric clocks per bit, approximately 115385 baud).
The monitor resets only with the FPGA system reset and can answer before memory
initializes or following a memory failure. Guest warm reset does not reset it.

## PC tool and first board test

The included `tools/ahn8_debug.py` is a standalone CLI for Windows or Linux.
Install Python 3 and pyserial on the host. Connect the Tang Nano via USB-C,
select SRAM programming in Gowin Programmer and program the new .fs. Close
the programmer if it holds the serial port, and locate the BL702 COM port:

```powershell
python -m pip install pyserial
python tools/ahn8_debug.py --list
python tools/ahn8_debug.py --port COM5
python tools/ahn8_debug.py --port COM5 --watch
```

Replace COM5 with the actual board's serial port. Ctrl+C exits watch mode.
Expected output (illustrative, depends on actual board state):

```
AHN-8 F09.0.0 | protocol 1 | 128 banks | capabilities 0x03
Memory initialized=True | fault=False | guest reset=False | SD ready=False | CPU mode=run
```

An HDMI monitor should still display the original demo. The SD read diagnostic
can still run on the onboard TF slot. No SD write occurs in the demo. Test without
a card first, then with a spare SDHC card. Monitor memory initialization, fault,
and warm reset using watch mode. CPU mode is the guest's architectural mode;
it is not a debugger-halted status. Memory initialization may take time.
If serial and JTAG access conflict, close the serial client and reconnect USB
before programming. Neither the carrier PCB nor the RP2040 is required for
the first UART/HDMI/SD tests. No Pico reflash is required.

## Wire protocol

See F09_0_0_PROTOCOL.md for precise bytes and capability flags. This revision
uses the architecture document's proposed sync, header and CRC format.
Only zero-length request payloads are accepted. INFO (01) and STATUS (0B)
are implemented. Other valid zero-length command requests receive status 06
(unsupported). Bad CRC, unsupported version, nonzero request length, and response
direction frames cannot execute anything. Only one request is outstanding.
Leave at least one UART character time after a response before sending another
request (the CLI uses 2 ms). Retry after at least 110 ms of idle on malformed
requests; status is sampled afresh because both operations are idempotent.

## Resource and verification

The monitor has no RAM array, extra block RAM request, PLL or DSP. It shares the
bit timer, shifter, frame counter and byte CRC datapath between RX and TX.
Yosys 0.52 standalone GW1N mapping with -nowidelut estimates 262 LUT1–4,
38 ALU cells and 81 flip-flops. Default mapping estimates 567 LUT1–4,
372 wide mux cells, 38 ALU and 81 flip-flops. These separate synthesis cell
counts are not a prediction of occupied CLS. With only 114 CLS free on the
previous routed build, there is a real risk of failing fit; do not assume the
remaining logic-unit count directly determines placement feasibility.
The next step on a fit failure is another narrowly targeted resource pass.

New verification logs are in validation/F0900. The UART pin-level simulation
passed all 12 INFO baud/sequence cases, 64 STATUS snapshots, all 126 unsupported
zero-length command IDs, bad CRC, wrong direction, noise, timeout, break,
repetition and reset cases. Four Python host protocol tests passed. Full top-level
lint with vendor stubs passed (retains the prior MMU width and timer case
warnings). The actual top's reset wrapper passed 27,754 HDMI checks and 162 PSRAM
reset scenarios. The original guest, CPU, PSRAM, graphics, APU, SD, Pico firmware
and timing constraints are unchanged; earlier validation logs are historical.

```sh
python tools/check_clock_binding.py
python tools/test_debug_cli.py
bash tools/run_debug_tests.sh
bash tools/run_hdmi_reset.sh
```

The included simulation harness uses Verilator 5 with a C++20 toolchain.
There is no new Gowin bitstream or physical board qualification in this source
archive. F09.1.0 will add safe instruction-boundary HALT, RESUME, STEP and RESET.
