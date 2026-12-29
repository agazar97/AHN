# F05.2.2 experimental candidate
Baseline: F05.2.1. Only rtl/ahn8_cpu.v changes functionally. Two pair-wide read ports share byte, word and indexed addressing selection. No intended ISA, cycle, bus or writeback changes. Existing validation logs are historical, not results for this candidate. No HDL simulator or Gowin available in authoring environment. Run tools/run_tests.sh and all existing subsystem regressions before acceptance. Build AHN8_F05_2_2.gprj and compare against F05.2.1 (CPU 1359 LUT+ALU, FPGA 7271 LE, CLS 4048, BSRAM 26). Revert if timing or functional behavior regresses.

Selector algebra checked for all 65,536 opcode/selector combinations in Python; this is not HDL simulation or full CPU equivalence.
