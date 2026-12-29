# AHN-8 FPGA F06.0.0 candidate — Studio v2.3.2 contract check

Source of truth: the Studio v2.3.2 `Ahn8.Core` implementation in the supplied software source, especially `SystemBus.cs`, `TimerDevice.cs`, `InterruptController.cs`, `VideoDevice.cs`, `InputDevice.cs`, and `StorageDevice.cs`. FPGA baseline: the supplied F05.5.1 candidate. Studio and Commander sources are unchanged.

## Implemented in this increment

- `F300–F33F`: four 16-bit countdown timers. CONTROL start transition, periodic and interrupt-enable bits; staged low byte and high-byte reload commit; prescaler codes 0–4 (1, 10, 100, 1,000, 10,000 microseconds); COUNT low/high snapshot; STATUS expiration W1C and running; COMMAND start/restart/stop.
- `F340–F343`: 32-bit milliseconds counter with low-byte snapshot and high-byte release.
- `F380–F386`: raw requests, writable 8-bit mask, active requests and lowest-numbered active source. Raw source 0 is the existing VDP IRQ and sources 1–4 are the timers. Upper interrupt bits read zero. There is no EOI or separate pending latch.
- The PIC's masked level drives the CPU IRQ input. External IRQ remains ORed in `ahn8_memory_system`. The timer runs on an exact divide-by-27 timebase from the 27 MHz system clock, independently of guest CPU wait cycles. Warm and cold resets clear timer/PIC state as the Studio model does.
- MMU bus transactions read through the normal response state and write only on committed transactions. Timer count and milliseconds snapshots happen once on read capture.

## Remaining compatibility gaps

| Studio v2.3.2 contract | FPGA F06.0.0 candidate |
| --- | --- |
| 4 MHz guest CPU and 128 × 4 KiB bank window | Present in baseline; 27 MHz slot scheduler, memory waits can lengthen real time |
| `F100–F1FF` video, 320 × 240 | Existing HDMI/VDP implementation; physical timing and feature equivalence still need board verification |
| `F200–F2FF` audio, 48 kHz | Existing APU and I²S implementation; timing/resource fit still needs Gowin verification |
| `F300–F3FF` timer/PIC | Added here; HDL simulation and Gowin build still pending |
| `F400–F4FF` keyboard and pads | Unassigned; RP2040 report protocol and FPGA bridge remain to implement |
| `F500–F5FF` sector controller, `F600–F7FF` 512-byte buffer | Unassigned; SD SPI, command engine and buffer remain to implement |
| `F800–F8FF` GPIO | Unassigned; expansion pin mapping and synchronizers remain to implement |
| 32 KiB ROM and banked resident applications | Board top still selects diagnostic `VIDEO_DEMO=3`, `USE_BIOS=0`. FPGA ROM is a 4 KiB diagnostic image and returns zero for `1000–7FFF` with overlay off. No native Studio boot yet. |
| BIOS, `.A8X`/`.A8X2`, shell and SDK apps | Emulator works; no SD boot loader, image loading or actual debug/programming transport on FPGA yet. |

## Validation and release gate

- Locally passed: source-level MMIO wiring assertions, Gowin project XML/path integrity, `bash -n` on scripts.
- Not run: `sim/timer_pic_tb.v` and existing regression suites because this executor has no Icarus Verilog or Verilator; installing Verilator via apt was denied by local package permissions. No Gowin synthesis, place-and-route, timing, board capture or hardware IRQ test was performed. Historical validation logs packaged with F05.5.1 do not validate F06.0.0.
- On a machine with Icarus: `bash tools/run_timer_pic_test.sh`.
- On a machine with Verilator: `bash tools/run_tests.sh`, `bash tools/run_audio_tests.sh`, `bash tools/run_bitmap_tests.sh`, `bash tools/run_tile_tests.sh`, `bash tools/run_sprite_tests.sh`.
- In Gowin: open `AHN8_F06_0_0.gprj`, run synthesis/place-and-route and report resource use, worst setup/hold slack, and any warnings. The F05.5.1 sprite XOR change and F05.4.4a counter width changes were themselves candidate changes without a new Gowin fit confirmation, so retain the known historical fallback if this build fails.

Recommended next FPGA increment: implement SD sector-controller semantics and physical microSD SPI, then RP2040 keyboard/pad bridge. Switch to Studio BIOS/ROM only after a real boot image loading path exists and resource fit is established.
