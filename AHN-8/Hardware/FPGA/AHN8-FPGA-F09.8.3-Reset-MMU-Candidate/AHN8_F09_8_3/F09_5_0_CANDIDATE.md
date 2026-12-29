# AHN-8 FPGA F09.5.0 — CPU register modification candidate

Open **AHN8_F09_5_0.gprj** in Gowin. This source release extends
the routed F09.4.1 debugger with architectural register writes.
There is no new hardware-tested bitstream in this package.

## Features
- Protocol 1 command 10 (hex) WRITE_REG: R0–R7, PC, SP and FLAGS
  (Z,C,N,V,I). PC and SP are updated atomically as 16-bit words.
- Exact length, CRC, register ID and value-width checks. CPU must be
  confirmed debugger-held at an instruction boundary with a healthy
  initialized core, no stepping, reset or quiesce.
- Single-edge register commit, then ACK. No instruction retirement,
  bus transfer, PSRAM write or mode change is caused by the command.
  Guest HALT and illegal modes remain unchanged; editing PC does not
  automatically wake or clear them.
- UART reuses the physical address payload register and existing
  request state; no extra packet storage or memory port.
- The general-purpose register file shares its existing destination
  writeback selector and data mux. PC/SP/flags use guarded architectural
  assignments within BOUND; no injected guest instruction.
- Python host --set-reg uses one write request and an independent
  coherent READ_REGS verification. Never automatically repeats a write.
- No changes to the MMU, PSRAM engine, timer/PIC, video/audio, generated
  IP, pin assignments or physical/timing constraints.

See F09_5_0_PROTOCOL.md for wire format, usage and limitations.

## Reference: measured F09.4.1 Gowin result

| Resource or slack | Routed baseline |
| --- | ---: |
| Logic | 8308/8640 |
| CLS | 4288/4320 (32 free) |
| Registers | 3603/6771 |
| BSRAM | 25/26 |
| Setup | +0.503 ns |
| Hold | +0.479 ns |
| Recovery | +0.524 ns |
| Removal | +1.713 ns |
| Violated endpoints | 0 |

F09.4.1 routed and produced a bitstream; PSRAM reset on PRIMARY.
F09.5.0's physical utilization/timing is not measured. The CPU
writeback mux and guarded PC/SP/flags assignments may increase logic
or change placement/timing. Only 32 CLS are available in the baseline.

## Build and accept
1. Extract the full ZIP; open AHN8_F09_5_0.gprj. Use the same
   GW1NR-LV9QN88PC6/I5 settings (SSPI as regular IO for P56, JTAG retained).
2. Clean & Rerun All. Confirm resource fit, no constraint errors,
   bitstream generation, positive setup/hold/recovery/removal slack
   and zero timing violations. Save synthesis and full PnR reports.
3. Verify PSRAM reset PRIMARY binding, inherited clock/reset bindings
   and path coverage in Gowin:
   
```sh
python tools/check_route.py impl/pnr
python tools/check_reset_routing.py impl/pnr
python tools/check_psram_timing.py impl/pnr/AHN8_F09_5_0_tr_content.html
```

4. If routing passes, retain F09.4.1 as rollback. On real hardware
   initially use a disposable test program, confirm halt, edit registers,
   read back, restore values as needed, and single-step to check execution.

## Local validation

Fresh automated test logs in validation/F0950. These use Verilator RTL
simulation, C++ behavioral models and Python unit tests, not Gowin PnR.
The UART and CPU boundary tests, serial integration test, CPU reference
comparison, memory/core regression, clock binding and HDMI/PSRAM reset
tests are included and can be rerun using the scripts in tools/.
The baseline route/reset checker logs describe actual F09.4.1 PnR,
not F09.5.0. No physical board validation has been performed.
