# Build beta.1 and only publish if managed regression checks pass.
# Run with .NET 10 SDK and NuGet access. No installer is created.
[CmdletBinding()]
param([string]$Output = (Join-Path $PSScriptRoot '..\beta1-release'))
$ErrorActionPreference = 'Stop'
$env:DOTNET_CLI_TELEMETRY_OPTOUT = '1'
$env:AVALONIA_TELEMETRY_OPTOUT = '1'
$Output = [IO.Path]::GetFullPath($Output)
function Invoke-Dotnet {
    & dotnet @args
    if ($LASTEXITCODE -ne 0) { throw "dotnet failed ($LASTEXITCODE): $args" }
}
if (-not (Get-Command dotnet -ErrorAction SilentlyContinue)) { throw 'Install the .NET 10 SDK first.' }
if (Test-Path $Output) { throw "Choose a new output directory; refusing to overwrite $Output" }
Push-Location $PSScriptRoot
try {
    Invoke-Dotnet --list-sdks
    Invoke-Dotnet restore Ahn8.sln
    Invoke-Dotnet build Ahn8.sln -c Release -m:1 --no-restore
    foreach ($project in @('Ahn8.Tests','Ahn8.Compiler.Tests','Ahn8.Desktop.Tests','Ahn8.Setup.Tests')) {
        Invoke-Dotnet run --project "tests/$project" -c Release --no-build
    }
    New-Item -ItemType Directory -Path $Output | Out-Null
    $desktop = Join-Path $Output 'AHN-8-Studio'
    $cli = Join-Path $Output 'cli-temp'
    Invoke-Dotnet publish src/Ahn8.Desktop -c Release -r win-x64 --self-contained true -m:1 -o $desktop
    Invoke-Dotnet publish src/Ahn8.Cli -c Release -r win-x64 --self-contained true -m:1 -o $cli
    foreach ($file in Get-ChildItem $cli -File) {
        $target = Join-Path $desktop $file.Name
        if (Test-Path $target) {
            if ($file.Name -in @('Ahn8.Core.dll','Ahn8.Assembler.dll','Ahn8.Compiler.dll') -and (Get-FileHash $target).Hash -ne (Get-FileHash $file.FullName).Hash) { throw "Inconsistent shared assembly: $($file.Name)" }
        } else { Copy-Item $file.FullName $target }
    }
    foreach ($file in @('README.md','M8B1-README.md','M8B2-README.md','M8B3-README.md','M8B3-VALIDATION.txt','M8B4-README.md','M8B4-VALIDATION.txt','M8B4-CHANGES.txt','M8B5-README.md','M8B5-VALIDATION.txt','M8B5-CHANGES.txt','M8B6-README.md','M8B6-VALIDATION.txt','M8B6-CHANGES.txt','M8B7-README.md','M8B7-CHANGES.txt','M8B7-VALIDATION.txt','C-REFERENCE.md','DEBUGGER-REFERENCE.md','LINKER-REFERENCE.md','RUNTIME-REFERENCE.md','OPTIMIZATION-REFERENCE.md')) { Copy-Item $file $desktop }
    foreach ($folder in @('docs','notices','examples','runtime')) { Copy-Item $folder $desktop -Recurse -Force }
    Get-ChildItem $desktop -Recurse -Filter *.pdb | Remove-Item
    $zip = Join-Path $Output 'AHN-8_Studio_v2.0.0-beta.1_Windows_x64.zip'
    Compress-Archive -Path "$desktop\*" -DestinationPath $zip
    Get-FileHash $zip -Algorithm SHA256
    Write-Host 'Managed regression suites and publish completed. Native Windows playback and physical XInput acceptance is still required.'
} finally { Pop-Location }
