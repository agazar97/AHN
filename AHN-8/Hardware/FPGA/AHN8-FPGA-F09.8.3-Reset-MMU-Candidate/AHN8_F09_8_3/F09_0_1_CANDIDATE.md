# AHN-8 F09.0.1 — debugger optimization and HDMI timing candidate

Full Tang Nano 9K project based on routed F09.0.0. The source includes the
existing audiovisual/SD/input demonstration and PC USB-UART identification and
status tool. F09.0.1 retains every feature in F09.0.0, including the wire protocol.
No CPU control or guest memory editing is added yet.

## Build and accept

1. Extract the complete archive to a clean directory and open
   **AHN8_F09_0_1.gprj**. Use top ahn8_tang9k_f04_top, part
   GW1NR-LV9QN88PC6/I5 and the prior successful build options.
2. In Project > Configuration > Place & Route > Dual-Purpose Pin enable
   **Use SSPI as regular IO** (P56 for the separate Pico link). Keep JTAG enabled.
   Keep the supplied CST and unchanged SDC. Clean & Rerun All.
3. Check logic/CLS utilization, pin locations, all reported clock domains and
   setup/hold/recovery/removal, pulse width and constraint coverage.
   The report checker now understands the debugger's bank 2 pin assignment
   and reports every timing category even when one fails.
4. Save the whole PNR and synthesis reports. Run
   `python tools/check_route.py impl/pnr` and
   `python tools/check_psram_timing.py impl/pnr/AHN8_F09_0_1_tr_content.html`
   (both also accept a single-build ZIP).
   The detailed checker expects a rising serial-clock HDMI reset source in
   this release. For older reports pass --legacy-pixel-reset.
5. The accepted F08.1.0 is a timing-clean fallback. F09.0.0 routed but did not
   close timing, and F09.0.1 must be routed before being accepted.

## Baseline report (26 December 2026)

| Resource | F09.0.0 used | Total | Free |
|---|---:|---:|---:|
| Logic | 8305 | 8640 | 335 |
| CLS | 4281 | 4320 | 39 |
| Registers | 3591 | 6771 | 3180 |
| BSRAM | 25 | 26 | 1 |

Worst reported slack (ns): ordinary setup +0.741, hold +0.558,
recovery -0.174, removal +1.303. Four setup-category violations are the
same shared tmds_reset Q to each of the four OSER10 RESET pins. Bitstream
generation was successful. The pin report assigns debug_tx P17 in bank 2
and debug_rx P18 in bank 2, both LVCMOS33. Pico P56/P57 are bank 1.

## Changes

### HDMI serializer reset

The former launch was the falling pixel-clock edge, with only 3.968 ns to
the rising 126 MHz serial edge in Gowin. The four paths each missed recovery
by 0.174 ns despite the common register being placed at R2C40.

Both new release registers are clocked on the rising serial clock. The
existing stage-2 pixel reset still asynchronously presets both flops on lock
loss, including when either clock stops. The first release stage takes the
final pixel reset state, then the second stage takes that value one serial
cycle later. Thus release needs two serial rising edges after pixel rise 4;
the four lanes share the same reset and no raw divider-to-preset path is
introduced. The existing output register target R2C40 is retained. The change
targets a full 7.937 ns FCLK rising-to-next-rising recovery interval, subject to
actual clock skew, mapped edge and routing. No timing exceptions were added.

Review both recovery and removal from the new launch to all four OSER10
RESETs on all applicable PCLK/FCLK edges. Check pixel pipe stage 2 to the
new PRESETs, stage 3 to the first serial register D, the two serial
registers, and both PLL lock/loss paths. Do not waive paths to make the
report pass. If paths are absent from the worst-25 report, export individual
endpoint reports or larger path counts.

### Debugger area

The existing 1 ms timer enable is tapped through the MMU, memory system and
core as a read-only timebase. It does not derive a separate clock or alter any
timer or guest functionality. It runs before memory initialization and
independently of CPU execution. A guest warm reset can briefly restart its
phase; the monitor itself remains live. The 101-tick idle gap corresponds to
100–101 ms under uninterrupted timing. The CLI waits 150 ms between retries.

RX and TX share a single bit timer, phase counter, byte shifter and packet
counter with explicit byte-boundary events. The CRC-16 engine folds one
MSB-first bit each cycle for eight cycles after a byte event, using the
stable UART shifter. This fits easily between bit transitions. The CRC
polynomial, sync, sequence, commands and status semantics are unchanged.
The version field advances to F09.0.1. The monitor continues to use P17/P18
at 115200 baud 8N1 with no extra BSRAM.

### Video RAM and palette forwarding

The pattern and OAM mirrors share one captured write-data byte. All writes
on an edge use exactly the same data, including the explicit zero clear.
Per-bank collision flags remain separate. The palette low/high write
enables are mutually exclusive, so its forwarded byte also uses one register.
All RAM arrays, address decodes, latency, collision handling, cold/warm reset,
guest map and graphics capabilities remain unchanged.

The old and new forwarding data are observable only when the corresponding
collision flag is high. A candidate that rewrote the pattern-address range
and a candidate that rewrote the RGB444 TMDS lookup were rejected after
mapping. CPU decoder/read-mux experiments were also not retained.

## Standalone mapping estimates (Yosys 0.52, GW1N)

The comparison sums the three modified standalone modules. The new
millisecond input needs no new timer counter. Figures exclude the board
top reset flop and do not predict packing.

| Mapping | F09.0.0 | F09.0.1 | Saved |
|---|---:|---:|---:|
| Four-input LUT mapping, LUT1–4 | 653 | 617 | 36 |
| Default mapping, LUT1–4 | 1112 | 938 | 174 |
| Default wide mux cells | 601 | 462 | 139 |
| ALU cells | 164 | 158 | 6 |
| Flip-flops | 266 | 227 | 39 |

Specific UART savings are 51 LUT1–4 in four-input mapping, or 136 in
default mapping. Mapped RAM counts in the compared modules are unchanged.
These are alternative mapping estimates, not additive. The palette
replacement has a higher four-input LUT count but lower default LUT/mux
counts and four fewer registers. Gowin actual resource use is not known.
The original system has only 39 free CLS; the savings may still leave
insufficient room for F09.1.0. Do not infer physical occupancy from LUT counts.

The original user F09.0.0 routing report has been rechecked, including pin
bank, with the corrected tools. See validation/F0901/baseline_route.log and
baseline_detailed_timing.log. They deliberately report the historical timing
failure. No new Gowin bitstream or physical board qualification is included.

## Reproduction and first board test

Use Python 3, Bash, Verilator 5 with a C++20 compiler and optional Yosys 0.52.
All prior validation folders are historical except validation/F0901 and the
new builds explicitly emitted by its tests. For this release:

```sh
python tools/check_clock_binding.py
python tools/test_debug_cli.py
bash tools/run_debug_tests.sh
bash tools/run_hdmi_reset.sh
bash tools/run_local_vram_tests.sh
bash tools/run_vdp_tests.sh
bash tools/run_mmu17.sh
bash tools/run_audio_tests.sh
python tools/compare_area0901.py
```

The ROMs, CPU, PSRAM logic, SD engine, Pico UF2, audio engine, video encoder,
HDMI pins and clocks remain unchanged. Simulation stubs are excluded from
synthesis. The first real board test remains SRAM programming followed by
HDMI, PSRAM and SD diagnostics and the USB-UART PC tool. See
F09_0_1_PROTOCOL.md and historical F09_0_0_DEBUGGER.md for PC connection
instructions, using the new project and this build's INFO version.

Once F09.0.1 passes route and timing with sufficient space, proceed to the
instruction-boundary halt/resume/reset/step milestone. No functionality is
removed to force a smaller device fit.
