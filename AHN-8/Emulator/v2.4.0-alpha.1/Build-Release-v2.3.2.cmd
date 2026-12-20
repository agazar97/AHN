@echo off
setlocal
cd /d "%~dp0"
echo Building AHN-8 Studio 2.3.2 Release for Windows x64
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Build-Release-v2.3.2.ps1" %*
if errorlevel 1 (
  echo Build failed. See the error output above. No completed release is claimed.
  pause
  exit /b 1
)
echo Build, tests and packaging finished. See the v2.3.2-release output directory.
pause
