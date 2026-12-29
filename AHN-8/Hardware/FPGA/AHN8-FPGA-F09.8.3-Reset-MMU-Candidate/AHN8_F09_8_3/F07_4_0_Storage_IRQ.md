# AHN-8 F07.4.0 | SDHC storage interrupts

Open **AHN8_F07_4_0.gprj** from a clean extraction. The target is GW1NR-9C (GW1NR-LV9QN88PC6/I5) and the top module is **ahn8_tang9k_f04_top**. The project includes the generated demo ROM. Regeneration is optional.

**The boot demo remains read-only.** It now uses the CPU interrupt vector at 0004 to handle SD initialization and sector-zero completion. You can check the interrupt path without writing to a card or preparing a special image.

**Gowin and physical card tests are deferred.** F07.0.0 remains the last routed baseline. This source candidate includes the F07.1.0 through F07.3.0 storage work. It has no new pin assignments, clocks, timing exceptions or memory arrays. The one-SPX9 standalone memory check does not establish full-project fit or timing.

## What to look for on the board

After synthesis and routing, start with the socket empty. The guest should report 2A after receiving the INIT timeout interrupt. Power off, insert a known-good 4–32 GB microSDHC card and restart. Expect 3A or 3B. Warm reset repeats the test. Allow several seconds for a slow card.

| Logical LEDs / FF00 | Interpretation |
| --- | --- |
| 3B | INIT and READ interrupts handled, CRC valid, sector zero ends in 55 AA |
| 3A | Both interrupts handled and the sector CRC passed with a different ending |
| 2A | Guest diagnostics passed and the handler reported INIT failure, including no card |
| 1A | INIT succeeded and the handler reported a failed sector read |
| 0A | A command stopped being busy without the expected IRQ6 status snapshot. Check the interrupt path |
| 15 | An earlier guest diagnostic failed |
| All flashing | Core fault |

LED values are hexadecimal before active-low inversion. A 55 AA ending does not validate a filesystem. The demo reads the physical first sector and never issues WRITE.

## Register contract

The implementation follows Studio v2.3.2 StorageDevice.Irq, SystemBus and InterruptController for storage source 6. All addresses and byte values in the table are hexadecimal.

| Address | Storage behavior |
| --- | --- |
| F500 | Write 01 INIT, 02 READ or 03 WRITE. An accepted command clears earlier event flags and the error code |
| F501 | Bit 0 BUSY, 1 READY, 2 DONE and 3 FAILED. Write 04 to clear DONE, 08 for FAILED or 0C for both |
| F502 | Bit 0 enables the local IRQ. Bit 1 separately authorizes writes. Both are off after reset |
| F503 | Error code remains readable after acknowledgment. Read it before starting the next command |
| F504–F507 | Little-endian LBA in 512-byte sectors |
| F508–F50B | Little-endian capacity in sectors |
| F600–F7FF | Visible sector buffer. Reads return FF and writes are ignored while BUSY |
| F380 | PIC raw bit 6 reflects local enable AND (DONE OR FAILED) |
| F382 | PIC mask. Set bit 6 to pass the request to the CPU |
| F384 | Active requests, computed as raw AND mask |
| F386 | Lowest numbered active source. Returns 06 for storage when no higher priority source is active, FF when idle |

The VDP (0) and timers (1–4) take priority over storage (6). Input (5) and GPIO (7) remain unconnected. The FPGA keeps its existing eight-bit PIC mask. Only the storage interrupt contract is covered by this update.

### Servicing an event

1. Install the interrupt handler and set up a valid stack before enabling CPU interrupts. For a fresh session, acknowledge any unwanted stale flags first. Preserve other mask bits when enabling bit 6 in F382. Set bit 0 of F502 and leave bit 1 clear for read-only access.
2. On entry, read F386. For source 06, snapshot F501 and, on failure, F503. Success normally reports 06. Failures report 0C or 0E depending on READY.
3. Write 0C to F501 to clear both event bits, then return using the appropriate interrupt convention. The demo owns the hardware vector and uses RETI. A callback reached through Studio's boot-ROM dispatcher returns to that dispatcher using RET.
4. An unacknowledged level can trigger another interrupt after RETI. Reading priority or masking the source does not consume an event. There is no PIC end-of-interrupt write. A simultaneous new completion wins over a status clear.

Events can be enabled after completion. The demo deliberately starts INIT before the existing diagnostics and enables IRQ6 afterward. The CPU checks BUSY so it can signal a missed interrupt, but only the handler can supply the result. The demo reserves R0 and R3 for that handler, clears the mask and local enable on exit, and resumes the audio and sprite loop.

Storage IRQs cover success, protocol and CRC failures, timeout, and locally rejected commands. Clearing just DONE on a failure leaves FAILED pending. New commands replace old flags, so consume each result before submitting the next operation. There is no event queue.

## Data safety and limits

The controller supports block-addressed CSD v2 media above 2 GiB and up to 32 GiB. Transfers use the existing slow SPI divider. There is no hot-plug detection, filesystem or boot from SD. The F07.3.0 notes describe the write protocol. F502 bit 0 now enables IRQ6.

Use expendable media for deliberate write tests. Raw sector writes can overwrite filesystem structures. The WRITE interrupt follows the data response, busy release and final card status check on the success path. A timeout may leave the sector changed. The controller does not automatically retry. Reinitialize and inspect the target sector before deciding whether to repeat a write.

## Verification

New results are in validation/F0740. Other versions' notes and validation logs are historical. Run from the project directory with Bash, Python 3, Verilator (tested with 5.054), a C++20 compiler and optional Yosys.

```sh
python tools/check_clock_binding.py
bash tools/run_sd_tests.sh
bash tools/run_f0614_timer.sh
bash tools/run_mmu17.sh
bash tools/run_tests.sh
bash tools/run_hdmi_reset.sh
bash tools/run_audio_tests.sh
yosys -Q -s tools/check_sd_ram.ys
```

The MMU suite checks both enable gates, partial and stalled acknowledgments, a clear on the completion edge, all implemented sources pending together, local rejection, late enable, reset, and INIT, READ and WRITE outcomes. Physical writes are modeled in memory only. The CPU integration test tracks the vector entry, priority read, committed F501 clear, return PC and restored SP across a no-card boot, a valid sector read and a corrupt read. The timer comparison ties the new source low for comparison with the older reference.

The reproducible ROM generator is tools/build_sd_probe.py. The demo source and listing are in demo. The CPU RTL, SPI shifter, PSRAM engine, MMU timing schedule and board constraints were retained. Top-level lint with simulation stubs retains the MMU width and timer case warnings. When you run Gowin, check CLS and BSRAM utilization, setup, hold, recovery and removal. The last routed baseline had 345 CLS and one BSRAM free.
