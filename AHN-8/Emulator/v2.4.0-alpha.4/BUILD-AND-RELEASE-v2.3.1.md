# Rebuilding v2.3.1
Requires .NET 10 SDK, Python 3 and NuGet access. Restore/build using the commands in Build-v2.3.1.ps1. The source ships with reproducible native binaries and boot images. To rebuild system software from source:
```
python tools/make_boot_rom.py
ahn8 assemble examples/boot-rom.asm -o examples/boot-rom.bin
ahn8 build --boot -Os examples/system-shell.c examples/system-fs.c -o examples/system-shell.bin
ahn8 build --app -Os examples/text-editor.c examples/system-fs.c -o examples/text-editor.bin
ahn8 pack-app examples/text-editor.bin -o examples/apps/EDITOR.A8X
ahn8 make-disk examples/system-shell.bin examples/apps/ASTER.A8X examples/apps/COLORS.A8X examples/apps/SYSTEM.A8X examples/apps/EDITOR.A8X -o examples/ahn8-shell-demo.img
```
The packers refuse to overwrite; use fresh output paths or first move old outputs to a backup. Run tests/Ahn8.Compiler.Tests --v231-only for new feature integration checks, and all four normal test executables for regression checks. Build-v2.3.1.ps1 then packages the unsigned Windows x64 self-contained installer and portable ZIP.
