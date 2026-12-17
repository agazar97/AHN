# AHN-8 Studio 2.0.0-alpha.4 — Timers/PIC and real-time execution

This development release combines M8B.4 with a redesigned real-time host execution path.
The CPU ISA v1.0, computer architecture reference manual v1.0, compiler ABI and existing project format are unchanged.
This is a portable Windows x64 alpha, not a replacement for the stable v1.0.0 installation.

## What's new

- Four independent programmable 16-bit timers, a 1 MHz timer reference, 32-bit uptime,
  one-shot or periodic operation, staged reload, prescaling and read snapshots.
- The programmable interrupt controller combines VDP and four timer requests: raw,
  mask, active and deterministic least-significant-source priority. Interrupts are
  acknowledged at the originating peripheral, not by reading the PIC.
- Actual CPU interrupt delivery at accepted boundaries, including waking HALT when
  CPU interrupt enable and PIC mask allow it. Explicit debugger Pause freezes all
  guest clocks. The Continue devices during HALT override remains available.
- **Timers / PIC** inspector provides live timer, uptime, interrupt and performance state.
- Computer-profile emulation runs on a dedicated worker with short execution bursts.
  Video is presented independently of debugger refreshes; coherent debugger views
  update approximately 10 times per second while running. Pause/Step/Reset and
  source/address breakpoints still operate at machine boundaries.
- Dedicated WinMM playback worker, bounded PCM monitor queue, 10 ms chunks, initial
  buffering and recovery after starvation. Select 40, 80 (default), 120 or 200 ms
  buffer target; monitor buffer depth, underruns and discarded frames are visible.
  Recording is still the exact guest PCM, before monitor mute/solo; buffering never
  inserts, removes or changes guest samples or virtual cycles.
- **ASM · Neon Orbit** combines the original graphics and FM music demonstration;
  its Video and Audio inspectors both open automatically.
- **ASM · Timer IRQ** exercises VBlank and two periodic timers while the CPU sleeps
  between interrupts. It halts after about 1.2 virtual seconds.

## Quick start

Extract the entire Windows ZIP and run Ahn8.Studio.exe inside AHN-8-Studio.
The .NET runtime is included. Select **ASM · Neon Orbit** in Examples, set the
speed selector to its final (Full speed) position, select Enable audio in the
Audio window, leave 4 MHz pacing checked and choose Run. The performance meter
shows achieved MHz and VDP frames per second. Increase the buffer to 120 or
200 ms if playback has gaps; it adds latency, not guest time. 40 ms is for systems
that sustain low-jitter playback. If the host cannot sustain 4 MHz, try closing
inspectors or recording WAV instead. Uncheck 4 MHz pacing for unthrottled
Computer execution at Full speed; monitor audio may drop frames in turbo.
Intermediate speed selections remain boundary events per second and are not
intended for normal-speed audio.

Select **ASM · Timer IRQ**, Run, and watch the Timers/PIC inspector. RAM 8000,
8001 and 8002 count Timer 0, Timer 1 and VBlank events respectively. RP0 holds
zero on final HALT. Software may enable or acknowledge these sources using the
register map in chapter 5 of the architecture reference manual. The CPU-only
profile retains its legacy flat memory and debugger pacing behavior.

## Programmatic interface

Timer blocks F300, F310, F320, F330 contain CTRL (+0), PRESCALE (+1),
RELOAD L/H (+2/+3), COUNT L/H (+4/+5), STATUS (+6), CMD (+7).
Uptime is F340–F343. The PIC at F380–F387 exposes RAW L/H, MASK L/H,
ACTIVE L/H, PRIORITY, reserved. Bit 0 is VDP, bits 1–4 are timers 0–3.
Sources 5–7 are reserved for later peripherals. See the architecture manual
for precise semantics, reset behavior and priorities.

The CLI supports the same peripherals and event-driven HALT behavior:
```powershell
.\Ahn8.Cli.exe run examples\timer-irq.asm --system --max 7000000
.\Ahn8.Cli.exe run examples\neon-orbit.asm --system --max 40000000
```

## Verification and limitations

See M8B4-VALIDATION.txt for actual build and regression results. Managed
verification was run using Linux and Avalonia headless. Native Windows
playback and its end-to-end glitch rate must still be checked on the actual
Windows machine. No change was made to the provisional CPU cycle model;
this is not yet a cycle-verified FPGA implementation. 4 MHz is a pacing
target, not a guarantee of real-time performance on every host. The audio
monitor queue's selected target is a buffering policy, not a measured
end-to-end hardware output latency. The guest WAV is independent of it.

To rebuild, install .NET 10 SDK, open PowerShell in the AHN-8 source
directory and run:
```powershell
powershell -NoProfile -File .\Build-Alpha4.ps1
```
The wrapper builds and runs the four managed test suites before publishing
self-contained Windows x64 Studio and CLI. The stable installer source remains
v1.0.0; this release has no new installer.
