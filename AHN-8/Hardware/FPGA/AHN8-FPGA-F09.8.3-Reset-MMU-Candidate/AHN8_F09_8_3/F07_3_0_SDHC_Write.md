# AHN-8 F07.3.0 | SDHC single-sector writes

Open **AHN8_F07_3_0.gprj** from a clean extraction. The target is GW1NR-9C (GW1NR-LV9QN88PC6/I5) with top module **ahn8_tang9k_f04_top**. The project includes the demo ROM and all synthesis sources.

**Boot remains read-only.** The F07.2.0 demo is byte-for-byte unchanged. It initializes the card and reads sector zero. Software must explicitly enable writes and issue a WRITE command to change the card. The included write tests run against an in-memory SPI card model only.

**Hardware status** — Gowin synthesis, place & route and physical card testing are deferred. F07.0.0 is the last routed baseline. The sector buffer still maps to one SPX9 in the standalone memory check. That check does not establish full-device fit or timing.

## What changed

Only rtl/ahn8_sd.v changed among the 35 active project files. The new WRITE path reuses the SPI byte engine, CRC7 and CRC16 logic, the byte counter and the existing two-bank RAM. No extra block RAM, clock or timing exception is requested. There is no storage IRQ, multi-block transfer, filesystem or boot from SD in this milestone.

| Stage | Controller behavior |
| --- | --- |
| Accept | Require READY, LBA below capacity, CONTROL bit 1 set and both CSD protection flags clear. Local rejection produces no SPI clocks |
| CMD59 | Enable card CRC checking before each write. If the card refuses, stop before CMD24 |
| CMD24 | Send the 32-bit block address, wait for a zero R1 and at least one ready byte, then send FE, 512 bytes and CRC16 high byte first |
| Programming | Accept only a data response whose low five bits are 05. Drain busy even on a rejected token. Keep CS asserted until release or timeout |
| CMD13 | After acceptance and busy release, require both R2 status bytes to be zero. Report an explicit lock or write-protection violation as 05 |
| Completion | Release CS and supply eight clocks, then publish the terminal result. No automatic replay |

The card runs in SPI mode 0 at about 386 kHz within bytes. The divider remains at 35 system clocks per half-cycle. Each R1 and write-response search allows 16 bytes. The pre-data ready wait allows 8192 bytes and the programming wait allows 32768 bytes, about 682 ms. Clocking a sector takes approximately 11 ms before additional card delays.

## Studio-compatible register subset

Register addresses, command values, status and error codes below are hexadecimal. Capacity and LBA are little-endian 32-bit values in units of 512 bytes. The target is block-addressed CSD v2 media above 2 GiB and up to 32 GiB.

| Address | Access |
| --- | --- |
| F500 | Write 01 INIT, 02 READ, 03 WRITE. Reading this address returns FF |
| F501 | Bit 0 BUSY, 1 READY, 2 DONE, 3 FAILED. Write 04 to clear DONE or 08 to clear FAILED |
| F502 | Bit 1 enables writing. Bit 0 is stored for future IRQ support. Both reset to zero |
| F503 | 00 success, 02 not initialized, 03 unsupported, 04 out of range, 05 write protected, 06 timeout, 07 I/O or CRC error |
| F504–F507 | LBA, least significant byte first |
| F508–F50B | Read-only sector count, zero unless READY |
| F600–F7FF | Visible sector RAM. During BUSY reads return FF and writes are ignored |

### Write and verify from guest software

**Use expendable media for first physical tests.** A raw WRITE replaces the selected sector, including partition or filesystem metadata if selected. There is no safe universal test LBA. The SPI socket has no separate mechanical lock or card-detect input.

1. Issue INIT. Wait for BUSY to clear and require F501 = 06. Check the reported capacity and select a sector reserved for testing on the target card. Never assume that the last sector is unused.
2. With the device idle, fill all 512 buffer bytes and set F504–F507. Retain a copy or regenerate the pattern independently for verification.
3. Set F502 bit 1, write 03 to F500, then clear F502 bit 1. Permission is sampled at command acceptance. Closing the gate immediately protects against subsequent writes without interrupting the active one. CONTROL remains software-owned and does not clear automatically on completion.
4. Poll BUSY. Expect 03 during the operation and 06 on success. A failure reports 0E while READY or 0C if readiness was lost. Record F503 before issuing another command. Command and LBA writes are ignored during BUSY.
5. On success, issue READ for the same LBA, require 06 again and compare all 512 bytes. The controller checks the card's status after writing. Readback is a separate software operation.

The CPU cannot modify the visible bank during a write. WRITE never changes banks, so the original data remains available after either success or failure. READ switches banks only after receiving a complete valid sector. Warm and cold resets cancel the local operation, disarm writes and clear the visible buffer.

**A failed or interrupted write can still have changed the card.** An accepted sector may finish programming even if its final status reply is lost. After a timeout, READY and capacity clear. Reinitialize and inspect the target sector before deciding whether to retry. Reset cannot undo a card operation.

## Board indicators

The read-only boot demo reports logical LED values through FF00. A 3B result means sector zero passed CRC and ended in 55 AA. A 3A result means a successful read with another ending. A 2A result means the guest diagnostics passed without a usable card. A 1A result means the card initialized but the sector read failed. A 15 result means a guest diagnostic failed. These codes do not indicate that a physical write was tested.

## Validation

Current logs are under validation/F0730. Earlier documents and other log directories are historical. Run these checks from the project directory with Bash, Python 3, a C++20 compiler and Verilator (tested with 5.054). The optional mapping check uses Yosys.

```sh
python tools/check_clock_binding.py
bash tools/run_sd_tests.sh
bash tools/run_mmu17.sh
bash tools/run_tests.sh
bash tools/run_hdmi_reset.sh
bash tools/run_audio_tests.sh
yosys -Q -s tools/check_sd_ram.ys
```

The SPI peer verifies transmitted frames, addresses, CRC7, token, payload and CRC16. It stores observed writes in a simulated sector map. The MMU tests overwrite the CPU buffer before issuing CMD17 and comparing the resulting data. Coverage includes both RAM banks, overwrites, protection checks, delayed acceptance, 14 fault cases and seven resets during writes. One fault deliberately commits data in the card model and drops the status response to check that the host does not replay the write.

When routing later, check CLS and BSRAM first. The last routed design had 345 CLS and one BSRAM free. Review setup, hold, recovery and removal, including HDMI reset and PSRAM clocks. The two existing top-level lint warnings concern MMU width and an incomplete timer case. Vendor simulation stubs do not model physical timing.
