Space Chicken v0.6.1 — ROM optimization
Boot / Os, optimization 4. Packed lossless font and star data, deduplicated tile uploads, table-driven palette and shared decimal conversion. Audio and gameplay unchanged. Not compiled or emulated here; linked ROM fit unverified.

## v0.6.2
Lossless shared four-byte FM event dictionary; six indices per beat. Both songs verified byte-for-byte against original played events. Clear level banner during wave completion and only show during level introduction. Input and graphics effects unchanged. Target compilation and runtime not verified.

## v0.7.0
Power capsules drop on approximately one in eight shot kills when a drop slot is free. Double/triple laser, rapid fire, one-hit shield, screen-clearing bomb. Weapon and rapid fire persist across waves but reset on damage; shield absorbs one egg. Bomb scores all remaining chickens. 42 sprite slots; fixed pools. Existing music and effects preserved. Compile and emulator testing pending.

## v0.7.1
Five species: white standard, red double drop chance, blue faster horizontal motion, grey two-hit armour, gold +100 points. Armour gives +20 points. Three alternating movement patterns (individual sway, wave, opposing rows), periodic diving chicken from level 3. Dive attacks use existing drops, not contact damage. Recolored animated sprites generated in VRAM at initialization, no extra sprite slots. Existing audio and effects unchanged. Target compilation and runtime not verified.

## v0.7.1a — overlay migration candidate
Studio 2.3.2, BIOS ABI 1.3. Select A8X application / Os explicitly in Studio (numeric project target 3 is provisional). CLI: ahn8 build --app -Os spacechicken.a8proj -o SPACE.A8X (if CLI does not accept -Os use Studio). Deploy A8X2, not image.bin; requires updated launcher.
Overlay 1: graphics initialization and sprite upload; overlay 2: static title lettering; overlay 3: new game and level setup. All constant arrays remain resident in this first migration because C overlay globals are forbidden. No manual bank switches or new calls in normal gameplay; level setup switches only at transitions. Audio and input unchanged. Overlay size, linker compatibility and runtime not tested.

## v0.7.2 — Arcade Combo Edition
Select A8X application / Os in Studio before building; project intentionally omits numeric build settings to avoid the invalid configuration error. Fixed explicit title_chars[10] declaration.
Laser kills within 100 active gameplay ticks increase a streak (cap 15). Multipliers: 1–3 x1, 4–6 x2, 7–9 x3, 10–12 x4, 13–15 x5. Bomb kills award normal points and do not advance streak. Health loss or wave change resets streak; shield absorption does not. Perfect wave (no HP lost) awards 100+10*level, displayed during wave transition. Score saturates at 65535. Cached combo HUD and ten-step meter; extra explosion bursts at multiplier thresholds using existing particle pool. No new overlay calls or audio changes. Target build and emulator tests pending.

## v0.8.0
Level 5 Motherclucker: 48 HP, three attack phases, 32x32 composite sprite, boss health meter, 1000 point reward, bomb damage 8. Four overlays; boss artwork upload only at graphics initialization. A8X application / Os. Source only, target compilation and runtime not verified.

## v0.8.0a ROM fit candidate
Moves 2336 bytes of unchanged sprite assets into same-group assembly overlays 1 and 4. Tile upload uses fixed C-frame buffers. Overlay 5 handles banner drawing only when visibility changes. Audio and boss AI unchanged. Select A8X application / Os. Native compilation and bank fit pending.

## v0.8.0b
Timer0 100 Hz audio and Timer1 50 Hz simulation via BIOS ABI 1.3 callback table in fixed RAM. Timer1 increments a wrapping byte; foreground processes up to three ticks per render, discarding excess backlog. Timer expirations can coalesce. No fixed frame delay. Collision broad phase skips shots below all living chickens. Both timers stopped on shutdown. A8X application / Os. Native build and runtime not tested.

## v0.8.0c — title and game clock repair
The 50 Hz simulation tick comes from every second Timer0 audio interrupt. Restore the previously working BIOS ABI 1.3 single-callback Timer0 setup; Timer1 is no longer configured. Render the title once before waiting for a tick. The game loop still processes up to three simulation steps per render. This source has been structurally checked but cannot be compiled or run with AHN-8 Studio in this environment.

## v0.8.0d — speed and title correction
Correct the audio IRQ clock divider: it had advanced the simulation clock on both halves and therefore ran the game at 100 Hz. It now advances once per two 100 Hz interrupts (50 Hz). The title credits COPYRIGHT AHMED GAZAR. Music toggle with M remains available. AHN-8 Studio compilation and runtime not verified here.

## v0.8.1 — boss finale
Motherclucker displays EGG STORM INCOMING during the ten game ticks before each volley. Defeating the boss starts a 55-tick particle burst sequence and ends on a victory screen; FIRE starts a new game. Game over remains unchanged. The audio timer and 50 Hz gameplay clock are untouched. Studio compilation and runtime not verified here.

## v0.8.2 — five boss encounters
Bosses now appear on levels 5, 10, 15, 20 and 25, each with a distinct name, increasing health, attack cadence and targeting pattern. Their defeat animation leads into the next level until level 25, which retains the victory screen. The timer, input, and music are unchanged. Studio compilation and runtime not verified here.
