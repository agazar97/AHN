# Build and release — AHN-8 Studio 1.0.0

## Source prerequisites

- .NET 10 SDK (Windows, Linux or macOS supported for managed builds).
- Python 3 for the installer envelope and optional guide regeneration
  (ReportLab, Pillow, a DejaVu Sans font family for the guide).
- Initial package restore requires NuGet access. The portable Windows
  application and setup need neither the SDK nor a separate .NET runtime.
- Source is C# and target C; Ahn8.sln is the solution entry point.

In PowerShell from the extracted source root:

```powershell
$env:DOTNET_CLI_TELEMETRY_OPTOUT = '1'
$env:AVALONIA_TELEMETRY_OPTOUT = '1'
dotnet restore Ahn8.sln
dotnet build Ahn8.sln -c Release -m:1 --no-restore
dotnet run --project src/Ahn8.Desktop -c Release --no-build
dotnet run --project tests/Ahn8.Tests -c Release --no-build
dotnet run --project tests/Ahn8.Compiler.Tests -c Release --no-build
dotnet run --project tests/Ahn8.Desktop.Tests -c Release --no-build
dotnet run --project tests/Ahn8.Setup.Tests -c Release --no-build
```

All test projects return nonzero on failure. Headless UI tests exercise
editor, debugger, controls and rendering, not real native Windows dialogs.

## Publish the Windows build

Use clean output directories outside the source tree. On Windows PowerShell:

```powershell
dotnet publish src/Ahn8.Desktop -c Release -r win-x64 --self-contained true -o ../release/AHN-8-Studio
dotnet publish src/Ahn8.Cli -c Release -r win-x64 --self-contained true -o ../release/cli
dotnet publish src/Ahn8.Setup -c Release -r win-x64 --self-contained true -p:PublishSingleFile=true -p:EnableCompressionInSingleFile=true -p:IncludeNativeLibrariesForSelfExtract=true -p:DebugType=None -p:DebugSymbols=false -o ../release/bootstrap
$dest = '../release/AHN-8-Studio'
Copy-Item ../release/cli/Ahn8.Cli.exe,../release/cli/Ahn8.Cli.dll,../release/cli/Ahn8.Cli.deps.json,../release/cli/Ahn8.Cli.runtimeconfig.json $dest
Copy-Item README.md,*REFERENCE.md,RELEASE-NOTES.md,BUILD-AND-RELEASE.md,TEST-RESULTS.txt,Studio*.png $dest
Copy-Item docs,notices,examples,runtime $dest -Recurse
Get-ChildItem $dest -Recurse -Filter *.pdb | Remove-Item
python installer/package_setup.py ../release/bootstrap/Ahn8.Setup.exe $dest ../release/AHN-8_Studio_v1.0.0_Setup_x64.exe
dotnet run --project tests/Ahn8.Setup.Tests -c Release -- ../release/AHN-8_Studio_v1.0.0_Setup_x64.exe
```

The desktop and CLI publish share identical managed core, assembler and
compiler binaries; compare them before merging. The entire output folder
is the portable distribution, not just Ahn8.Studio.exe. Keep notices.
The setup generator appends a ZIP and an 80-byte integrity trailer to the
single-file bootstrap. The public checksum establishes download integrity
only when obtained from a trusted source; the internal hashes detect
corruption, not an authenticated publisher. Authenticode signing would
require a separately obtained code-signing certificate and an envelope
format compatible with signing; this release is unsigned.

The setup executable packages the same portable directory as the ZIP. It
runs as the current user, using Windows native MessageBox, Shell Link COM
and HKCU uninstall registry entries. It supports `--quiet` and optional
`--desktop`. The installed Ahn8.Uninstall.exe handles normal removal; its
`--uninstall --quiet` invocation is noninteractive. Removal starts a
temporary worker and returns before that worker finishes. Receipt-defined
relative paths and SHA-256 identify unchanged owned files. Package extraction
rejects invalid paths, symlinks, duplicate names and excessive expansion.

## Windows acceptance checklist (manual)

1. Verify the setup hash; inspect the expected x64 filename and version.
   On an ordinary Windows x64 account, run setup without elevation.
2. Choose the optional desktop shortcut. Confirm Start menu entry and
   Settings > Apps > Installed apps list AHN-8 Studio 1.0.0.
3. Launch Studio from Start. Run Fibonacci to RP0=0059, then Runtime demo
   to RP0=002A. Set a C breakpoint, inspect a struct/watch and use F10/F11/F12.
4. Save a project outside the install directory and confirm its .build
   output appears. Run Ahn8.Cli.exe in PowerShell against a copied example.
5. Exit Studio/CLI. Reinstall and check that registration remains singular
   and the project is unchanged. For a preservation test, add an extra
   harmless text file inside the installation root; inspect the backup
   noted by setup after the upgrade.
6. Uninstall using Windows Settings; close any running Studio/CLI first.
   Check the installed app and its own shortcuts disappear while your
   project remains. If testing extra/modified files, check they remain.
7. Extract the portable archive separately and repeat the launch and
   Fibonacci checks. No system registration should appear for this copy.

Native setup and removal should be verified before broadly distributing
the unsigned installer. If a security policy blocks an executable, use
the portable or source distribution as permitted by the policy; do not
disable protections.
