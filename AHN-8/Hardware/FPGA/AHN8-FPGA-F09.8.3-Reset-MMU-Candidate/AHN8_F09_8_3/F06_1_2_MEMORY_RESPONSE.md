# AHN-8 F06.1.2 — shared memory response candidate

Open AHN8_F06_1_2.gprj in Gowin. Use the same settings as F06.1.1 and rebuild synthesis and P&R. The top remains ahn8_tang9k_f04_top with the audio/sprite demo. Keep the routed F06.1.1 as a fallback.

## Response timing

The arbiter uses the system-clock mailbox output directly. This removes 128 bits of declared storage. The PSRAM-side holding register, synchronized toggles, settle cycles, system-side data capture, owner and response flags remain. There is still one outstanding transaction.

1. At edge N the mailbox captures data and asserts backend valid.
2. At N+1 the arbiter registers client valid and error. The mailbox holds the data.
3. At N+2 the client samples the response. The arbiter can accept another request on this edge.

Sample data only with client valid. It can change one cycle earlier while invalid. A replacement backend must meet this hold requirement. A sticky fault clears the shared slot on the edge when the arbiter sees the fault, including failure before backend acceptance. A fault first detected at N+1 preserves the successful response through sampling at N+2.

## Timing review

The engine fault is sticky until reset. It feeds a two-stage synchronizer. The active SDC bounds the route to stage zero at 10 ns and excludes just that asynchronous hold check. This changes analysis, not physical delay. Verify both endpoints resolve in the new mapping and that the stage-zero to stage-one path remains timed. No clock groups or recovery checks are disabled.

Compare against 7712 logic, 4189 CLS, 3651 registers and 24 BSRAM. Check arbiter (165 registers) and mailbox (373 registers) together. Inspect mailbox data fanout to CPU and VDP, bundle constraints and audio setup (+0.116 ns previously). Check hold (-0.129 ns previously) and HDMI and PHY reset recovery separately. Worst recovery was -2.084 ns. Reset timing remains open. Actual resource savings and timing require Gowin. No bitstream or board qualification included.

## Simulation

Run from the project directory with Verilator 5.054 and C++20.

- bash tools/run_response.sh
- bash tools/run_tests.sh
- bash tools/run_audio_tests.sh

See validation/F0612 for this revision. Earlier logs and milestone documents are historical. The top lint uses vendor stubs with existing MMU width and timer case warnings. Simulation does not model physical metastability or vendor PHY timing.
