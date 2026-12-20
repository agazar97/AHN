# Super Alfredo v0.8.0 — Kitchen Tarantella

Native AHN-8 Studio 2.3.2 A8X2 game. Open `SuperAlfredo.a8proj` in Studio as an **App** project with **Os** optimization, or mount the included `SuperAlfredo-v0.8.0.img` to launch it from the standard application menu. `SUPERALF.A8X` can also be added to your own disk image. The source files and project are flat in this ZIP.

## New in v0.8.0

- Retimed music: measured lead-note interval is about 300 ms rather than 60 ms. The 60-step original 6/8 tarantella lasts about 18 seconds per loop; a separate bass part and game effects continue independently. The timer ISR remains independent of the game frame rate.
- Visible PTS, LIFE and LV counters that stay fixed as the background scrolls. A coin adds 100 points, a ? box adds 150 points, and a stomped enemy adds 250 points. Box hits also play a dedicated three-note rising chime (D5, G5, C6). Bonus life every 20 coins.
- Six layouts with different pits, platform positions and heights, raised terrain, sky colors, and increasing enemy speed. After the sixth level, the cycle restarts at level one while retaining the score. Different sky palettes are applied on each new level.
- Animated boxes and coins; an extra sprint pose for Alfredo; an animated third food enemy; bobbing power indicator; enhanced title and art retained from v0.7.0. Tile 2 is reserved for platforms and was kept intact.
- Start is edge-triggered for continuing after death, preventing repeated restarts when the button is held. Initial level drawing is restricted to the visible columns to reduce transition time.

## Controls

| Action | Keyboard | Gamepad |
| --- | --- | --- |
| Move | Left/Right arrows or A/D | D-pad left/right |
| Jump | Space, W, or Up | A |
| Run | X | B |
| Pause/unpause | P | Start |
| Begin/continue | Enter | Start |
| Exit | Esc | Select |

The AHN-8 keyboard API reports key events, so continuous keyboard motion and running depend on OS key-repeat. Gamepad buttons support continuous hold.

## Build and verification

Built with the AHN-8 Studio 2.3.2 source compiler. Resident ROM uses 28,411 / 28,672 bytes and static RAM 7,260 / 8,176 bytes. Overlay banks 112–115 use 1,470, 1,232, 2,234, and 1,063 bytes respectively, each under 4,096 bytes.

Booted through the actual demo disk in the Studio 2.3.2 software emulator. Verified launcher, title, gameplay, rightward movement, ? box break and score increase to 250 from box plus adjacent coin, timed lead notes at 298–303 ms, nonzero PCM sound, and forced transitions to levels two and six with score preserved. Forced transitions exercised the level initialization path; full manual clear of each of the six levels and FPGA timing remain untested. `title.png`, `game.png`, `box.png`, `level2.png`, and `level6.png` are actual emulator frames at 2× nearest-neighbor scale.

`upgrade_art.py` regenerates the new sprite frames from the included `video.c`. The source A8X2 project already includes the compiled artwork and music, so no generator is needed for building.
