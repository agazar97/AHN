NEON ORBIT — original AHN-8 AV demo
==================================
Target: AHN-8 Studio v2.0.0-alpha.3, Computer profile.

HOW TO RUN
1. Extract the archive. Open AHN-8 Studio.
2. Select Computer in the Machine profile dropdown (not CPU only).
3. Open AHN-8_Neon_Orbit.asm (editable source, automatically assembled)
   OR AHN-8_Neon_Orbit.bin (preassembled ROM). Do not select both together.
4. Open Video and Audio using their toolbar buttons. Arrange the two windows
   so both are visible if desired. Set Full speed in the main window.
5. In Audio, leave "4 MHz pacing" checked and click Enable audio.
   Optionally click Record WAV and choose a destination BEFORE pressing Run.
6. Press Run/F5 once. Approximately 16.55 virtual seconds later, the
   program stops every voice and halts with RP0=0. The video image remains.
7. For replay, stop/save any recording, then Reset and Run.

FEATURES
- Tile mode: 320 x 240 logical pixels, 507 native 4-bpp patterns,
  16 RGB444 colors. Approx. 60 Hz native frame timing.
- A 16x16 spacecraft and two 8x8 orbiting satellites, plus an 8x8
  step indicator. Sprite positions update at each VBlank; a palette
  color pulses on the quarter note. Background and sequencer are tiles.
- 5 FM voices: bass, lead, two stereo pad voices, kick; plus LFSR noise
  percussion. Independent envelopes, pitch commits, phase modulation and pan.
- 4 phrases of 16 eighth-notes, 15 VBlanks per step (~119.88 BPM).
  The song is original. The soundtrack and graphics share guest VBlank timing.
- 26,101-byte ROM (includes the vector area and assets), within 32 KiB.
  Small RAM state lives at 0x8000..0x8007.

CAPTURE
AHN-8_Neon_Orbit.mp4: recorded offline from the compiled alpha.3 C# emulator.
Every other completed VDP frame is captured (29.970238 fps), then upscaled
3x nearest-neighbor and multiplexed with the guest WAV (AAC in MP4).
AHN-8_Neon_Orbit.wav: exact guest PCM, stereo 16-bit, 48,000 Hz.
The MP4 is a preview, not evidence of smooth native Windows playback.
Live monitoring may glitch in alpha.3, particularly with both inspectors open;
recordings remain based on deterministic virtual time. This example does not
modify the host audio buffering or timing implementation.

AUTHORING
The standalone ASM includes all native data and needs no external files.
authoring/code.asm is the shorter hand-written program, split from the assets.
authoring/generate.py regenerates the visual assets, orbit and song tables
using Pillow and DejaVu Sans Mono Bold on Linux (adjust the font path as needed).
Run it from its authoring directory and concatenate constants.asm, code.asm
and assets.asm in that order. Build the resulting ASM in Studio or with
Ahn8.Cli.exe assemble AHN-8_Neon_Orbit.asm -o AHN-8_Neon_Orbit.bin.
VALIDATION.txt contains the actual managed emulator run results.
