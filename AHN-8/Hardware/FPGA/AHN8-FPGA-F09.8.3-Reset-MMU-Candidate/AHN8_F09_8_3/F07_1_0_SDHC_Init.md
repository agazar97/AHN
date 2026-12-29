# AHN-8 F07.1.0 | SDHC initialization and capacity

Open **AHN8_F07_1_0.gprj** from a clean extraction. Use **ahn8_tang9k_f04_top** and the existing GW1NR-9C device (GW1NR-LV9QN88PC6/I5). Run synthesis and place & route with the F07.0.0 settings. This is a source candidate. Gowin routing and physical card tests are outstanding.

The boot demo still checks the sector RAM, writes INIT once, and continues independently of the card. INIT now performs SDHC discovery and verifies capacity. The sector buffer survives INIT. No physical sector reads, writes, filesystem, boot from SD, storage IRQ or hot-plug detection are implemented.

## First checks in Gowin

1. Confirm all 35 project references resolve. Compare the report with the **previous F07.0.0** build below. That build had 345 CLS and one BSRAM free. Check CLS first. The standalone mapping test for this candidate still maps the buffer to one SPX9.
2. Check setup, hold, recovery and removal, including HDMI serializer reset on all four lanes. Confirm the five generated clocks and inspect unmatched constraints. The CST, SDC, PLLs, PSRAM engine, demo ROM and device selection are unchanged. No timing exceptions were added.
3. Save the synthesis log and zip the PNR directory including the timing HTML. The optional helper accepts that ZIP via python tools/check_psram_timing.py path/to/pnr.zip. Inspect the full report even if the helper passes.

| Previous build only | F07.0.0 routed result |
| --- | --- |
| Logic, registers | 7,187 / 8,640 and 3,345 / 6,771 |
| CLS, BSRAM | 3,975 / 4,320 and 25 / 26 |
| Setup, hold | +1.196 ns and +0.361 ns |
| Recovery, removal | +0.491 ns and +1.110 ns |

## Board check

Start with the Tang Nano 9K socket empty, let the memory test complete and look for the audio and sprite demo. Power down, insert a known-good 4–32 GB microSDHC card and repeat. No particular filesystem or image is needed. Allow up to five seconds after the demo starts. A guest warm reset repeats the test. The status LED can change while the demo runs.

| Logical LED code | Interpretation |
| --- | --- |
| 0x2A | Guest diagnostics passed. Card initialization is pending or failed, including no response |
| 0x3A | Guest diagnostics passed and the controller has validated SDHC capacity |
| 0x15 | Guest diagnostic failure, including the sector RAM test |
| All flashing | Core hardware fault |

The active-low LED pins in bit order are 10, 11, 13, 14, 15, 16. Pin 15 distinguishes 0x3A from 0x2A. The guest FF00 diagnostic remains 0x2A on success. Card removal after success cannot clear READY until another INIT or reset.

Use the onboard TF slot with SCLK 36, MOSI 37, CS_n 38 and MISO 39 (pull-up), all LVCMOS33. The A25 activity output uses pin 81 at LVCMOS18. Check the actual module and bank voltages before hardware use. Activity covers the full INIT transaction and can be brief.

## Protocol and limits

One 27 MHz domain runs the controller. Mode 0 SPI uses 35 system clocks per half-period, about 386 kHz inside each byte. MISO passes through two registers. The CRC checker uses the same registered input samples and a clock enable. The CPU never waits for card readiness during reset.

| SPI step | Expected result |
| --- | --- |
| CS high, MOSI high | 80 initial clocks |
| CMD0 | Idle R1 = 01 |
| CMD8, argument 000001AA | Idle and matching R7 voltage and echo |
| CMD55 and ACMD41, argument 40000000 on ACMD41 | Repeat while idle, proceed on R1 = 00 |
| CMD58 | Powered up, high capacity and compatible 3.3 V supply range |
| CMD9 | FE token, 16 CSD bytes, valid trailing CRC16 |

Each command has a fixed CRC7 and ends with eight CS-high clocks. The controller waits up to 16 response bytes, 4096 CMD55/ACMD41 pairs and 8192 CMD9 token bytes. The retry budget allows at least 1.36 seconds at the shortest response length. Without a physical detect input, an absent card with MISO pulled high reports timeout.

CSD v2 must have READ_BL_LEN = 9 and end bit 1. The controller verifies the transfer CRC16 over all 16 bytes. It does not separately check the embedded CSD CRC7. Capacity in 512-byte sectors is (C_SIZE + 1) × 1024. This candidate accepts more than 2 GiB and at most 32 GiB to match the Studio v2.3.2 upper limit. It rejects nonzero C_SIZE bits 21 through 16 before publishing capacity. An exact 32 GiB result is 0x04000000 sectors. Marketed GB capacities generally differ from binary GiB values.

## MMIO for the current candidate

| Address | Behavior |
| --- | --- |
| F500 | Write 01 to start INIT. READ 02 and WRITE 03 return 02 before READY and 03 after READY. Other commands return 03. No card traffic on rejection |
| F501 | Bit 0 BUSY, 1 READY, 2 DONE, 3 FAILED. Write 04 or 08 to clear the respective event flag |
| F502 | Stores bits 0 and 1 for the future IRQ and write enables. Both functions are inactive |
| F503 | 00 success, 02 not initialized, 03 unsupported, 06 timeout, 07 I/O or integrity error |
| F504–F507 | Little-endian LBA register |
| F508–F50B | Read-only little-endian sector count, zero unless READY |
| F600–F7FF | 512 bytes of synchronous buffer RAM. Reset clears it. During INIT reads return FF and writes are ignored |

A new INIT clears READY and capacity immediately. Poll F501 until BUSY clears. Expect 06 on success or 0C on failure and read F503 for the cause. The last CS-high byte completes before READY and capacity become visible. Busy command and LBA writes are ignored. Unsupported commands after a successful INIT leave READY and capacity valid and report 0E in F501.

## Validation

Current logs are under validation/F0710. Earlier version notes and other validation directories are historical. Run from the project root using Bash, Python 3, Verilator (tested with 5.054), a C++20 compiler and optionally Yosys.

```sh
python tools/check_clock_binding.py
bash tools/run_sd_tests.sh
bash tools/run_mmu17.sh
bash tools/run_tests.sh
bash tools/run_hdmi_reset.sh
bash tools/run_audio_tests.sh
yosys -Q -s tools/check_sd_ram.ys
```

The SPI peer checks frame order, command arguments, CRC7, divider, dummy clocks and CS timing at the pins. The MMU test includes 43 starts, 22 failure cases, the full retry timeout, delayed replies, capacity boundaries, stalled accesses, buffer preservation and ten warm aborts. The integrated CPU tests cover a cold boot with no card and a warm boot with three ACMD41 attempts, both with normal and delayed memory responses.

The top-level lint run used vendor simulation stubs. Existing MMU width and timer case warnings remain. These tests do not establish routed resource use, external SPI margins or physical card compatibility.
