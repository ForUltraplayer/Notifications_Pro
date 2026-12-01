@echo off
REM @file INSTALL.cmd
REM @brief Install or update the current-user app using the bundled PowerShell script.
REM        Template copied into the release ZIP by scripts\custom\package-release.ps1.
cd /d "%~dp0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\custom\install.ps1"
if errorlevel 1 (
  echo Installation failed. Read the message above and README-INSTALL-ko.md.
  pause
  exit /b 1
)
echo Installation finished. Launch Notifications Pro KR-Mnyang from the Start menu.
pause
