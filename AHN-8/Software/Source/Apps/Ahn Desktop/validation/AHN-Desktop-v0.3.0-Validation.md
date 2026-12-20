# AHN Desktop v0.3.0 — build and validation report
Release target: AHN-8 native A8X2, BIOS ABI 1.3, banked Application / Os.
Studio v2.3.2 recovered from existing workspace copy of Library source archive; Library metadata matches filename and size (13,713,513 bytes). Existing archive SHA-256: 0cd5172db976d3274f2b7e5ee8e0ed1ed1e4da072b8495b701915879d14eeaa0.
Studio and Commander project files and archives were not modified in this work.

## Memory utilization (actual final link)
| Region | Used | Capacity | Utilization | Free |
|---|---:|---:|---:|---:|
| Resident program span (0x1000 onward) | 16,800 B | 28,672 B | 58.6% | 11,872 B |
| Static RAM/BSS | 1,606 B | 8,176 B | 19.6% | 6,570 B |
| Linked resident image incl. address padding | 20,896 B | — | — | — |
| A8X2 package on disk | 37,306 B | — | — | — |
| Code overlay payloads | 12,981 B | 20,480 B (5 banks) | 63.4% | 7,499 B |
| Reserved overlay slots used | 5 | 8 | 62.5% | 3 banks |
| Bitmap VRAM | 38,400 B | 65,536 B total VRAM | 58.6% | Shared with sprite/pattern/map areas |

| Overlay | Module | Payload | Used |
|---|---|---:|---:|
| 112 | content | 2,711 B | 66.2% |
| 113 | shell | 2,999 B | 73.2% |
| 114 | input actions | 1,549 B | 37.8% |
| 115 | pointer dispatch | 3,590 B | 87.6% |
| 116 | keyboard | 2,132 B | 52.1% |

A8X2 header and checksum validated by Studio ApplicationImage.Validate. Overlay sizes measured from the five emitted bank images. Framebuffer is separate VRAM, not BSS. BSS figures exclude transient stack/local frames, not measured at runtime here. Resource use is software memory, not FPGA LUT/block RAM utilization.

## Emulator
Studio 2.3.2 Core: native CPU, memory banking, VDP, input, storage and BIOS loader; configured 4 MHz. Program was built using native C/ASM compiler and linked into a real A8X2 file. No host GUI substitutes. 27 state/pixel assertions in the automated interaction run, and 3 separate demo-disk checks. All passed. Exact logs included.
- 42,145,424 emulated instructions, 166,054,339 cycles for interaction suite.
- Startup including BIOS and FAT auto-launch: 6.023 virtual seconds.
- Opening menu: 0.180 s, previously ~1.75 s.
- Text edit repaint: 0.287–0.299 s. Checkbox: 0.210 s. Slider update: 0.109–0.193 s. Pointer step: ~1 ms.
- Full overlapping-window redraw: ~1.35–2.34 s; outline increments ~0.20 s. These are emulated virtual timings, not host wall-clock or FPGA measurements.
- Actual FAT32 production demo disk: booted shell, typed RUN AHNDESK.A8X through guest keyboard, verified display pixels, escaped to shell. Tests operate on disposable copy.
- PNG screenshots directly converted from emulator completed 320x240 frame pixels, not design mockups.

## Validation scope
Passed: native bitmap/sprite mode, two startup windows, menu actions, window z-order, editing/backspace/commit, checkbox, theme radio, volume and scroll position, modal input suppression and dismissal, moving/resizing outline and commit, max/restore, minimize/restore, close, Disk placeholder, keyboard sprite coordinate, gamepad cursor movement. Audio UI setting and tone code present; subjective audio output not validated. Hardware/USB mouse not tested (no mouse report API in frozen SDK). Four unique windows implemented within eight-slot design, not eight simultaneous application instances. Scroll is position/item demonstration, not scrolling document content. Dirty rects are used for individual widget/menu/outline updates; full redraw remains for major window changes. No persistent desktop settings, app launcher or real GUI file browser. No changes to frozen Studio or Commander. Hardware compatibility awaits FPGA bring-up.

## Reproducibility
Use the supplied flat .a8proj; compile Application/Os. The test-support harness uses .NET 10 and references local Studio Core, Compiler and Assembler DLLs. It assumes the development tree layout described in TESTING.md. Logs contain original outcomes. The demo disk has the frozen shell plus AHNDESK.A8X.
