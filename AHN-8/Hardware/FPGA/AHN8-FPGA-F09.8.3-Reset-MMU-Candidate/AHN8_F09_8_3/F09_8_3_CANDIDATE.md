# F09.8.3 — Finish essential debugger functionality

## Routed baseline
F09.8.2 report supplied by user (2026-12-29 16:29): logic 8341/8640
(299 free), CLS 4279/4320 (41 free), FF/register 3614/6771, BSRAM 25/26,
DSP 8.5/10, I/O 44/71. Setup +0.400 ns, hold +0.565 ns,
recovery +0.524 ns, removal +1.321 ns; 40 active SDC commands.
F09.8.3 is a new candidate, not an accepted Gowin route.

## Changes and area rationale
Reuse the existing button-driven warm-reset FSM with a synchronous
remote pulse ORed into IDLE admission. CPU/bus drain and physical reset
button behavior are otherwise unchanged. The debugger reuses its
receive address shift register and reply snapshots; new state consists
of reset pulse, two-bit phase and one-cycle guard (four RTL FF).
The existing registered CPU reset distribution needs the guard to avoid
stale boundary completion. Bank and overlay already exist in the MMU;
they are wired through the memory/core/top without new storage.
No new DSP, BSRAM, pin, clock, vendor IP or timing constraint intended.
Decode and mux logic will consume some additional fabric; the exact
mapped LUT/CLS cost and timing must be measured in Gowin.

Five active RTL files changed (debug UART, warm reset, core, memory
system, board top); unused legacy PSRAM top ties the new input low.
CPU, MMU implementation, audio/video, SD, expansion interfaces,
diagnostic ROM, IP and pin/timing constraints are byte-identical.

## Board test
Disconnect any unsafe/incompatible expansion fixture. Wait until the
diagnostic ROM finishes. Use the onboard debugger serial port, not the
expansion UART. Flush/unmount any guest filesystem *before* HALT;
RESET is not a filesystem flush and cannot preserve unsaved data.
The SD-active check prevents interrupting a controller transfer,
not application-level writes already buffered by software.
The warm-reset path does not intentionally rerun cold PSRAM BIST;
peripherals reset normally and the diagnostic itself modifies RAM/VRAM
when resumed, so do not treat it as a guaranteed data-preserving reboot.

    python tools/ahn8_debug.py --port COM5 --halt
    python tools/ahn8_debug.py --port COM5 --mmu
    python tools/ahn8_debug.py --port COM5 --warm-reset
    python tools/ahn8_debug.py --port COM5 --regs
    python tools/ahn8_debug.py --port COM5 --mmu
    python tools/ahn8_debug.py --port COM5 --resume

Expected: reset completion, bank 0, overlay OFF, fresh reset-vector
boundary, debugger hold remains active until RESUME. Diagnostic reruns
and board results should match F09.8.1. Try normal breakpoint/STEP as
regressions. Check route fit, all SDC bindings and nonnegative timing
slack, then return the new pnr archive.

## Local verification
See validation/F0983/RESULTS.txt. Run:
    python tools/debug_subset0982.py
    python tools/check_reset0983.py
    python tools/check_breakpoint0982.py
    python tools/test_debug_cli.py
    python tools/test_diag0981.py
    python tools/check_clock_binding.py

The source-driven restricted RTL tests are two-state models, not
general Verilog simulation. An extended full SoC test is included in
sim/debug_memory_integration.cpp but cannot be run without Verilator.
Gowin fit and hardware remain unverified. Next roadmap step after
accepted route: Studio v2.4.0 hardware debugger integration, then F09.9.0.
