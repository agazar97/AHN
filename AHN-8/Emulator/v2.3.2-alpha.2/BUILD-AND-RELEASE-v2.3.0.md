# Rebuilding Studio v2.3.0

.NET 10 SDK, NuGet access. Run from source root:
`dotnet restore Ahn8.sln`, `dotnet build Ahn8.sln -c Release -m:1 --no-restore`.
Use `dotnet run --project tests/Ahn8.Compiler.Tests -c Release --no-build -- --v23-only` for native SDK validation, and `dotnet run --project tests/Ahn8.Desktop.Tests -c Release --no-build -- --v23-only` for the targeted Studio workflow. The full four executable test suites and v2.2 GUI compatibility tests are retained. Windows users can run Build-v2.3.ps1 for the unsigned offline installer and portable distribution.
