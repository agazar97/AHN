# AHN-8 FPGA F09.4.1 — debugger physical memory write candidate

Open **AHN8_F09_4_1.gprj** in Gowin. This candidate extends the
successfully routed F09.4.0b with single-byte physical PSRAM writes.
It is a source release, not a hardware-verified bitstream.

## Changes

- Protocol 1 command 0F WRITE_MEM, four-byte address/data payload,
  CRC validation, exact length and 23-bit address validation.
- Writes are accepted only while confirmed debugger-held and not
  stepping, resetting or quiescing; acknowledgment follows the existing
  owner-qualified memory response, not mere command acceptance.
- Reuses the UART status snapshot byte for write data rather than
  allocating another payload register. No new dedicated RAM or
  memory port. The existing arbiter, CDC, byte masks, cache and VDP
  coherence paths are used; enabling the previously tied-off write
  signals can still increase mapped area.
- Python host supports --write ADDRESS VALUE. Sends once and verifies
  with a separate READ_MEM. Never automatically resends a write.
- No changes to the CPU, MMU, APU, VDP, PSRAM engine, generated IP,
  clock/reset architecture, pin assignments or physical/timing
  constraints. The F09.4.0b PRIMARY PSRAM reset constraint is retained.

See F09_4_1_PROTOCOL.md for interface semantics, including uncertain
write outcomes and limitations. No logical, MMIO or register writes.

## Reference: measured F09.4.0b Gowin result

| Resource or slack | Routed baseline |
| --- | ---: |
| Logic | 8325/8640 |
| CLS | 4296/4320 (24 free) |
| Registers | 3603/6771 |
| BSRAM | 25/26 |
| Setup | +0.599 ns |
| Hold | +0.479 ns |
| Recovery | +0.524 ns |
| Removal | +1.388 ns |
| Violated endpoints | 0 |

The PSRAM reset net was routed PRIMARY in the baseline. This is not
a fresh F09.4.1 report. Area and timing must be measured again, since
only 24 CLS were available.

## Build and accept

1. Extract the complete ZIP to a new folder. Open AHN8_F09_4_1.gprj.
   Use ahn8_tang9k_f04_top, GW1NR-LV9QN88PC6/I5 and the same Gowin
   project settings as F09.4.0b (SSPI as regular IO for P56, JTAG retained).
2. Clean & Rerun All. Check synthesis and PnR, and retain full reports.
3. Review all clock groups and paths, with zero violating endpoints and
   positive setup, hold, recovery and removal slack. Confirm the
   PSRAM reset is PRIMARY and all inherited clock/reset bindings
   and constraints resolve. Run:

```sh
python tools/check_route.py impl/pnr
python tools/check_reset_routing.py impl/pnr
python tools/check_psram_timing.py impl/pnr/AHN8_F09_4_1_tr_content.html
```

4. If this passes, physically test on a known disposable PSRAM address
   (read original, write, verify, restore if appropriate). Keep the
   verified baseline for rollback. Do not write to arbitrary live
   program, filesystem, framebuffer or BIOS-managed storage.
5. The next feature should wait for route/timing sign-off.

## Local validation

Fresh logs under validation/F0941 and validation/engine_test.log.
The UART test covers all 256 data byte values and malformed requests,
halt qualification, grant/completion/error/timeout and reset cases.
CPU stepping, core memory tests (four clock configurations), the full
8 MiB PSRAM engine model, HDL clock/reset binding checks, and combined
HDMI/PSRAM reset simulations passed. The added end-to-end serial
integration test includes the real monitor, core arbiter, CDC and PSRAM
engine with the behavioral memory model, both channels and adjacent
byte preservation. Nine Python CLI unit tests passed.

The actual F09.4.0b PnR report was accepted by the updated checkers.
No F09.4.1 Gowin synthesis/PnR or real-board testing was performed.
