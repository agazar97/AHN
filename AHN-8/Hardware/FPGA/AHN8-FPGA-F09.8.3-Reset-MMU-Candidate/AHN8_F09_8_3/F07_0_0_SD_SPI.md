# AHN-8 F07.0.0 | microSD SPI and sector buffer

Open **AHN8_F07_0_0.gprj** in a clean extraction. Use the same GW1NR-9C device, speed grade and build settings as F06.2.0d. Select ahn8_tang9k_f04_top. Rebuild synthesis and place & route, then retain the PNR directory and synthesis log.

**Scope** — This first hardware test checks a 512-byte RAM window and sends only the card reset command CMD0. It can detect the SPI idle reply. It cannot initialize the card to READY, determine capacity, read or write physical sectors, load the BIOS or raise storage interrupts. No SD data write command is present. The audio and sprite demo still starts without a card.

## What to try

1. Check the build first. The previous timing-clean project used 7041 logic units, 3261 registers, 3883 CLS and 24 of 26 BSRAMs. The standalone memory mapping check used one SPX9. Expect 25 BSRAMs if Gowin maps the rest as before. Inspect the sector array if resources jump. Check all clock definitions and zero violated endpoints, including recovery and removal on the four HDMI lanes. The smallest previous margin was +0.491 ns.
2. On the board, start without a card and let the existing memory test finish. The audio and sprite demo should give logical LED code 0x2A. Power down, insert a test microSD in the Tang Nano 9K socket and repeat. A valid CMD0 idle reply should change the successful code to 0x3A. A guest warm reset repeats the probe.
3. LED numbers below use the logical display value before active-low inversion. A set bit lights its LED. The FPGA pin order from bit 0 to bit 5 is 10, 11, 13, 14, 15, 16. The indicator on pin 15 distinguishes the two successful codes. The A25 activity output is an unstretched sub-millisecond bus pulse and can be hard to see by eye.
4. Save the new PNR ZIP, including *_tr_content.html. The included timing helper reads a ZIP or timing HTML. Review placement and missing endpoints in Gowin even if it exits cleanly.

| Logical LEDs | Meaning |
| --- | --- |
| 0x3A | Guest diagnostics passed and CMD0 returned R1 = 0x01 |
| 0x2A | Guest diagnostics passed without a confirmed idle reply. No card, timeout and unexpected R1 all fit this result |
| 0x15 | Guest diagnostic failure, including a failed sector RAM test |
| All flashing | Core hardware fault |

## Physical interface

| Signal | Package pin | Standard | Direction |
| --- | ---: | --- | --- |
| sd_sclk | 36 | LVCMOS33 | Output |
| sd_mosi | 37 | LVCMOS33 | Output |
| sd_cs_n | 38 | LVCMOS33 | Output |
| sd_miso | 39 | LVCMOS33 | Input with pull-up |
| sd_activity | 81 | LVCMOS18 | A25 activity output |

The A25 carrier leaves the four on-module TF signals open at J3. The expansion SPI bus uses other pins. Pin assignments follow A25 FPGA_socket_pinmap.csv and the [Tang Nano 9K schematic](https://dl.sipeed.com/fileList/TANG/Nano%209K/2_Schematic/Tang_Nano_9k_3672_Schematic.pdf). Verify the bank voltages against the actual module revision before use.

The 27 MHz domain runs the entire controller. SCLK is a registered output, with 35 clocks per half-period (about 386 kHz within bytes). Mode 0 shifts MSB first. MISO enters a two-register synchronizer. No PLL, generated internal clock or timing exception was added. The existing SDC covers internal timing. Board-level SPI setup and hold still need hardware verification.

For a logic analyzer, expect 80 clocks with CS and MOSI high, then CS low and bytes 40 00 00 00 00 95 in hex. The controller sends FF while looking for an R1 with bit 7 clear for up to 16 bytes. It releases CS and clocks one extra FF byte. The card stays idle after a successful probe. This implementation has no hot-plug detection.

## Studio v2.3.2 interface at this milestone

| Address | Access | Behavior |
| --- | --- | --- |
| F500 | Write | 1 runs the initial CMD0 portion of INIT. 2 and 3 return NotInitialized. Other values return Unsupported. Reads return FF |
| F501 | Read and write-one-to-clear | Bit 0 busy, 1 ready (always 0 here), 2 done, 3 failed. Write 04 or 08 to clear the corresponding flag |
| F502 | Read/write | Stores bits 0 and 1. Interrupts and physical writes remain disabled regardless of this register |
| F503 | Read | 0 none, 2 not initialized, 3 unsupported, 6 timeout, 7 unexpected R1 |
| F504–F507 | Read/write | 32-bit LBA, least significant byte first |
| F508–F50B | Read | Capacity in sectors, zero until full initialization |
| F50C–F5FF | Reserved | Reads FF, writes ignored |
| F600–F7FF | Read/write | One 512-byte synchronous RAM. Reads return FF and writes are ignored while busy |

INIT deliberately completes with status 0C even after a valid CMD0 reply. Error 03 means the remaining initialization steps are unsupported in this version. R1 = 01 is latched separately for the board LED. An absent card normally times out with error 06. Command and LBA writes are ignored while busy. The MMU accepts writes only on commit. Cold and guest resets abort the transfer, deselect the card and scrub RAM over 512 system clocks. The diagnostic then writes test patterns at F600, F6FF, F700 and F7FF before triggering the probe and continuing the previous demo. The CPU result port still reports 2A on normal success.

## Reproduction and limits

The board ROM starts from the original F06.2.0d image in demo/reference_f0620d. The builder checks its hash, preserves the 0010 reset vector tested by the original demo, replaces its three-byte SETSP with a jump to the appended routine, restores SETSP there and resumes at 0013. The rebuilt image, listing and source are included.

Run from the project directory with Python 3, Bash, Verilator 5.054 and a C++20 compiler. The ROM rebuild is optional.

```sh
python tools/build_sd_probe.py
python tools/check_clock_binding.py
bash tools/run_sd_tests.sh
bash tools/run_mmu17.sh
bash tools/run_tests.sh
bash tools/run_hdmi_reset.sh
bash tools/run_audio_tests.sh
yowasp-yosys -s tools/check_sd_ram.ys
python tools/check_psram_timing.py path/to/pnr.zip
```

See validation/F0700 for current results. Other validation files and version notes are historical. The direct MMU test drives card replies at the SPI pins and checks all 512 bytes, byte timing, command framing, stalled requests, errors, busy masking and four reset phases. The integrated CPU tests use behavioral PSRAM, a reduced integration BIST, no card on cold boot and a simulated idle reply on warm boot, with nominal and delayed memory responses. The separate engine test covers all 8 MiB. The reset tests use clock and serializer substitutes. Lint retains the existing MMU width and timer case warnings.

The optional Yosys 0.72 script stops after memory and register mapping, before LUT mapping. It checks the standalone SD block only. The package includes no new Gowin bitstream or board qualification. Keep F06.2.0d as the timing-clean fallback until the new route is reviewed.
