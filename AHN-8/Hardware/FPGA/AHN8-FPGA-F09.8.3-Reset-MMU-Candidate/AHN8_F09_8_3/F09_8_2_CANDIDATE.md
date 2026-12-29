# F09.8.2 — Compact hardware breakpoint

## Baseline and resource budget

F09.8.0 is the latest **routed** baseline: 8249/8640 logic (391 free),
4268/4320 CLS (52 free), 3596/6771 registers, 25/26 BSRAM, 8.5/10 DSP,
44/71 I/O. Worst setup +0.142 ns, hold +0.479 ns, recovery +0.524 ns,
removal +1.515 ns; all 40 SDC active and bitstream generated.
F09.8.1 is the source baseline, not a separately validated route.

Three synthesizable files change relative to F09.8.1:
* ahn8_debug_uart.v: one 16-bit breakpoint address, armed and hit bits,
  16-bit equality comparator and two additional protocol commands.
  The old halt_request register is renamed hold_latched; its output
  is ORed with the immediate match.
* ahn8_f03_core.v: export a qualified BOUND condition, before IRQ/fetch,
  healthy initialized CPU, mode run, not quiescing for warm reset.
* ahn8_tang9k_f04_top.v: wire that qualifier to the existing debugger.

Net state storage +18 FF at RTL level. No packet buffer, new memory
block, DSP, clocks, pins or SDC exceptions. The existing 24-bit receive
address shift register and reply status byte are reused. The comparator
and command decode/reply mux add LUT/packing cost. No trustworthy
mapped LUT/CLS estimate is available locally. Check the narrow baseline
CLS/timing margin in Gowin, especially the PC-to-debug-hold path.
If necessary, rollback is the F09.8.0 validated package.

The CPU ISA/microarchitecture, ALU/DSP, MMU, memory system, peripherals,
clocking, constraints and diagnostic firmware remain byte-identical.
The debugger uses logical PC comparators, not physical addresses;
a match in the bank window applies to every bank at that PC. No
bank-specific breakpoints, watchpoints, trace FIFO, or remote reset
are implemented yet.

## Behavior

1. Halt the CPU using existing HALT and wait for confirmation.
2. Set one PC and arm the breakpoint. Configuration requires healthy,
   explicitly debugger-held CPU; no configuration during a STEP.
3. Resume normally. A match at a CPU BOUND before dispatch asserts
   the existing hold combinationally and latches it on that edge.
   It takes precedence over fetch and interrupt entry at that boundary.
4. The match automatically clears the armed bit, sets the sticky hit
   bit and retains the hold. Existing register/memory/step commands
   work as before. No instruction is overwritten.
5. STEP releases one boundary operation; RESUME does not re-hit the
   consumed breakpoint. To break again, re-arm while held.

The match is disabled during an existing persistent halt, including
single-step. If a breakpoint is armed while halted at its exact PC,
RESUME can immediately hit it without executing an instruction; this
is intentional. A pending IRQ can be the next stepped boundary event.
Peripherals (timer, video, audio, serial, SD) continue running in real
time while the CPU is held. A guest HALT/illegal-mode cannot be made
to resume by the debugger breakpoint.

Cold/system reset clears address, armed, hit and hold. Guest warm
reset clears armed and hit, retaining the stored address for inspection;
the prior persistent manual hold semantics are retained. Clear does
not resume execution. No new reset command.

## On-board quick test

Wait for the F09.8.1 diagnostic program to finish. Its stable idle
loop address in demo/diagnostic-rom.sym is 0x028C. Connect to the
onboard BL702 runtime debugger USB-UART (not expansion UART), install
pyserial if needed, and replace COM5 with the actual COM port.

    python tools/ahn8_debug.py --port COM5 --halt
    python tools/ahn8_debug.py --port COM5 --regs
    python tools/ahn8_debug.py --port COM5 --breakpoint 0x028C
    python tools/ahn8_debug.py --port COM5 --break-status
    python tools/ahn8_debug.py --port COM5 --resume
    python tools/ahn8_debug.py --port COM5 --break-status
    python tools/ahn8_debug.py --port COM5 --regs
    python tools/ahn8_debug.py --port COM5 --step
    python tools/ahn8_debug.py --port COM5 --resume

Expected: armed then HIT (disarmed), registers show PC=028C,
and STEP boundary confirmed. The idle instruction is a JMP to itself,
so PC stays 028C even after a successful STEP. The second RESUME
should report hold released. To disarm manually, halt first then
--clear-breakpoint; resume explicitly if desired.

## Validation

Run (Python and g++ needed for source-derived tests):
    python tools/debug_subset0982.py
    python tools/check_breakpoint0982.py
    python tools/test_debug_cli.py
    python tools/test_diag0981.py
    python tools/check_clock_binding.py

The debugger test directly translates the production RTL's restricted
two-state sequential/combinational subset to C++ and runs the serial
bit-level test bench; it is not standard HDL simulation. It covers
all 65535 nonmatching addresses for a selected breakpoint, pre-edge
hold, endpoint addresses, re-arm, clear, malformed lengths/CRC/range,
STEP and warm/cold reset. Core wiring/equations are independently
checked across 32768 parameter combinations. Existing debugger commands,
diagnostic binary tests, CPU/timer/APU/expansion UART model regressions
passed. See validation/F0982/RESULTS.txt and logs.

Optional standard Verilator integration (not run in this environment):
    bash tools/run_debug_tests.sh
    bash tools/run_debug_memory_integration.sh
The latter now also includes a real CPU pre-fetch stop/step test with
the MMU diagnostic ROM at 0010/0013. No conventional simulator or
Gowin available in this environment.

Please submit the complete new impl/pnr ZIP after Clean & Rerun All.
Require bitstream, no timing violations, all 40 constraint commands
active, same pin/clock coverage, no undriven/implicit breakpoint net.
Use tools/check_route.py to review the candidate report.

Next: F09.8.3 remote reset and MMU state if resources permit;
Studio v2.4.0 alignment before F09.9.0 BIOS/bootloader integration.
