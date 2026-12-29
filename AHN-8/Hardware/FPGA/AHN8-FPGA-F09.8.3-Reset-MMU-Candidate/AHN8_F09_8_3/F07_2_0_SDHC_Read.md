# AHN-8 F07.2.0 | SDHC single-sector reads

This candidate adds CMD17 to F07.1.0. The boot demo now reads sector zero after successful initialization. It never writes to the card. The CPU can request any in-range sector via the Studio storage registers. The code does not mount a filesystem, load programs from SD, issue card writes or generate storage interrupts.

**Verification status** — Simulation and a standalone memory mapping check are included. Neither F07.1.0 nor F07.2.0 has been routed in Gowin or tested on a physical card here. F07.0.0 remains the last routed baseline.

## When you return to the board

1. Extract the archive into a new directory. Open **AHN8_F07_2_0.gprj** with the existing GW1NR-9C device (GW1NR-LV9QN88PC6/I5) and **ahn8_tang9k_f04_top**. The project includes the updated demo ROM. No regeneration is needed.
2. Run synthesis and place & route with the previous settings. Check CLS, BSRAM and setup, hold, recovery and removal, including all four HDMI reset endpoints. F07.0.0 had 345 CLS and one BSRAM free. No new clocks, assignments or timing exceptions were added. Save the synthesis log and PNR ZIP with the timing HTML.
3. Start with the socket empty. After the memory test, expect the audio and sprite demo with logical LED code 0x2A. Power down, insert a known-good 4–32 GB microSDHC card and repeat. No special image is needed. A guest warm reset repeats the check. Allow several seconds for initialization on a slow card.

| Logical LEDs / FF00 | Meaning |
| --- | --- |
| 0x3B | Sector zero passed CRC16 and its last two bytes are 55 AA |
| 0x3A | Sector zero passed CRC16 with another ending. This is also a successful read |
| 0x1A | Initialization succeeded but the sector read failed |
| 0x2A | Guest diagnostics passed without a usable card. Includes absent card or failed initialization |
| 0x15 | Guest diagnostic failure, including the sector buffer RAM test |
| All flashing | Core hardware fault |

The logical LED values are shown before active-low inversion. Pins for bits 0 through 5 are 10, 11, 13, 14, 15 and 16. The 55 AA check is only a way to exercise the CPU data path. It cannot establish that a filesystem or partition table is valid. The diagnostic reads the physical card's first sector, even when disk images are stored as files on the card.

## Reading from AHN-8 software

All numbers in this register table are hexadecimal. Capacity and LBA are little-endian 32-bit sector counts and indices. A sector is 512 bytes.

| Address | Use |
| --- | --- |
| F500 | Write 01 to initialize or 02 to read one sector. Command 03 is disabled |
| F501 | Bit 0 BUSY, 1 READY, 2 DONE, 3 FAILED. Write 04 to clear DONE or 08 to clear FAILED |
| F502 | Stores bits 0 and 1. Neither IRQ nor physical write is enabled |
| F503 | 00 success, 02 not initialized, 03 unsupported, 04 out of range, 06 timeout, 07 I/O or CRC error |
| F504–F507 | LBA, least significant byte first |
| F508–F50B | Read-only capacity in sectors. Zero until initialization succeeds |
| F600–F7FF | CPU-visible sector buffer. Reads return FF and writes are ignored while BUSY |

1. Issue INIT and poll until BUSY clears. Check for 06 in F501. The controller supports block-addressed CSD v2 media above 2 GiB and up to 32 GiB.
2. Write the desired LBA below capacity and issue READ. For example, LBA 1 uses bytes 01 00 00 00 at F504–F507. Do not multiply by 512.
3. While reading, F501 is 03. Wait until BUSY clears and check DONE and FAILED. On 06 consume all 512 bytes through F600–F7FF. On failure inspect F503 before starting another command.
4. A timeout clears READY and capacity, giving status 0C. Initialize again before retrying. Other read failures preserve READY and capacity, giving status 0E. The previous buffer survives either kind of failure. A new accepted command clears the old event flags and error. Command and LBA writes are ignored while busy.

## Implementation

- The existing 27 MHz domain and slow SPI divider are unchanged. Mode 0 clocks at about 386 kHz inside bytes. A short-latency read takes about 11 ms. There is no fast transfer mode or hot-plug detection.
- The controller checks the requested LBA before asserting CS. It transmits 51, the four LBA bytes most significant first, then CRC7 and the end bit. The same serial CRC7 circuit now serves all initialization frames.
- The controller accepts a zero R1, waits for FE, receives 512 bytes and verifies the two CRC16 bytes. It allows up to 16 R1 bytes and 8192 token poll bytes. The last eight clocks with CS high release the card before completion.
- A single synchronous 1024 × 8 RAM holds the visible sector and the incoming one. The controller switches banks only after a complete, verified transfer. Reset selects and clears bank zero in 512 clocks. The hidden bank is overwritten in full before it can become visible.
- The 3,350-byte demo issues INIT early, runs the existing guest diagnostics, then polls the result and requests one read of the reset LBA. It checks F7FE and F7FF before reporting FF00. A missing or failed card does not halt the demo.

## Reproducing the checks

Current logs are in validation/F0720. Other validation directories and earlier milestone documents are historical. The source scripts use Bash, Python 3, Verilator (tested with 5.054), a C++20 compiler and optional Yosys. Run from the project directory.

```sh
python tools/check_clock_binding.py
bash tools/run_sd_tests.sh
bash tools/run_mmu17.sh
bash tools/run_tests.sh
bash tools/run_hdmi_reset.sh
bash tools/run_audio_tests.sh
yosys -Q -s tools/check_sd_ram.ys
```

The pin-level SD peer decodes command frames and checks CRC7, CS timing and block addressing. The MMU suite verifies all 512 bytes, the 32 GiB limit, a non-power-of-two capacity, CRC faults, token errors, timeout recovery, repeated reads and warm resets. The integrated CPU tests exercise sector zero with and without 55 AA and with a corrupt CRC. The standalone mapping check uses one SPX9. Full device utilization and timing still require Gowin. Top-level lint with simulation stubs retains the previous MMU width and timer case warnings.

To regenerate the demo from the preserved reference, run python tools/build_sd_probe.py. The optional helper python tools/check_psram_timing.py path/to/pnr.zip summarizes a future Gowin report.
