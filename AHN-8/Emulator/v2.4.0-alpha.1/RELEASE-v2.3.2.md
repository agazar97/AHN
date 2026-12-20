# AHN-8 Studio 2.3.2
Release source, 20 December 2026. Windows release build and native acceptance pending.

## Execution performance
- Computer mode has two execution modes, selected next to the speed control. Play is the default for new preferences. Debug retains live source-following, registers, disassembly, full mapped/banked RAM and instruction/bus trace refreshes.
- Play disables instruction history and unsubscribes the Studio memory-transfer trace callback during execution. Full debugger snapshots are taken at execution start and the debugger stays frozen during a run. Actual CPU cycle/retired/frame/bank counters and open peripheral inspectors refresh at approximately 4 Hz; video presentation and host input polling retain their prior cadence. Pause or breakpoint restores the current registers, stack, banked RAM, and manual stepping; both modes honor breakpoints. Play mode does not turn off IRQs or alter guest CPU timing, device clocking or audio synthesis. Use Debug if you need continuous instruction/bus inspection.
- The PCM monitor's FIFO advances indices by wraparound rather than runtime modulo; FIFO limits, overflow behavior, output sample rate and host output gain are unchanged. The audio control reflects the existing playback latency when the inspector is reopened. If underruns persist, try 120 ms instead of 80 ms, then compare again. This changes buffering latency, not virtual timing.
- The host improvements have not been benchmarked on Windows. Do not infer a particular MHz or frame rate from the source changes.

## Included from alpha.1 / alpha.2
- BIOS ABI 1.3, full eight-source PIC IRQ dispatch, IRQ registration and device acknowledgements. Existing timer-0 clients remain compatible. See IRQ-SDK-v1.3.md.
- Compiler, linker, SDK and boot-loader support for explicit banked data and A8X2 code overlays, with resident overlay trampoline, nested calls and IRQ bank restoration; see ALPHA2-OVERLAYS.md for syntax, limits and examples.
- FAT32/SD block handling optimizations and the banked-memory SDK helpers described in ALPHA2-OVERLAYS.md.
- Studio opens maximized, with built-in searchable SDK Reference.
- Existing bare-metal CPU-only debugging, Boot and A8X1 projects are retained. The final performance update does not modify the alpha.2 guest code, BIOS, assembler, compiler or machine hardware behavior.

## Build and verification
Use the supplied `Build-Release-v2.3.2.cmd` or PowerShell script on Windows with .NET 10 SDK (or a compatible SDK with the target packs), Python 3 and NuGet access. The script runs Release compilation and regression tests, regenerates guest images, publishes self-contained Windows x64 Desktop/CLI and packs/tests the unsigned offline installer. See BUILD-AND-RELEASE-v2.3.2.md.
