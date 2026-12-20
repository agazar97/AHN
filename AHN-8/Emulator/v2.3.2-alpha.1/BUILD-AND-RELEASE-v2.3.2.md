# Studio v2.3.2 IRQ candidate — build and acceptance

Based on the full v2.3.1 source release. All original projects, props/targets, runtime headers/sources, firmware generators, example binaries, disk images and installer packaging code are present. Version 2.3.2 is a candidate until native testing passes. No overlay work has started.

## On Windows

Unzip, open AHN-8/Ahn8.sln (keep Directory.Build.props and Directory.Build.targets at solution root). .NET 10 SDK and Python 3 required. Run in PowerShell from the solution root:

    dotnet build Ahn8.sln -c Release
    dotnet run --project tests/Ahn8.Tests -c Release --no-build -- --irq-only
    dotnet run --project tests/Ahn8.Compiler.Tests -c Release --no-build -- --bios-only

Then run the full release pipeline:

    powershell -ExecutionPolicy Bypass -File .\Build-v2.3.2.ps1

It verifies the official assembler reproduces the checked-in ROM, runs the new and previous test suites, publishes Windows x64 Desktop/CLI and generates the offline installer. Use a new output directory. No installer is included in this source candidate because the .NET SDK was unavailable in the authoring environment. After successful native build verify startup in actual Studio and only then deploy.

## Firmware and diagnostic test

The candidate ROM is in examples/boot-rom.bin. The existing Studio can test this ROM without SDK changes, but only the new build provides C SDK imports. Keep a backup of the deployed ROM and disk. Test with the official emulator before any FPGA flash.

The archive contains examples/irq-dispatch-diagnostic.asm, .bin and .img. Mount irq-dispatch-diagnostic.img in Storage while using the updated boot ROM; boot in Computer/Boot mode (not bare metal). Run until address 8030 is A5; bitmap at 8031 should include 5F (video, four timers, storage). Press a keyboard key with Video input capture and set external GPIO pin 0 from low to high in the GPIO panel; 8031 becomes FF and 8030 becomes 5A at HALT. CPU IRQ off, mask zero, callback pointer zero; SP E000. The diagnostic uses an invalid SD command, not a write. EE means BIOS minor guard failed. Soft reboot and cold reset should clear callbacks. Do not mount the diagnostic image in place of a disk you want to keep.

Test irq-timer-sdk.a8proj from the new Studio using Boot/O3, then run machine until halt; expect RP0=A5, timer1 stopped, PIC mask zero. Finally run existing Solitaire 0.5.6 (timer0 legacy), Tracker, Commander, shell and editor. Confirm F10 returns to shell, launching different A8X applications clears stale IRQ registrations, and no new ROM/RAM limits changed.

The included independent Python assembler and instruction-level model are supplementary validation only. Native official assembler, .NET tests, Windows installer and actual FPGA tests remain pending.
