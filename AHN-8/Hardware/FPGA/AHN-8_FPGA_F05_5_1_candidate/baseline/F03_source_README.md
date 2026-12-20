# AHN-8 FPGA F.0.3 — real PSRAM controller integration

**Status: source release, cycle-level validation passed; vendor IP generation and
Gowin implementation still required. No fabricated bitstream is included.**
Target: Sipeed Tang Nano 9K, GW1NR-LV9QN88PC6/I5 (GW1NR-9C), 27 MHz oscillator.
Studio v2.3.1 ABI, CPU ISA, ROM image, and logical memory map are unchanged.

## 1. What changed

- 8 MiB physical PSRAM, using two 4 MiB channels inside the FPGA package.
- Full cold-start memory test: write an address-specific pattern to every
  16-byte line, read and compare, clear every line, verify every line is zero.
  Both calibrated channels must be ready before starting. CPU stays in reset
  until external test and local BRAM clear have succeeded.
- 16-byte line reads, byte-masked writes, one coherent read cache. Writes
  invalidate a matching line; there is no speculative write acknowledgement.
  No transaction replay. Read/command watchdogs and sticky fault latch.
- Three physical-memory requesters: CPU, future VDP, future debugger.
  Round-robin arbitration; responses identify the owner. Reserved client ports
  exist but are tied inactive in the standalone board top. VDP deadline
  arbitration and the actual video/debug interfaces come in later stages.
- 27 MHz system clock, 4 MHz average CPU slots (not 4 MIPS);
  PSRAM 81 MHz clock, 40.5 MHz user interface. Two-way single-entry CDC mailbox
  with synchronized toggles and settled, held payloads.
- FPGA reconfiguration is cold reset; S1 is **warm reset**. Warm reset waits for
  instruction boundary and drained memory, resets CPU + MMU bank/overlay, and
  preserves program RAM and PSRAM. S1 held during BIST is not a cold reset.
- Diagnostic ROM checks logical memory map, writes, executes from RAM, detects
  invalid banks, and checks prior successful boot's persistent sentinel
  before rerunning on warm reset. Actual 4 KiB BIOS remains included; no
  peripheral-enabled BIOS boot is claimed yet.
- 16 KiB program RAM resident in BRAM (4 pages, 0x1000–0x4FFF).
  Remaining 12 KiB 0x5000–0x7FFF is backed by PSRAM; this frees 6 BRAM blocks
  compared with F.0.2 while preserving every guest address. The physical
  storage layout in the frozen architecture stays unchanged.

## 2. Open and configure Gowin EDA (Windows)

1. Extract the archive to a short path such as C:/AHN8/F03. Open
   AHN8_F03.gprj. Device must be GW1NR-LV9QN88PC6/I5. In Project Configuration,
   set top module **ahn8_tang9k_psram_top**; select Verilog/GowinSynthesis.
   Synthesis global frequency estimate 27 MHz, actual timing from SDC.
2. **Generate the PSRAM IP before building.** Tools > IP Core Generator >
   Memory > PSRAM Memory Interface HS (plain HS, dual-channel).
   Set module/entity name **AHN8_PSRAM_IP**, language Verilog.
   Configure dual channel, 32 Mbit per channel (64 Mbit total), x8 physical
   per channel, 32-bit user data per channel, 21-bit user addresses per
   channel, **16-byte burst**, 81 MHz memory clock. Leave vendor calibration,
   timing and latency defaults for this device and frequency. Options names may
   differ by EDA version; verify the generated port list and actual burst mode.
   Add generated .v and any required supporting files to the project.
   Do NOT add the generated example top or behavioral model to synthesis.
3. Generate Gowin rPLL (not PLLVR): module **AHN8_MEM_PLL**; input 27 MHz,
   CLKOUT 81 MHz, enable LOCK; no dynamic configuration. Add its generated .v
   file. It must expose clkin, clkout, lock. If the chosen PSRAM IP actually
   requires clk_d, also enable PLL CLKOUTD divided by 4 (20.25 MHz) and verify
   the generated template. Prefer plain HS which does not require clk_d.
4. Compare the generated instantiation template (.veo, .v or editor output)
   with rtl/ahn8_tang9k_psram_top.v. Plain HS older releases do not expose
   cmd_rdy; default wrapper handles those. If the actual template has
   cmd_rdy0 AND cmd_rdy1, uncomment the AHN8_HAS_CMD_RDY define. If it has
   clk_d, uncomment AHN8_HAS_CLK_D and ensure PLL clkoutd is present.
   Do not guess at different ports, widths or burst modes. If the IP
   configuration UI lacks a matching 16-byte dual mode, stop and send the
   screenshots and both generated templates; do not silently use 32-byte mode.
5. The Sipeed board has internal PSRAM pin connections: keep the exact
   O_psram_* and IO_psram_* top port names, do not manually assign QN88 pins
   to these buses. The CST constrains the 27 MHz oscillator, S1 and six LEDs.
   If Gowin asks for special internal PSRAM pin assignment, report the issue;
   do not assign arbitrary physical package pins.
6. Run Synthesis, then Place & Route. Generate Bitstream only after successful
   timing review below. Never substitute a behavioral model for the vendor PHY.
   For remote review, ZIP the project with both generated IP dirs (including
   .ipc and .veo/template) and both implementation result directories.
   If an encrypted IP file cannot be shared, send the generated template,
   configuration screenshot, reports and logs instead.

### Configuration checklist

| Item | Required |
|---|---|
| Device | GW1NR-LV9QN88PC6/I5 |
| CPU system | 27 MHz, 4 MHz average slots |
| rPLL | 27 -> 81 MHz, lock output |
| PSRAM | plain HS dual-channel, 2 x 32 Mbit |
| Burst | 16 bytes, 4 x 32-bit beats |
| Address | 21 bits per channel, 16-bit word units |
| IP ports | cmd, cmd_en, wr_data, data_mask, rd_data_valid, rd_data, init_calib for each channel |
| PSRAM clk_out | 40.5 MHz |
| Implementation | ahn8_tang9k_psram_top |

## 3. Timing / CDC gate (before programming)

- Required: no setup or hold violations on the 27 MHz fabric, 81 MHz PHY
  clocks and 40.5 MHz memory user clock, plus vendor IP's internal constraints.
  Ensure clock report includes all three; check PLL generated clocks. If user
  clock not inferred, set the actual post-synthesis net/pin clock constraint
  at 24.691 ns (see SDC comment). Do not create conflicting clocks.
- Review core/mailbox synchronizer stages: asynchronous attributes should
  preserve both stages, and no combinational logic between the two.
- The mailbox holds request_payload until the response is consumed, and
  response_payload until next response. Each synchronized toggle crosses two
  receiving registers, then one extra receiving edge precedes capture. Check
  actual routed path delays from request_payload registers to command
  registers and response_payload registers to s_rsp_data/s_rsp_error.
  Conservative max datapath budgets: <= 24.691 ns for system->memory payload
  and <= 37.037 ns for memory->system payload, including bus skew.
  This is a physical signoff requirement, not established by RTL simulation.
  Apply tool-supported explicit max delay constraints if required using
  actual synthesized start/end names; preserve normal intra-domain timing.
  Do not simply make all inter-clock paths false paths.
- SDC currently provides the reference clock and conservative guidance.
  Exact generated-IP clock constraints and implementation-specific CDC
  constraints must be reviewed from the local Gowin build.
- In the actual board top the two optional physical clients are inactive.
  Full subsystem including those ports is tested separately.

## 4. Hardware acceptance (when board arrives)

Program only the standalone Nano 9K using its onboard USB programmer, first
with SRAM mode. Disconnect carrier and external peripherals. Use the built-in
USB power connection for this test. Never program a build with negative slack or
unresolved implementation warnings. Expect cold test to take approximately
1.2 s in the model (calibration and actual PHY waits add time; up to 10 s
before watchdog). LED bits are active-low; values here are logical ON bits:

| LED pattern (bits 5..0) | Meaning |
|---|---|
| 000001 alternating with 100000 | calibrating / cold test running |
| 000011 | CPU diagnostic executing |
| 101010 (0x2A) | diagnostic passed |
| 010101 (0x15) | guest diagnostic failed |
| all LEDs flashing | physical-memory fault or initialization timeout |
| 001100 | S1 warm reset held |

After pass, hold S1 briefly: 001100 while held; release, expect 101010 again
without full cold BIST. Repeat 5 times. Power cycle or reconfigure to repeat
the complete destructive cold BIST. Record a short video or photos and the
timing report. A failure during BIST is not a successful boot: stop, report
LED behavior and local configuration.

The diagnostic exercises the guest-mapped addresses on channel 0.
The destructive full-channel sweep hits both channels; randomized byte
masks on channel 1 have been tested in the model, not yet on silicon.
Physical signal integrity, calibration, mask behavior and timing require
real hardware; this source release is not a hardware pass.

## 5. Reproduce simulation

With Verilator 5.x and C++ compiler, run bash tools/run_tests.sh.
Engine bench runs full production 8 MiB BIST and byte/line access regression.
Core bench uses BIST_LAST_LINE=255 (4 KiB prefix) to speed up independent-clock
integration; the modeled memory outside that prefix starts at zero. Hardware
wrapper has full production BIST; no override. The model tests user-interface
transactions only and is deliberately not a replacement for the encrypted
vendor PHY. Build logs and test transcripts are in validation/. F.0.2
reference provenance and regression results in baseline/ are unchanged.
The diagnostic image and ROM generated by the existing SDK assembler and
tools/make_memory_roms.py are included. No .NET installation is needed for
Gowin build. Standalone physical test doesn't need Studio.

## 6. Source map and remaining milestones

- rtl/ahn8_psram_engine.v — PHY user-port sequencing, full BIST, masked writes
- rtl/ahn8_mem_cdc.v — two-clock mailbox, timeouts
- rtl/ahn8_mem_arbiter.v — three-requester arbiter
- rtl/ahn8_warm_reset.v — drain and hold guest reset
- rtl/ahn8_f03_core.v — CPU, MMU, memory pipeline integration
- rtl/ahn8_tang9k_psram_top.v — board clocks/pins and vendor IP binding
- constraints/ — board CST and base SDC
- demo/ — boot image and diagnostic source/listing/binary
- sim/ — test drivers and vendor-independent model
- ip/ — generation instructions; IP binaries not redistributed.
- validation/ — actual executed checks and F02 local build review.

F.0.3 exit criteria: local synthesis/P&R, report review, and real PSRAM
test. Next F.0.4: video timing/scanout and VDP memory integration; reserve
second PLL for video. Later: audio, interrupt/timer and physical peripheral
interfaces, RP2040 USB bridge, storage, debugger transport, full BIOS boot.
No changes to motherboard A25 or Studio v2.3.1.

## References

Gowin IPUG943-1.2E (HS / HS 2CH), port list and timing:
https://www.gowinsemi.com/upload/database_doc/1185/document/60fa7b24b5337.pdf
Gowin IPUG943-1.5E (newer cmd_rdy interface), tables 4-2 and 5-2:
https://www.gowinsemi.com/upload/database_doc/2096/document/69b8610d60cca.pdf
Tang Nano 9K documentation:
https://wiki.sipeed.com/hardware/en/tang/Tang-Nano-9K/Nano-9K.html
Board-specific 81 MHz / dual-channel example (reference for IP configuration,
not reused source code):
https://community.element14.com/technologies/fpga-group/b/blog/posts/tang-nano-9k-using-internal-psram-in-gowin-fpgas
