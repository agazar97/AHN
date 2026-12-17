# AHN-8 Studio 2.1.0-alpha.3 / M8C.3
**Native FAT32 application launcher, A8X executable format, BIOS ABI 1.1.**

1. Launch AHN-8 Studio; select **System · App launcher** from Examples.
2. Click Run, focus the Video window, and use Up/Down and Z/Enter to open an application. X goes to root, Tab rescans the launcher.
3. Try ASTER (platform game), COLORS (palette/audio), SYSTEM (BIOS dashboard). Tab returns from Aster, Enter/Tab from Colors, Enter from SYSTEM.
4. If another SD image is mounted, eject it and mount examples/ahn8-apps-demo.img read-only, then Reset and Run. The launcher never overwrites the active media.

Build new applications with the Studio **A8X** button or CLI:
```
Ahn8.Cli.exe build --app examples/color-lab.c -o color.bin
Ahn8.Cli.exe pack-app color.bin -o COLOR.A8X
Ahn8.Cli.exe make-disk examples/application-menu.bin COLOR.A8X -o my-apps.img
```
Use new destination paths. The original boot disk, BIOS dashboard disk and standalone examples remain available.

See M8C3-FS-SPEC.md and docs/AHN-8_Filesystem_Executable_Reference_Manual_v1.0.pdf for the full ABI and disk protocol. The alpha is read-only FAT32, short filenames, first MBR partition, single foreground file/directory cursor, one running app and 12 menu entries per directory. No source-level boot/app handoff debugger yet. Portable Windows x64 cross-publish, no new installer, no native Windows/FPGA acceptance.
