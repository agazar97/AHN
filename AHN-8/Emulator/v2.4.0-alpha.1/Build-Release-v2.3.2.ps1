# Reproduce the portable Windows release and offline installer.
# Requires .NET 10 SDK, Python 3 and NuGet access. Run from source root.
[CmdletBinding()]
param([string]$Output = (Join-Path $PSScriptRoot '..\v2.3.2-release'))
$ErrorActionPreference = 'Stop'
$env:DOTNET_CLI_TELEMETRY_OPTOUT = '1'
$env:AVALONIA_TELEMETRY_OPTOUT = '1'
$Output = [IO.Path]::GetFullPath($Output)
function Invoke-Dotnet {
    & dotnet @args
    if ($LASTEXITCODE -ne 0) { throw "dotnet failed ($LASTEXITCODE): $args" }
}
if (Test-Path $Output) { throw "Choose a new output directory; refusing to overwrite $Output" }
Push-Location $PSScriptRoot
try {
    Invoke-Dotnet restore Ahn8.sln
    Invoke-Dotnet build Ahn8.sln -c Release -m:1 --no-restore
    # Official assembler must reproduce the checked-in candidate ROM.
    & python tools/make_boot_rom.py
    if ($LASTEXITCODE -ne 0) { throw 'Boot ROM generation failed' }
    $candidate = Join-Path $PSScriptRoot 'examples/boot-rom.bin'
    $verification = Join-Path ([IO.Path]::GetTempPath()) ([Guid]::NewGuid().ToString() + '.bin')
    try {
        Invoke-Dotnet run --project src/Ahn8.Cli -c Release --no-build -- assemble examples/boot-rom.asm -o $verification
        if ((Get-FileHash $candidate).Hash -ne (Get-FileHash $verification).Hash) { throw 'Official assembler does not reproduce the candidate ROM' }
    } finally { Remove-Item $verification -ErrorAction SilentlyContinue }
    # Rebuild guest binaries using this exact compiler/SDK before running
    # binary reproducibility tests. Generate a complete set in a temporary
    # directory; replace source-tree examples only after all commands pass.
    $guest = Join-Path ([IO.Path]::GetTempPath()) ('ahn8-release-232-' + [Guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $guest,(Join-Path $guest 'apps') | Out-Null
    $tool = Join-Path $PSScriptRoot 'src/Ahn8.Cli/bin/Release/net10.0/Ahn8.Cli.dll'
    try {
        Invoke-Dotnet $tool build --boot examples/bios-dashboard.c -o "$guest/bios-dashboard.bin"
        Invoke-Dotnet $tool pack-boot "$guest/bios-dashboard.bin" -o "$guest/ahn8-bios-demo.img"
        Invoke-Dotnet $tool build --boot examples/application-menu.c -o "$guest/application-menu.bin"
        Invoke-Dotnet $tool build --boot -Os examples/system-shell.c examples/system-fs.c -o "$guest/system-shell.bin"
        Invoke-Dotnet $tool build --app -Os examples/text-editor.c examples/system-fs.c -o "$guest/text-editor.bin"
        Invoke-Dotnet $tool pack-app "$guest/text-editor.bin" -o "$guest/apps/EDITOR.A8X"
        Invoke-Dotnet $tool build --app examples/aster-trail-app.c -o "$guest/apps/ASTER.A8X"
        Invoke-Dotnet $tool build --app examples/color-lab.c -o "$guest/apps/COLORS.A8X"
        Invoke-Dotnet $tool build --app examples/bios-dashboard.c -o "$guest/apps/SYSTEM.A8X"
        Invoke-Dotnet $tool make-disk "$guest/application-menu.bin" "$guest/apps/ASTER.A8X" "$guest/apps/COLORS.A8X" "$guest/apps/SYSTEM.A8X" -o "$guest/ahn8-apps-demo.img"
        Invoke-Dotnet $tool make-disk "$guest/system-shell.bin" "$guest/apps/ASTER.A8X" "$guest/apps/COLORS.A8X" "$guest/apps/SYSTEM.A8X" "$guest/apps/EDITOR.A8X" -o "$guest/ahn8-shell-demo.img"
        Invoke-Dotnet $tool build --app -O3 examples/banked-overlay.a8proj -o "$guest/apps/OVLTEST.A8X"
        Copy-Item "$guest/*" (Join-Path $PSScriptRoot 'examples') -Recurse -Force
    } finally { Remove-Item $guest -Recurse -Force }
    # Refresh the copies of regenerated examples used by test executables.
    Invoke-Dotnet build Ahn8.sln -c Release -m:1 --no-restore
    Invoke-Dotnet run --project tests/Ahn8.Compiler.Tests -c Release --no-build -- --alpha2-only
    Invoke-Dotnet run --project tests/Ahn8.Desktop.Tests -c Release --no-build -- --alpha2-only
    Invoke-Dotnet run --project tests/Ahn8.Desktop.Tests -c Release --no-build -- --performance-only
    Invoke-Dotnet run --project tests/Ahn8.Tests -c Release --no-build -- --irq-only
    foreach ($project in @('Ahn8.Tests','Ahn8.Compiler.Tests','Ahn8.Desktop.Tests','Ahn8.Setup.Tests')) {
        Invoke-Dotnet run --project "tests/$project" -c Release --no-build
    }
    Invoke-Dotnet run --project tests/Ahn8.Desktop.Tests -c Release --no-build -- --v22-only
    Invoke-Dotnet run --project tests/Ahn8.Desktop.Tests -c Release --no-build -- --v23-only
    Invoke-Dotnet run --project tests/Ahn8.Compiler.Tests -c Release --no-build -- --v231-only
    Invoke-Dotnet run --project tests/Ahn8.Desktop.Tests -c Release --no-build -- --v231-only
    New-Item -ItemType Directory -Path $Output | Out-Null
    $desktop = Join-Path $Output 'AHN-8-Studio'
    $cli = Join-Path $Output 'cli-temp'
    $bootstrap = Join-Path $Output 'bootstrap'
    Invoke-Dotnet publish src/Ahn8.Desktop -c Release -r win-x64 --self-contained true -m:1 -o $desktop
    Invoke-Dotnet publish src/Ahn8.Cli -c Release -r win-x64 --self-contained true -m:1 -o $cli
    Invoke-Dotnet publish src/Ahn8.Setup -c Release -r win-x64 --self-contained true -p:PublishSingleFile=true -p:EnableCompressionInSingleFile=true -p:IncludeNativeLibrariesForSelfExtract=true -p:DebugType=None -p:DebugSymbols=false -o $bootstrap
    foreach ($file in Get-ChildItem $cli -File) {
        $target = Join-Path $desktop $file.Name
        if (Test-Path $target) {
            if ($file.Name -in @('Ahn8.Core.dll','Ahn8.Assembler.dll','Ahn8.Compiler.dll') -and (Get-FileHash $target).Hash -ne (Get-FileHash $file.FullName).Hash) { throw "Inconsistent shared assembly: $($file.Name)" }
        } else { Copy-Item $file.FullName $target }
    }
    Copy-Item README.md,*-REFERENCE.md,M8B*.md,M8B*.txt,M8C*.md,M8C*.txt,M8C*.csv,*-v2.1.0.md,*-v2.2.0.md,*-v2.3.1.md,*-v2.3.2.md,IRQ-SDK-v1.3.md,ALPHA2-OVERLAYS.md,VALIDATION-v2.3.2-release.txt,VALIDATION-v2.3.2-alpha.2.txt,VALIDATION-v2.3.2.txt,VALIDATION-v2.1.0.txt,VALIDATION-v2.2.0.txt,VALIDATION-v2.3.1.txt,Studio*.png $desktop
    foreach ($folder in @('docs','notices','examples','runtime','firmware','tools')) { Copy-Item $folder $desktop -Recurse -Force }
    Get-ChildItem $desktop -Recurse -Filter *.pdb | Remove-Item
    $setup = Join-Path $Output 'AHN-8_Studio_v2.3.2_Setup_x64.exe'
    & python installer/package_setup.py (Join-Path $bootstrap 'Ahn8.Setup.exe') $desktop $setup
    if ($LASTEXITCODE -ne 0) { throw 'Setup packaging failed' }
    Invoke-Dotnet "tests/Ahn8.Setup.Tests/bin/Release/net10.0/Ahn8.Setup.Tests.dll" $setup
    $zip = Join-Path $Output 'AHN-8_Studio_v2.3.2_Windows_x64.zip'
    Compress-Archive -Path $desktop -DestinationPath $zip
    Get-FileHash $setup,$zip -Algorithm SHA256
    Write-Host 'Native Windows acceptance is still required. Installer is unsigned.'
} finally { Pop-Location }
