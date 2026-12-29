# AHN-8 F06.1.1 • PSRAM line buffer candidate

Open AHN8_F06_1_1.gprj and run the same synthesis and P&R settings as F06.1.0.
Keep the previous routed version for comparison. The top still runs the audio/sprite demo.

## Change
The engine issues one operation at a time. A read miss invalidates the old tag before any refill beat. Four registered 32-bit beats populate one 128-bit line. FINISH publishes the tag and data after the normal gap. A cache hit reuses this line with the original response timing. Matching writes invalidate it. Other writes and malformed requests leave it intact. The response is zero for writes, faults and idle cycles. Earlier idle cycles could retain stale data. Only rsp_valid qualifies the response. The CDC mailbox still captures on a valid response and holds a separate stable payload across domains.

The shared data array needs no reset because publication requires all four beats or a valid tag. The new publish flag replaces the old 128-bit response register and controls output gating. Three declared 128-bit data registers become one plus the flag. Routing and gating costs must be measured in Gowin. No edits to the arbiter, CDC, BIST sequence, PHY, constraints or address map.
The timer's invalid decimal-literal ternary is replaced by the equivalent explicit if/else used for the previous Gowin run.

## Reproduction
Use Verilator with C++20 and run from this directory.
- bash tools/run_tests.sh
- bash tools/run_f0611_timer.sh
- bash tools/run_audio_tests.sh

Current simulation results are under validation/F0611. The original engine run tested a completely missing read. The expanded engine test in this package drops the last two beats instead. Other validation files and older milestone notes are historical. The timer test compares against F06.0.0, not a Studio oracle.

## Compare with the routed F06.1.0
Check total logic 8014, CLS 4236, registers 3906, BSRAM 24, engine 705 LUT / 513 registers. Check ordinary setup +1.193 ns, hold +0.361 ns and recovery -1.475 ns separately. Pay particular attention to the new line_data and publish_line paths to mailbox response_payload. The old PSRAM recovery issue remains open. This package has no new Gowin bitstream or board qualification.

Verilator 5.054 passed engine BIST, four core clock schedules, timer register tests and 667792 differential cycles, APU/I2S and concurrent audio/video tests with 0 and 10 additional PSRAM cycles. Top lint used the included vendor stubs with nonfatal warnings for MMU CLEAR_LAST width and timer PIC case coverage. The one-page clear limit 4095 fits in 12 bits. Unassigned PIC reads default to FF before the case. See lint.log. The physical PLL and PSRAM PHY remain outside the scope of these tests.
