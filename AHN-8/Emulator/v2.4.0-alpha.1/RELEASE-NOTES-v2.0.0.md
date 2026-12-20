# AHN-8 Studio 2.0.0 — stable computer emulation release

AHN-8 ISA v1.0, C ABI, projects, objects, linker, device register maps and the 320×240 logical VDP are unchanged from beta.1. All M8B computer subsystems are included: banked RAM, VDP, FM APU, timers/PIC, keyboard and two gamepad ports, virtual SD controller and synchronized GPIO. Optional 512 KiB / 1 MiB expansion profiles and the consolidated system monitor are retained.

## New
- **Aster Trail:** original C side-scrolling platform game with three stages, animated explorer, crystals, gravity and jumping, patrolling hazards, lives, respawn, hardware scrolling, original FM theme and sound effects. Select C · Aster Trail, Run, focus Video, Enter. Arrows move; Z, Space, X or Up jumps. Gamepad Start and A/B also work. Collect three crystals and reach the beacon on each stage. The game runs exclusively as guest code on the AHN-8 CPU; no host gameplay engine.
- Full source, original asset generator, binary, screenshots and game-level integration tests. Ion Sentinel and all other previous examples remain included.
- New offline Windows x64 per-user setup with native staged percentage/file/byte progress. It preserves previous owned-file upgrade/removal semantics, supports v1.0.0 installation receipts, installs Start menu entries and optional desktop shortcut, and registers the uninstall entry. Uninstaller is included in setup.
- Current v2.0.0 user guide, architecture manual, legacy detailed v1 toolchain guide, technical references and regression results.

## Install / upgrade
Close Studio and CLI first. Start AHN-8_Studio_v2.0.0_Setup_x64.exe and confirm the install location. Setup is unsigned; verify the distributed SHA-256 checksums. No administrator rights or separate .NET runtime needed. Existing projects outside the install root are untouched. Modified/extra installation files are preserved in a sibling backup on upgrade and left in place during removal. Use Windows Settings > Apps to uninstall. A portable ZIP is also provided.

The progress bar reserves 0–10% for package verification/preflight, 10–85% for actual extracted bytes, 86–90% for writing receipt and activating files, 92% for shortcuts/registration, 96% for safe cleanup, 100% only after successful completion. It does not estimate remaining time; cancellation is disabled during installation to avoid interruption. If the Windows shell progress window cannot be created, setup falls back to the confirmation/completion dialogs. --quiet suppresses dialogs, including progress; --desktop creates optional shortcut.

## Verification scope
Managed regression suites and exact setup package extraction/removal are verified on Linux. Native Windows setup window, registration/shortcuts, real audio and physical controllers require user-side Windows acceptance. FPGA/electrical timing, native 640×480 logical graphics, boot firmware, filesystem and complete SDK remain separate future work.
