@echo off
chcp 65001 >nul

:: Kill old processes
taskkill /f /im "QQ.exe" >nul 2>&1
taskkill /f /im "NapCatWinBootMain.exe" >nul 2>&1
timeout /t 2 /nobreak >nul

:: Set env vars
set NAPCAT_PATCH_PACKAGE=%~dp0qqnt.json
set NAPCAT_LOAD_PATH=%~dp0loadNapCat.js
set NAPCAT_INJECT_PATH=%~dp0NapCatWinBootHook.dll
set NAPCAT_MAIN_PATH=%~dp0napcat.mjs

:: Build loadNapCat.js
>nul 2>&1 (
  echo (async ^(^) => { await import("file:///%%~dpnNAPCAT_MAIN_PATH:.=\\%%.mjs"^) }^(^)^) ^(^) > "%NAPCAT_LOAD_PATH%"
)

:: Start QQ
start "" "C:\Program Files\Tencent\QQNT\QQ.exe"
timeout /t 6 /nobreak >nul

:: Inject NapCat
start "" "%~dp0NapCatWinBootMain.exe" "C:\Program Files\Tencent\QQNT\QQ.exe" "%NAPCAT_INJECT_PATH%"

echo NapCat + QQ started. Waiting for QR code...
timeout /t 15 /nobreak >nul

:: Check QR code
if exist "%~dp0cache\qrcode.png" (
  echo QR code updated at %TIME%
  echo Convert to ASCII QR at: %~dp0cache\qrcode.png
) else (
  echo QR code not found!
)

pause
