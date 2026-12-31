@echo off
setlocal EnableExtensions
chcp 65001 >nul
title XiaoHuangNiao - Rainbow Trial
cd /d "%~dp0"

set "GAME=%~dp0小黄鸟-彩虹试炼.html"
if not exist "%GAME%" (
  echo [X] missing game html: %GAME%
  pause
  exit /b 1
)

echo ============================================
echo   XiaoHuangNiao - Rainbow Trial  offline v2.1
echo ============================================
echo.

rem ---- 1) GPU: detect discrete GPU, set browsers to high performance (reversible) ----
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0gpu-setup.ps1"

rem ---- 2) find Chrome / Edge ----
set "BROWSER="
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set "BROWSER=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not defined BROWSER if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" set "BROWSER=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not defined BROWSER if exist "%LocalAppData%\Google\Chrome\Application\chrome.exe" set "BROWSER=%LocalAppData%\Google\Chrome\Application\chrome.exe"
if not defined BROWSER if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" set "BROWSER=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not defined BROWSER if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" set "BROWSER=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"

rem ---- 3) launch game in its own browser profile window ----
set "URL=file:///%GAME:\=/%"
if defined BROWSER (
  start "" "%BROWSER%" --new-window --user-data-dir="%LocalAppData%\XiaoHuangNiaoGame" --start-maximized --app="%URL%" --disable-features=Translate
  echo [OK] game window launched. Esc / gear button = settings.
) else (
  start "" "%GAME%"
  echo [OK] opened with default browser.
)
timeout /t 3 /nobreak >nul
exit /b 0
