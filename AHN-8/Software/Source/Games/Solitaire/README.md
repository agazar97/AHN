# AHN Solitaire v0.5.7 — music level adjustment

This is a minimal follow-up to the frozen v0.5.6 game. The APU master volume is now 230/255 (previously 150/255), a nominal +3.7 dB change at the game mixer before saturation. Both the music and victory fanfare use this master level; the patch, arrangement, interrupt timing, input and rendering code are unchanged. Studio's host volume and other games are unaffected.

Build the flat project `solitaire.a8proj` in Studio v2.3.2 with Boot / O3; use the IRQ-capable boot ROM. Listen for clipping on the loudest parts and check F6, F10 and the victory fanfare. Native build and listening verification pending.

# AHN Solitaire v0.5.6 — incremental video
Build: AHN-8 Studio, Boot target, O3. Open solitaire.a8proj. Requires the same IRQ.1 boot ROM as v0.5.5. No Studio, SDK or firmware modifications.

## Changes
- Successful stock draws/recycles invalidate only stock and waste; transfers invalidate source and destination; automatic foundation sequences accumulate a union of changed piles. Undo conservatively invalidates all piles, not the static screen. New game retains full rendering.
- Selection changes invalidate old and new selected piles. Each pile tracks its previous rendered height; clear the old footprint, redraw, then publish the union of old and new heights. Empty cards retain their full three-row outline. Score/move fields and status update only when needed; timer publishes five digit cells.
- Card rendering uses direct tile-word stores and range-based rank/suit decoding rather than repeated per-tile calls and software division/modulo.
- video.asm provides a C ABI row transfer routine. Compares 16-bit cells, skips unchanged cells, seeks once per contiguous changed run, writes both bytes using VDP autoincrement and updates the shadow. Preserves RP3 and balances the stack. Initial presentation forces the complete frame. No new video IRQ, no DI in the video path, no VDP access from the timer callback.
- Full-frame presentations wait for the next VBlank rising edge (SDK timeout 100 ms). No VBlank wait on ordinary input or timer updates. A full update may extend into active scanout; this is not guaranteed tear-free double buffering.
- Original graphics, game rules, undo history, keyboard IRQ queue and music IRQ data/behavior retained. Static additions: 2-byte dirty mask and 13-byte footprint cache; no extra frame buffer.

## Validation
Host-side differential regression with stubbed BIOS, MMIO and bank memory: 5,001 input snapshots, including repeated stock/recycle, undo, new deal, automatic foundation, navigation, and timer updates. All output tile maps and tracked game state matched v0.5.5 (excluding the version digit). In this workload the number of tile cells examined by the presenter fell from 1,551,536 to 493,046 (68.2% fewer); tile data bytes written stayed at 192,156. These are model counters, not native timing measurements.
23 additional synthetic snapshots exercised tall/overlapping/clamped columns, shrink to empty, and selection changes; tile maps matched.
A small instruction-level model of video.asm passed 1,200 randomized row-transfer cases (force, unchanged, sparse and contiguous changes), including correct byte addresses, seek count, RP3 preservation, stack balance and relative branch range. This is not a native assembler/emulator run.

## Studio checks
1. Build project with Boot / O3; verify ROM/BSS fit.
2. Rapidly navigate across top piles and long tableau columns; select/cancel, draw/recycle and move cards. Confirm no stale tiles and no missing empty-card outline.
3. Test F3/F4 automatic foundation and F5 undo, including last-card moves and undo after recycling.
4. Check F2 new game, timer, F6 mute/resume, win/fanfare and F10 return to shell. Listen for interruptions while moving cards rapidly.
5. Native AHN-8 build, timing, playback and visual tear/flicker tests are pending in Studio.

# AHN Solitaire v0.5.5 — interrupt-buffered keyboard
Same IRQ.1 BIOS, Boot/O3. Timer callback captures raw scan bytes before music (including when muted or fanfare finished). 32-byte software FIFO, 35 additional BSS bytes. Existing scan-code parser retained; no synthetic key repeat. Hardware FIFO is left intact when software queue is full. On hardware overflow/error, discard queued bytes, flush up to 32 hardware bytes, and signal foreground to reset prefix state. Foreground dequeue masks IRQ briefly; assumes IRQ enabled during main loop. No direct keyboard reads in foreground. Timer shutdown remains unchanged. This improves buffering during rendering, not rendering throughput; 10 ms sampling can add input latency. Native compilation and execution unverified. Test rapid arrows, release sequences, F6 mute/resume, F2, F5, F10, and music during redraw.

# AHN Solitaire v0.5.4 — compact IRQ audio
Requires the same IRQ.1 boot ROM; Boot / O3. Replaces 6,400 bytes of fixed-width events with 1,600 one-byte events and a 116-byte pitch table. Codes 0 and 1 mean unchanged and note-off; other codes are byte offsets into the pitch table. All 1,600 original voice events were round-trip verified. RP3 is used only inside the callback and restored by the resident IRQ dispatcher. Timer, swing, fanfare, patch data and gameplay unchanged. No new static RAM. Native build, playback and ISR timing not measured. The new lookup adds work to pitched events while reducing skip/off work; overall cycle improvement is not asserted.

# AHN Solitaire v0.5.3 — IRQ candidate
Requires the tested IRQ.1 boot ROM. Boot / O3. Timer 0 at 100 Hz, BIOS callback at 800E, assembly-only scheduler; no C runtime or BIOS calls inside callback. FM writes are owned by the callback except initialization and interrupt-masked controls. F6 pauses/resumes, F2 resets song, F10 stops timer and clears callback. Victory detected after input action before rendering. Original song and patches retained; expanded ROM event records trade ROM for ISR simplicity. Repeated note-offs are issued for zero notes. Timing is guest time; missed timer expirations may coalesce. Native build and listening tests pending. Check ROM fit, F6/F2/F10, victory and undo, rendering under audio, and return to shell.

# AHN Solitaire v0.5.2

BSS fix: the unchanged 1536-byte Blue Shuffle sequence now resides in an assembly .text table, accessed via a C-callable pointer getter. No new BSS or expansion bank needed. All other audio and gameplay behavior retained. Build Boot/O3. Native build and playback not tested.

AHN Solitaire v0.4.2
Boot target, O3. F5 undoes one successful move or stock action, up to 128. F4 automatic sequences undo one transfer at a time. Score: +10 foundation, +5 reveal, +5 waste to tableau, -15 foundation to tableau, -20 recycle; floor zero. Undo restores score and moves but not elapsed time. Timer uses guest uptime, stops on win, resets on new deal. History uses 9728 bytes across expansion banks 24–27, 32 snapshots per bank. Previous bank selection is restored after each operation. A failed bank selection disables existing undo history on save; gameplay continues. Native build and emulator tests pending.

Empty tableau slots now render all three tile rows.


## v0.5.0
Original 16-bar eight-voice FM soundtrack, 120 BPM with light swing. F6 toggles audio. Winning plays a one-shot fanfare; F2 starts a fresh loop. Audio uses cooperative millisecond polling, including during VRAM row updates. Percussion uses short FM tones, not samples. Native build and listening tests pending.

## v0.5.1
Original two-chorus C blues, 24 bars, ~107 BPM, swung eighths. Skip redundant note-offs; audio polling removed from VRAM row loop, keyboard sampled first. Long redraws can delay music events; native performance and listening tests pending.
