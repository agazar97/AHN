# Compatibility entry point; the final release uses the unified build script.
[CmdletBinding()]
param([string]$Output = (Join-Path $PSScriptRoot '..\v2.3.2-release'))
$ErrorActionPreference = 'Stop'
& (Join-Path $PSScriptRoot 'Build-Release-v2.3.2.ps1') -Output $Output
