# AHN-8 F08.1.0 | Resource optimization for debugger headroom

This is a full source candidate for the Tang Nano 9K. It retains the F08.0.0 demo, CPU, guest memory map, storage and RP2040 input interface. It does not yet include a hardware debugger. The supplied Pico UF2 is identical to F08.0.0. No Pico reflash is needed if you already installed that version.

## Build in Gowin

1. Extract to a clean directory and open **AHN8_F08_1_0.gprj**. Use **GW1NR-LV9QN88PC6/I5** and top **ahn8_tang9k_f04_top**. The project already lists the 36 active files. Keep the simulation references in sim/f0800 out of synthesis.
2. In **Project → Configuration → Place & Route → Dual-Purpose Pin**, enable **Use SSPI as regular IO**. This per-project setting releases P56 for pico_tx. Keep P57 for pico_rx and leave JTAG enabled. The CST alone cannot release the SSPI pin.
3. Match the successful F08.0.0 build settings and run **Clean & Rerun All**. Retain the supplied CST and SDC. No new clock or timing exception has been added.
4. Verify the generated device.cfg contains `set SSPI regular_io = true`. Review the PnR resource summary and timing report. Inspect both synchronizer stages and the existing mailbox bundle constraints, especially the response_payload to s_rsp paths. Check the audio parameter RAM output paths and video reset recovery.
5. The optional Python checker accepts the resulting impl/pnr folder or a ZIP containing one build. Run `python tools/check_route.py impl/pnr`. It checks selected outputs, part, UART pins, SSPI mode and four timing tables. The checker was tested with the failed and successful F08.0.0 reports from Gowin V1.9.11.03 Education.

## How to judge this build

The reference is the **successfully routed F08.0.0**. Its 4,233 occupied CLS leave just 87. The main measurement is 4,233 minus the new occupied CLS. The earlier goal of recovering 300–400 CLS would require 3,933–3,833 occupied CLS. The local estimates below do not establish that result. Keep the routed baseline available until the new design has passed timing and hardware checks.

| F08.0.0 routed resource | Used | Device total |
| --- | ---: | ---: |
| Logic | 8,109 | 8,640 |
| CLS | 4,233 | 4,320 |
| Registers | 3,612 | 6,771 |
| BSRAM | 25 | 26 |
| DSP | 1.5 | 10 |

Worst F08.0.0 slacks were +1.106 ns setup, +0.490 ns hold, +0.491 ns recovery and +1.670 ns removal. The 27 MHz domain had a reported Fmax of 27.875 MHz. Require nonnegative slack on all checks and verify clock coverage before testing on the board. No F08.1.0 Gowin bitstream or board qualification is included.

## What changed

- **PSRAM.** The integrated engine sends the held cache line to the existing memory-side response register. On an accepted write completion or error, the register clears all 128 bits synchronously. Reads capture the same data at the same edge. Both sides enable RAW_LINE together. The standalone engine defaults to masked data. Never connect raw mode to a consumer that lacks this clearing behavior. The request protocol, cache policy, BIST, PSRAM IP, payload registers, toggle synchronizers and settling cycles are preserved.
- **Audio.** Six noise settings occupy previously unused parameter RAM locations 25–30 of row zero. Six per-voice coefficients are fetched directly before use. This removes twelve byte registers. Noise rate stays in a register to retain the immediate divider restart comparison. MMIO uses the existing synchronous read slot. Standalone test clients should present the address for the same registered read interval as voice settings. Envelope arithmetic, voice count, sample schedule and multipliers are unchanged.
- **Video.** The renderer expands each four-bit channel into two equal nibbles. Its TMDS path uses a table covering all 16 possible channel values and tracks exact running disparity in units of two. Full 8-bit encoding remains the default for arbitrary RGB sources. Keep RGB444 disabled for any future source whose nibbles can differ. The ROM-generation script is optional and its output is already included.

## Paired mapping estimates

Yosys 0.52 mapped each affected block separately for GW1N. Counts below are sums over the three test designs. Each audio mapping uses identical black boxes for the two multipliers to exclude soft multiplication. The memory model exposes the system mailbox and both PHY channels. The video model includes all three encoders and timing logic.

| Mapping and resource | F08.0.0 | F08.1.0 | Change |
| --- | ---: | ---: | ---: |
| Four-input LUT mapping, LUT1–4 | 2,249 | 1,929 | −320 |
| Four-input LUT mapping, ALU | 551 | 504 | −47 |
| Default mapping, LUT1–4 | 2,398 | 2,246 | −152 |
| Default mapping, ALU | 542 | 489 | −53 |
| Default mapping, wide mux cells | 370 | 549 | +179 |
| Flip-flops in either mapping | 1,340 | 1,238 | −102 |
| Block RAM in either mapping | 3 | 3 | 0 |

The video result is sensitive to mapping. With wide muxes allowed, video alone used 61 more LUTs and 153 more wide muxes while saving 51 ALUs. Compare the three encoder instances in Gowin if CLS savings are small. A controlled comparison can use the original encoder by setting RGB444 to 0 at the video instance in rtl/ahn8_tang9k_f04_top.v. The packaged configuration uses 1. Gowin placement determines actual CLS occupancy. No conversion of the Yosys counts to CLS is assumed.

## Verification

New results are in **validation/F0810**. baseline_route.log is specifically the prior Gowin reference. Earlier release notes and results are historical. See F08_0_0_RP2040_Input.md and pico/README.md for the retained demo, USB input protocol and off-carrier programming precautions.

- A paired test compiled the saved F08.0.0 sources alongside this version. All 189 TMDS transitions across nine reachable disparity states matched. The audio comparison matched across 1,397,800 cycles, 55,296 register reads and 10,240 samples. The two PSRAM paths matched across 4,203 transactions at three clock ratios, including invalid requests, write acknowledgments and timeouts after two beats.
- The independent audio test matched 416,807 reference samples. Maximum render latency was 528 of 562 clocks. Normal and stressed guest runs passed the HDMI image checks, audio playback checks, SD interrupts and keyboard/gamepad demo.
- Additional tests covered the full 8 MiB BIST, reset and lock loss, MMU timing, SD error handling and RP2040 input. Top-level lint with vendor stubs retains the previous MMU width and timer case warnings.

To repeat locally with Python 3, Bash, Verilator 5, a C++20 and C11 toolchain, and optionally Yosys, run

```sh
python tools/check_clock_binding.py
bash tools/run_opt81.sh
bash tools/run_tests.sh
bash tools/run_response.sh
bash tools/run_video_tests.sh
bash tools/run_audio_tests.sh
bash tools/run_hdmi_reset.sh
bash tools/run_input_tests.sh
bash tools/run_mmu17.sh
bash tools/run_sd_tests.sh
python tools/compare_area.py
```

SHA256SUMS.txt covers the distributed files before local builds or regeneration.
