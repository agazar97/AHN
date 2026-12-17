# M8B.3 — AHN-8 Studio 2.0.0-alpha.3

## Status: compiled and managed verification passed
Both Desktop and CLI were published as self-contained Windows x64 applications
using .NET SDK 10.0.405. The Release solution build succeeded with zero
warnings and zero errors. All four managed test suites completed successfully,
including the new APU conformance and headless GUI checks. Both guest demos
were compiled/assembled and executed to normal HALT with return value zero.
See M8B3-VALIDATION.txt for the actual results. The native Windows audio path
and real-time GUI performance still need a Windows acceptance test.
Keep the stable v1.0.0/alpha.2 installation intact; this is a portable alpha.

## Implementation
- `AudioDevice` implements F200–F2FF according to the architecture reference
  chapter 4: eight two-operator voices, sample-boundary write queue, per-voice
  24-bit pitch staging and commit, 1024-entry fixed ROM sine LUT, Q4.4 ratio,
  phase-modulation and additive algorithms, 16 independent linear ADSRs,
  deterministic 15-bit LFSR noise with ADSR, linear pan and master gain.
- Guest output is 48,000 stereo PCM frames/virtual second, independent of host
  playback. Integer scheduler orders accepted CPU transfers before equal-time
  video and audio ticks. Adjacent VDP ticks may be batched without crossing
  an audio tick. Clock timing still uses provisional CPU bus-cycle estimates.
- Audio debugger: eight voice snapshots, noise state, register inspection,
  512-sample stereo waveform, 1024-point Hann-window FFT, monitor mute and
  solo, Windows WinMM playback, WAV recording and HALT continuation control.
  The monitor mask never alters the guest PCM/WAV recording. WAV is streamed
  to a seekable file, with RIFF sizes finalized on Stop, reset or window close.
- Live playback is best-effort Windows-only; audio chunks are 480 frames,
  with six native buffers. Overflow drops monitor frames and increments a
  counter; pause flushes queued sound. It does not delay or modify guest time.
  In the Audio window, "4 MHz pacing" is enabled by default and applies only
  when the main speed selector is Full speed. It attempts to match virtual
  time to wall time, capped to 100 ms credit and 30,000 events per UI tick.
  Real-time throughput, audio latency and uninterrupted output are unverified.
- Original Night Signal ASM demo and C tone demo use APU registers and VDP
  vertical-blank polling (timers are the next milestone). The Python preview
  directly writes the same musical register sequence at rational frame
  boundaries; it is not the PCM from compiled Studio or guest execution.

## Use the portable Windows release or build from source
For the prebuilt Windows ZIP, extract the complete archive and run
`Ahn8.Studio.exe` from its AHN-8-Studio folder. No SDK or separate runtime
is required. To rebuild from source, install .NET 10 SDK and allow the initial NuGet restore. Extract this archive
and open PowerShell in the AHN-8 directory. Run:

```powershell
powershell -NoProfile -File .\Build-Alpha3.ps1
```

The script builds the solution, runs all four existing managed test projects
(with the new APU and GUI tests), then publishes a self-contained portable
Windows x64 desktop/CLI package to the sibling `alpha3-release` folder. The
PowerShell wrapper itself was not executed in this Linux environment; its
equivalent .NET commands were run successfully. If any build or test fails,
it stops before packaging. Native audio and performance require manual tests.
The stable installer source remains v1.0.0 by design; do not package it as alpha.3.

## Try the demos after a successful build
1. Launch `Ahn8.Studio.exe` from the generated portable folder.
2. Select **ASM · FM music**. Computer mode and the Audio window should open.
3. Set Full speed. Enable audio. Optionally select Record WAV before Run.
4. Run the program. It plays an original ~8-second sequence and halts with
   all voices stopped. If the machine cannot sustain real-time playback,
   record guest WAV and listen afterwards (virtual timing remains exact).
5. Select **C · FM tone** for a 440 Hz tone with FM envelope, followed by
   key-off and a return value of zero. Disable 4 MHz pacing when stepping.
6. Check waveform/spectrum, individual voice envelope progression and pan.
   Verify monitor mute/solo does not alter recorded guest samples. Verify
   pause and reset, then switch to CPU-only mode and verify Audio closes.

## Conformance and next step
`tests/Ahn8.Tests/AudioTests.cs` includes APU-01/02/03, staging, command
precedence, ADSR, noise, FM/additive, RIFF header, monitor isolation, scheduler
ordering, reset and real CPU MMIO tests. Existing system memory test fixture
was moved from F200 to unused F400; all other existing tests are retained.
`tests/Ahn8.Desktop.Tests/Program.cs` adds headless audio window and demo build
checks (not native playback). Run `python tools/apu_reference.py` for an
independent reference and preview regeneration. No extra Python dependencies.

The managed build and regression gate has passed. Native playback acceptance
is still required before marking M8B.3 fully verified. In addition to the
independent reference WAV, the release includes `examples/night-signal-guest.wav`
and `examples/fm-tone-guest.wav`, captured from the compiled C# emulator
while executing the actual assembled and compiled guest programs. A reproducible
capture harness is included: from the source root, after a Release solution build,
run `dotnet run --project tools/Ahn8.AudioCapture -c Release -- capture-output`.
It verifies normal HALT, zero return, inactive voices and nonzero PCM. M8B.4 is timers/PIC;
no CPU interrupt routing or new ISA behavior has been introduced here.
