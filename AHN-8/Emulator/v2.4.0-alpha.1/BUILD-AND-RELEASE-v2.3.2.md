# Studio 2.3.2 — Windows release build and acceptance

Extract the entire source ZIP and keep Directory.Build.props and Directory.Build.targets at the solution root. Prerequisites: Windows x64, .NET 10 SDK (or compatible SDK with net10.0 target packs), Python 3 available as python, NuGet access for restore and publish. The actual installer cannot be generated in the current authoring environment, which has no .NET SDK.

Double-click Build-Release-v2.3.2.cmd, or open PowerShell in the extracted solution root and run:

    powershell -NoProfile -ExecutionPolicy Bypass -File .\Build-Release-v2.3.2.ps1

The pipeline stops on a failed build or test. By default it creates a new sibling directory v2.3.2-release. If this exists, supply an unused output path:

    powershell -NoProfile -ExecutionPolicy Bypass -File .\Build-Release-v2.3.2.ps1 -Output C:\AHN\release-232

Outputs:
- AHN-8_Studio_v2.3.2_Setup_x64.exe (unsigned self-contained offline installer)
- AHN-8_Studio_v2.3.2_Windows_x64.zip (portable self-contained app)
- AHN-8-Studio/ (published app tree)

The script verifies the official assembler reproduces the boot ROM, regenerates guest images, builds all projects in Release, runs compiler/overlay, GUI/Play/Debug, IRQ, previous release and setup tests, publishes, packages, tests installer payload and prints SHA256 hashes. Do not deploy if any step fails.

## Native acceptance
1. Keep a backup of v2.3.1/alpha.2 and your disk images. Install on a test Windows system and check startup, version and maximized window; verify SDK Reference search.
2. Run examples/banked-overlay.a8proj and verify OVERLAY TEST OK. Run the full IRQ diagnostic from IRQ-SDK-v1.3.md.
3. Run Solitaire in Computer / Play / Full speed with audio real-time pacing enabled. Move cards quickly. Check audio underruns/drops, measured MHz and VDP fps, and Studio responsiveness. Compare to the same build in Debug with the same project, same audio settings and same disk. Target is approximately 4 MHz and 60 VDP fps on a host able to sustain real-time emulation.
4. In Play set a breakpoint, confirm it stops, view current registers and banked memory, and step. Resume, pause, switch to Debug and confirm live traces and source following.
5. Check native shell, Tracker, Commander, disk image operations, sound playback, installation and uninstall. Verify Solitaire 0.5.7 separately if using the louder music variant.
6. Record results before distributing this build as a verified release; the source carries the final 2.3.2 version number.

Existing guest binaries in the source are retained from alpha.2; the pipeline regenerates examples and verifies their ROM. Previous alpha documents are retained for feature/validation history.
