# AHN-8 Studio 2.0.0-alpha.2 — M8B.2 preview

This preview adds the AHN-VDP graphics processor and exact rational
virtual device clock to the M8B.1 computer memory model. The Architecture
Reference Manual v1.0 bundled in docs remains the authoritative
guest-visible system contract.

## Try it
1. Extract the Windows x64 ZIP and launch Ahn8.Studio.exe.
2. Select **ASM · Starport video** from Examples. The example selects
   Computer mode and opens the nonmodal Video display/debugger.
3. Choose Full speed and click Run. The program uploads original pixel
   art, a 40x30 visible tile map, 384 patterns (including 4 ship tiles),
   32 palette colors and three 16x16 sprites. At HALT RP0 is 002A
   and the displayed frame is the completed sixth frame.
4. Try **C · Bitmap colors** for a packed 4bpp bitmap generated directly
   by the target C program. RP0 is 0010 at HALT.
5. The Video button is visible in Computer mode. Open it for any ROM,
   use Run/Pause, Step and Reset. The inspector reads the emulated state
   directly rather than invoking side-effecting MMIO reads.
6. In Video, inspect the VRAM hex dump, 512-pattern atlas with palette
   bank selection, 256-color palette and all 64 sprite descriptors.
   The display shows the last complete frame, with no interpolation,
   limited to 640x480 (2x native) on larger windows.

The default debugger automatically pauses execution on HALT. Check
"Continue devices during HALT" in the video window to run the clock while
the CPU is halted; Run again resumes idle CPU wait events rather than
rebooting a halted C program. Pause freezes the entire virtual system.
Closing the display returns to the default HALT auto-pause policy.
Do not enable it when deliberately running a program to HALT for a result.

## Implemented
- 64 KiB VRAM, separate 512-byte RGB444 palette RAM; high nibble first.
- 320x240 4bpp bitmap or 64x64 8x8 tile-map mode; 512 patterns.
- 9-bit XY tile scroll, frame-latched control/scroll/bitmap palette.
- 64 signed-position sprites, 8x8 or aligned 16x16, full-size flips,
  clip, transparency, priority, first 16 per logical line, overflow.
- Atomic logical scanline sampling and twofold horizontal/vertical
  duplication. HBlank, VBlank and low sync interval state.
- Register block F100-F1FF, indirect VRAM and palette access,
  auto-increments, reserved-bit masks, W1C VBlank/raster/overflow IRQ.
- Warm reset retains VRAM and palette; cold power-on clears them.
- CPU-visible VDP raw IRQ output, reserved for future PIC source 0.
  Until M8B.4 the raw output is inspectable but not routed to CPU IRQ.

## Virtual timing
CPU timing is intentionally provisional: one virtual cycle per accepted
byte plus one internal cycle per CPU boundary (HALT wait: one cycle).
The bus now orders all earlier device ticks within a cycle, accepts the
CPU transfer at the cycle trailing edge, then processes equal-time
device ticks; an event that sets a W1C-cleared flag at the same timestamp
wins. Phase accumulation uses exact integer rational arithmetic, with
25,175,000 video dots per 4,000,000 CPU cycles. 800x525 total raster,
640x480 active, nominal 59.940476 Hz. Domains register in priority order
(timer, video, audio, input, storage); a test verifies chronological
order and same-edge CPU-before-device priority. Only the VDP is
connected in this release. Host refresh does not drive emulated timing.

The UI still paces instructions, not a calibrated real-time CPU clock;
Full speed may differ from 4 MHz wall-clock. No FPGA resource/timing,
HDMI electrical, or platform-native Windows tests have been performed.
This is a functional scanline emulator, not an electrical model.

## CLI
    Ahn8.Cli.exe run examples/starport-video.asm --system
    Ahn8.Cli.exe run examples/bitmap-colors.c --system --max 5000000
    Ahn8.Cli.exe debug examples/starport-video.asm --system

The debugger map command now shows VDP raster position and raw IRQ state.
Omit --system to use the original flat CPU test mode (video examples
require Computer mode). Source includes the Python/Pillow asset
generator tools/make_starport.py; generated ASM is self-contained.
See M8B2-TEST-RESULTS.txt for actual validation results.

No installer is issued for this alpha. See M8B1-README.md for memory
profile details (its provisional scheduler and device status paragraphs
are superseded by this document). Existing stable C/compiler documents
remain valid. Next: M8B.3 AHN-APU FM audio.
