# Rebuild AHN-8 Studio 2.1.0-beta.4, verify all managed suites and publish portable Windows x64.
# Prerequisites .NET 10 SDK, Python 3 for boot source/media generation and NuGet access.
[CmdletBinding()]
param([string]$Output = (Join-Path $PSScriptRoot '..\m8c6-4-release'))
$ErrorActionPreference = 'Stop'
$env:DOTNET_CLI_TELEMETRY_OPTOUT = '1'
$env:AVALONIA_TELEMETRY_OPTOUT = '1'
$Output = [IO.Path]::GetFullPath($Output)
function Invoke-Dotnet { & dotnet @args; if ($LASTEXITCODE -ne 0) { throw "dotnet failed: $args" } }
if (Test-Path $Output) { throw "Choose a new output directory; refusing to overwrite $Output" }
Push-Location $PSScriptRoot
try {
    Invoke-Dotnet restore Ahn8.sln
    Invoke-Dotnet build Ahn8.sln -c Release -m:1 --no-restore
    foreach ($project in @('Ahn8.Tests','Ahn8.Compiler.Tests','Ahn8.Setup.Tests','Ahn8.Desktop.Tests')) {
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
    Copy-Item README.md,*-REFERENCE.md,M8B*.md,M8B*.txt,M8C1*.md,M8C1*.txt,M8C2*.md,M8C2*.txt,M8C3*.md,M8C3*.txt,M8C4*.md,M8C4*.txt,M8C5*.md,M8C5*.txt,M8C6.1*.md,M8C6.1*.txt,M8C6.2*.md,M8C6.2*.txt,M8C6.3*.md,M8C6.3*.txt,M8C6.4*.md,M8C6.4*.txt,M8C6.4*.csv,Studio*.png,RELEASE-NOTES-v2.0.0.md,RELEASE-NOTES-v2.1.0.md,RELEASE-NOTES-v2.1.0-beta.4.md $desktop
    foreach ($folder in @('docs','notices','examples','runtime','firmware')) { Copy-Item $folder $desktop -Recurse -Force }
    New-Item -ItemType Directory -Path (Join-Path $desktop 'tools') | Out-Null
    Copy-Item tools/*.py (Join-Path $desktop 'tools')
    Get-ChildItem $desktop -Recurse -Filter *.pdb | Remove-Item
    $zip = Join-Path $Output 'AHN-8_Studio_v2.1.0-beta.4_Windows_x64.zip'
    Compress-Archive -Path $desktop -DestinationPath $zip
    Get-FileHash $zip -Algorithm SHA256
    Write-Host 'Native Windows acceptance is still required; no new installer is produced for this beta.'
} finally { Pop-Location }
