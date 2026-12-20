$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
& dotnet build Ahn8.sln -c Release
if ($LASTEXITCODE -ne 0) { throw 'Build failed' }
& dotnet run --project tests/Ahn8.Compiler.Tests -c Release --no-build -- --alpha2-only
if ($LASTEXITCODE -ne 0) { throw 'Overlay tests failed' }

& dotnet run --project tests/Ahn8.Desktop.Tests -c Release --no-build
if ($LASTEXITCODE -ne 0) { throw 'Studio tests failed' }
