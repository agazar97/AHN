# AHN-8 FPGA F05.0 — initial audio subsystem

Target: Tang Nano 9K / GW1NR-LV9QN88PC6/I5, Gowin Education 1.9.11.03.
**Development candidate, not final hardware-compatible APU.** Based on F04.3
successful user Gowin build; its hold and PHY recovery issues are documented.
Keep F04.3 as fallback.

## Open and build in Gowin

1. Extract this archive into a new version folder. Open **AHN8_F05_0.gprj**.
2. Keep the existing target, top `ahn8_tang9k_f04_top`, timing-driven
   placement and hold correction settings. No new vendor IP generation.
3. Run Synthesize, Place & Route, and Generate Bitstream. Do not program
   hardware until fit, pin assignment, clock and timing reports have been reviewed.
4. Send the entire `impl` directory (even if compilation stops), including
   the synthesis netlist/resource report, P&R timing paths and log. In
   particular check DSP mapping, BSRAM, actual CLS and timing for audio link.
   New narrow SDC objects may need adjustment to Gowin post-synthesis names;
   do not remove CDC constraints or blanket-cut clock domains to force a pass.

## Implemented

- Guest APU at exact frozen MMIO base F200, offset 00 control, 01 master,
  02 voice select, 03 active mask, 10..22 voice registers, 30..37 noise.
  All register addresses remain unchanged including stored ADSR settings.
- Eight 2-operator FM/additive voice slots, 24-bit phases, exact 1024-entry
  signed sine LUT, 4.4 modulator ratio, FM depth, pitch staging/commit +
  clamp, note-on phase reset, note-off and kill, operator levels, volume,
  8-bit sustain, pan, master gain, mixer and signed 16-bit clipping.
- Noise 15-bit LFSR, rate divider, volume, pan, sustain and gate.
- Shared datapath and three synchronous block memories (parameters,
  phase/pitch state, sine). Pipelined shared multiplier. No new PLL.
- 16-bit stereo Philips I2S, nominal 48 kHz, nominal BCK 1.536 MHz,
  LRCLK one-bit lead. Existing 126 MHz HDMI serial clock generates 63
  half-intervals of 41 clocks and one of 42 clocks per stereo frame.
  This is fractional division with approximately 7.94 ns period-step
  granularity, exact average frequency for a nominal 27 MHz oscillator.
  It is not a low-jitter dedicated audio oscillator; DAC lock and audible
  quality still require a physical test.
- Frame-start request, synchronized across domains; stable bundled
  stereo payload plus response tag and toggle. Next frame consumes the
  previous result. No torn sample capture in the tested bounded protocol.
  Missing response emits silence; rate does not depend on CPU wait states.
  Normal max engine latency 233/562 clocks plus CDC. Only one outstanding
  bounded request is intended. PLL loss resets the link; after warm reset,
  at most a previously prepared frame may play before new silence.
- A25 carrier pin assignment P63 BCK, P76 LRCK, P77 DATA, 3.3V; DAC is
  PCM5102A with I2S selection. No motherboard alteration.

## Deliberately deferred to F05.1

The frozen Studio APU has nonzero attack/decay/release ramps. F05.0 stores
the full ADSR register interface but models note-on as immediate sustain,
note-off as immediate off. This is bit exact only when attack/decay/release
are all zero; songs/programs using other envelopes sound different.
No claim of complete APU compatibility. No Studio/SDK/BIOS changes.
CPU APU accesses may wait for the renderer to finish; other CPU and
memory traffic continues. Writes occurring while a sample render is
active commit afterward. Pitch is snapshotted by serialized command
processing; the active mask updates at sample start. Exact simultaneous
bus/audio tick tie ordering and full ordered shadow/live envelope-command
semantics remain to be verified with the completed ramp implementation.

The target has serious headroom constraints: F04.3 actual CLS 3716/4320
and BSRAM 23/26. The independently mapped APU adds three BSRAM, so expect
26/26 plus tight logic slice packing; actual Gowin fit is not known.
No silent removal of sprites, memory capacity, voices or SDK functions.
If fit fails, compact/shared arithmetic and existing memory utilization
must be optimized before adding features. Future ADSR should reuse unused
addresses in the phase state RAM, not assume a fourth new BRAM.

## Demo

Default still uses full F04.3 sprite demo and memory/VDP diagnostics.
After all tests pass, guest assembly programs a quiet 220/330 Hz two-voice
FM chord with different stereo pan positions and polls the APU active
mask. Success LED 2A; fail 15. Audio is continuous while the graphics
demo runs. Do not expect HDMI audio: physical stereo audio uses the
carrier's line-output PCM5102A. No bare Tang board audio jack is assumed.
Warm reset reinitializes the guest demo and audio state.

## Tests

See validation/RESULTS.txt for the exact results, plus logs and independent
mapping output. Run `tools/run_audio_tests.sh` (Verilator 5.x and C++20),
which exercises frozen-emulator sample vectors, fractional I2S, and the
guest/MMU/tile/sprite/PSRAM integration at nominal and stressed latency.
Golden audio regeneration:
```
dotnet run --project sim/audio_golden_generator/Golden.csproj \
 -p:Ahn8Core=/absolute/path/Ahn8.Core.dll -- sim/audio_golden.txt
```
Pre-generated audio vectors and demo ROM included; no .NET or Verilator
required on the user's PC for Gowin normal synthesis. Reference DLL is
the frozen v2.3.1 release; see SHA256 in validation/RESULTS.txt.

## Timing status

F04.3 ordinary setup +2.292 ns, one ordinary hold -0.156 ns into the
first stage of the existing PSRAM initialization synchronizer.
A narrowly scoped max-delay and hold-only exception is added for that
crossing; second-stage timing remains intact. Do not treat this as timing
closure. Vendor PSRAM recovery -2.759 ns (43 endpoints) is still open.
New audio constraints explicitly cover the request and response first-stage
synchronizers, video-reset transfer and bundled PCM capture. These object
names and timing budgets must be checked in the actual Gowin reports.
