# AHN-8 F06.1.4 — shared timer datapath

Open AHN8_F06_1_4.gprj and run synthesis and place & route with the F06.1.3 settings. Keep the previous project as a fallback. Only rtl/ahn8_timer_pic.v changed in the synthesis file list. The audio/sprite demo, F300–F3FF interface, 27 MHz clock and timing constraints are unchanged.

## Timer operation

All four expiration decisions use registered zero flags on the same 1 MHz tick. Interrupt latches, one-shot stops and periodic decisions therefore remain parallel. A status clear committed on that edge wins over expiration as before.

One shared update port writes a count, prescaler phase and active scale. On the tick it handles the addressed row, using values from before the write. The remaining enabled rows enter a pending mask. A CPU write to a pending row forces service before that write can replace the old reload or prescale. A restart supersedes the queued operation. Reads and snapshots use a separate count bypass so even a pending row is immediately visible. Reset discards pending work and masks uninitialized rows until start.

## Integration requirement

This version assumes the existing MMU timing. A local transaction traverses IDLE, READ_LOCAL, CAPTURE and RESPONSE, with at least four clocks between committed timer writes. Every non-restart clock with work pending drains one row. With at most three rows outstanding, the next four clocks suffice even with one competing restart. A tick arrives every 27 clocks. Reads never delay writeback. A different bus master issuing uninterrupted restarts could starve the queue. Recheck the bound before changing the bus. The testbench fails if work survives until the next tick.

## Reproduction

Run from the project directory with Verilator 5.054 and C++20.

- bash tools/run_f0614_timer.sh
- bash tools/run_tests.sh
- bash tools/run_audio_tests.sh

See validation/F0614 for this revision. Earlier logs are historical. The differential test uses the F06.1.3 timer with only its module name changed, plus the F06.0.0 reference. It checks outputs before and after each test edge, reconstructs pending state for comparison, and stresses simultaneous expiry, W1C, count snapshots, frequent restarts, resets and randomized traffic beyond the MMU rate. It is a regression against prior RTL. Top lint uses vendor stubs with existing MMU width and timer case warnings.

## Gowin checks

Compare timer hierarchy against 757 LUTs, 35 ALUs, 274 registers and 30 distributed RAM units. Inspect memory inference, total logic (7729), CLS (4131), registers (3522), BSRAM (24) and DSP (1.5). Verify 27 MHz timing through slot selection, decrement, zero detection and count bypass to the MMU. The previous ordinary setup and hold margins were +0.904 ns and +0.565 ns. PSRAM reset recovery was -1.686 ns and remains open. This source candidate includes no new bitstream or board qualification.
