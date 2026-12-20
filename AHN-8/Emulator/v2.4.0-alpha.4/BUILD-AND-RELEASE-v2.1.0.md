# Build and release AHN-8 Studio 2.1.0

Prerequisites: .NET 10 SDK, Python 3 and NuGet access. The binary distribution is self-contained win-x64; native development and managed/headless tests also work on Linux. Restore and build from the source root:

    dotnet restore Ahn8.sln
    dotnet build Ahn8.sln -c Release -m:1 --no-restore

Run the four executable test projects Ahn8.Tests, Ahn8.Compiler.Tests, Ahn8.Desktop.Tests and Ahn8.Setup.Tests with dotnet run --project tests/PROJECT -c Release --no-build. The compiler tests offer focused filters, e.g. --system-only, --shell-only, --wide-only and other entry points in tests/Ahn8.Compiler.Tests/Program.cs. The desktop tests optionally accept a capture directory.

On Windows using PowerShell, run Build-v2.1.ps1 with a new output directory to publish the portable Windows x64 build and offline installer. The script runs the full solution build and all tests and exercises the exact setup payload. It refuses to overwrite an existing output directory. The installer is unsigned. Native COM/registry/shortcut behavior and actual Windows runtime acceptance must be validated on Windows independently of the portable .NET tests. Physical FPGA implementation remains outside this milestone.

Documentation: docs/generate_stable_manuals.py creates the four stable PDFs with Python ReportLab, Pillow and DejaVu Sans/Bold/Oblique/Mono fonts. Set AHN8_FONT_DIR to a directory containing these fonts if the default Linux path is unavailable. The Markdown manuals and captured screenshots under docs/figures are included. Historical PDFs need not be regenerated. See docs/RELEASE-DOCUMENTATION.md.

Guest artifact reconstruction: use the commands in BOOT-SYSTEM-v2.1.0.md and BIOS-SDK-v2.1.0.md. The stable release reproduces the supplied firmware and disk bytes at O1; do not overwrite existing disk images. Source ZIP excludes bin/obj, local caches and PDBs, but intentionally includes generated guest binaries and disk image templates.
