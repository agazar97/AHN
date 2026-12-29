# F09.6.0 — APU lifetime and RAM-port architecture candidate

## Validated starting point
The supplied F09.5.1c Gowin reports show a completed route/bitstream and
positive margins: logic 8356/8640, CLS 4297/4320, registers 3477/6771,
BSRAM 25/26. Setup +0.593 ns, hold +0.570 ns, recovery +0.524 ns,
removal +1.388 ns, zero violated endpoints. The prior F09.5.1b is a
rollback with 8234 logic, 4271 CLS, and setup +0.150 ns.
This candidate retains the F09.5.1c reset, pinout and SDC unchanged.

## Functional changes (only production RTL file: ahn8_apu_f050.v)
- Remove both 24-bit phase mirrors. The modulator's synchronous sine ROM
  address is sourced from the RAM output already valid at ENV_OP (ENV_R4
  has read word zero); RATIO reads word zero ahead of WRITE_M. M_DEPTH
  reads the carrier's phase ahead of C_PHASE. ENV_OP rereads carrier
  word one ahead of ENV_MUL, which writes the incremented carrier phase
  while launching the existing multiplier. The WRITE_C state remains
  present but no longer performs a write. No extra RAM port or state.
  The phase RAM may differ from its reference during a render only.
- Merge 8-bit attack and release latches into existing entry_time.
  ENV_R1 captures attack; ENV_R4 replaces it only for release commands,
  preserving the priority OFF > RELEASE > ATTACK. Decay and reciprocal
  entry retain their original semantics. No envelope values approximated.
- Share the 16-bit modulator sample latch with the noise or post-volume
  panning value after the modulator is dead. Carrier output is separate.
- Gain rounding uses a 17-bit unsigned low-word sum and carry/reduction
  tests instead of an 18-bit signed sum and comparisons. For negative H,
  H + L = unsigned_sum - 65536; for nonnegative H, H + L = unsigned_sum.
  The exact increment predicates are therefore carry && nonzero for
  negative products and carry || all-ones for nonnegative products.
  The existing registered gain pipeline is preserved.
- Unchanged FSM numbers and cycle counts; MMIO, sample clock, I2S,
  master volume, FM, additive, noise, envelopes and panning unchanged.

## Local synthesis proxy
Yosys synth_gowin -noiopads, standalone APU with audio ROM, all ports
exposed. Local primitive counts are **not** whole-chip Gowin utilization.

| Mode | Primitive | F09.5.1c | F09.6.0 | Saved |
|---|---|---:|---:|---:|
| no-wide | LUT | 1302 | 1281 | 21 |
| no-wide | ALU | 295 | 276 | 19 |
| no-wide | FF | 536 | 456 | 80 |
| default | LUT | 1318 | 1299 | 19 |
| default | ALU | 280 | 261 | 19 |
| default | FF | 536 | 456 | 80 |
| default | wide MUX | 142 | 165 | -23 |

Both retain three SPX9 cells, two MULT18X18 and one MULT9X9 cells.
The default mapping adds wide MUXes; different mapper packing and naming
can vary LUT totals. This is not a prediction of physical CLS savings.
Rejected trials included sharing more envelope arithmetic via the main
adder (extra mux/register overhead) and folding pitch or final mixer
storage into the sample register (less favorable mapped area).
Reproduce: python tools/compare_area0960.py (requires pyosys).

## Acceptance in Gowin
1. Open the renamed .gprj, select the same device/synthesis settings and
   Use SSPI as regular IO. Clean & Rerun All.
2. Require placement, routing and bitstream generation, positive setup,
   hold, recovery and removal, zero violated endpoints, and correct
   DDR reset plus five clock PRIMARY bindings.
3. Compare against both F09.5.1c and F09.5.1b. Aim to recover CLS headroom
   beyond 23 free while retaining positive margins; do not accept timing
   regression or worse packing solely on the basis of local estimates.
4. Save impl/pnr and impl/gwsynthesis reports. Run
   python tools/check_route.py <pnr folder or ZIP> and
   python tools/check_reset_routing.py <pnr folder or ZIP>.
   Inspect coverage and timing exceptions in Gowin.
5. The single RAM read -> shared adder -> RAM write path is newly used in
   carrier ENV_MUL; inspect APU timing as well as PSRAM and I2S paths.
   Keep the previously routed F09.5.1c/F09.5.1b as rollback.

Gowin implementation and board validation of F09.6.0 are outstanding.
See validation/F0960/RESULTS.txt for fresh local tests.
