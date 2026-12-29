# F09.6.2 — Local peripheral commit timing and FIFO arithmetic

## Starting point
The supplied F09.6.1 Gowin reports completed placement, routing and bitstream
generation on GW1NR-9C. Logic 8209/8640, CLS 4256/4320, registers
3400/6771, BSRAM 25/26, DSP 1.5/10. Setup +0.126 ns, hold +0.512 ns,
recovery +0.524 ns, removal +1.536 ns, zero violated endpoints.
Worst setup: clk_27m, APU state_4_s1/Q to bridge overflow_s1/CE via
MMU and CPU commit logic and FIFO room arithmetic. System clock Fmax
27.092 MHz; serial clock Fmax 144.645 MHz. The previous I2S improvement
remains unchanged. There are 431 free logic cells and 64 free CLS.

## Architecture
Four production RTL files change: ahn8_memory_system, ahn8_mmu,
ahn8_apu_f050, ahn8_input. All others and constraints are byte-identical.

1. CPU retirement *intent* is req_valid && slot && !cpu_rst, derived
   in memory_system. CPU architectural commit remains the same qualified
   signal, visible to the debugger and core; no CPU modification.
   MMU's existing commit input now accepts intent (an already-qualified
   commit remains valid for standalone tests).
2. MMU locally qualifies ordinary peripheral writes/reads with
   response_available = (state==RESPONSE) && initialized && !rst && !fault.
   APU-specific ready gates only the APU commit and CPU response.
   Input, VDP, SD, timer and program writes stay region-qualified.
   Unqualified intent cannot commit while the response is absent, during
   reset, fault or loss of initialization. No bus wait-cycle changes.
3. APU initialized is a register updated on the actual cold-clear completion
   edge and cleared on reset or entry to the default recovery state.
   It remains immediately masked by reset. Render FSM, samples, memory
   and MMIO remain unchanged. This costs one explicit FF and removes
   the unrelated live APU render-state decode from initialization gating.
4. Input FIFO: replace room=32-count+pop, compare length, then tail+room
   with a pre-pop capacity calculation and signed deficit. For legal
   count 0..32 and packet length 1..32, room_base=(head-tail) XOR 32.
   deficit = length-room_base. Overflow iff deficit>0, except a same-edge
   pop removes an exact one-byte deficit. For overflow, saturated tail
   is head+32 or head_next+32; reuse head increment. The final choice
   depends on CPU pop but arithmetic is independent of it.
   Speculative FIFO writes, CRC visibility, captured empty reads and
   simultaneous pop/CRC behavior are unchanged. No extra FIFO RAM or FF.

## Evidence
Flattened elaborated memory-system netlist (Yosys proc; flatten; opt_clean):
| APU render state combinationally reaches | F09.6.1 | F09.6.2 |
| --- | --- | --- |
| Input bridge commit/pop | yes | no |
| VDP commit | yes | no |
| SD write commit | yes | no |
| Timer/PIC write commit | yes | no |
| CPU response ready | yes | yes (required) |

Conservative reachability stops at all storage. This demonstrates removal
of the cross-peripheral structural dependency, not a physical timing
measurement. Reproduce with tools/compare_area0962.py.

Standalone input bridge mapping (Yosys synth_gowin -noiopads):
| Mode | LUT before/after | ALU before/after | FF before/after | wide MUX before/after |
| --- | ---: | ---: | ---: | ---: |
| no-wide | 381 / 381 | 100 / 95 | 204 / 204 | 0 / 0 |
| default | 411 / 411 | 100 / 87 | 204 / 204 | 73 / 76 |

No added RAM/DSP resources. The wide mapping adds three MUX cells while
reducing ALU cells; narrow mapping saves five ALU. Actual whole-chip Gowin
mapping and placement remain unknown. Alternative FIFO arithmetic variants
were rejected for larger LUT/ALU/wide-MUX combinations.
Formal SAT proof covers all legal FIFO pointer/count/length/pop operands,
including simultaneous CRC/pop, and all commit-region qualification inputs.
The cycle-level MMU differential uses unqualified intent on the candidate
and qualified commit on the actual F09.6.1 reference, compares side-effect
strobes, FIFO state, UART/SD pins, response/IRQ/audio/VDP and reset behavior.
Sixteen directed simultaneous CRC/pop cases cover deficit/full boundaries.

## Gowin acceptance
1. Clean & Rerun All on AHN8_F09_6_2.gprj, with same device/settings and
   Use SSPI as regular IO.
2. Require bitstream generation, positive setup/hold/recovery/removal,
   zero violating endpoints, and correct existing reset/clock bindings.
3. Target setup margin >= +0.5 ns. Check all clock domains, particularly
   clk_27m, and the next critical path. No new timing exceptions.
4. Compare with 431 free logic and 64 free CLS; retain F09.6.1 as rollback
   if placement or timing fails. No assumption of exact Gowin resource gain.
5. Save impl/pnr and impl/gwsynthesis. tools/check_route.py and
   tools/check_reset_routing.py accept F09.6.2 but do not replace full
   timing coverage review and physical board validation.

Fresh local test results: validation/F0962/RESULTS.txt.
