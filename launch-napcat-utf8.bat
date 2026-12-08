@echo off
chcp 65001 >nul

set NAPCAT_DIR=C:/Users/20633/NapCat
set QQ_PATH=C:/Program Files\Tencent\QQNT\QQ.exe

set NAPCAT_PATCH_PACKAGE=%NAPCAT_DIR%\qqnt.json
set NAPCAT_LOAD_PATH=%NAPCAT_DIR%\loadNapCat.js
set NAPCAT_INJECT_PATH=%NAPCAT_DIR%\NapCatWinBootHook.dll
set NAPCAT_LAUNCHER_PATH=%NAPCAT_DIR%\NapCatWinBootMain.exe
set NAPCAT_MAIN_PATH=%NAPCAT_DIR%\napcat.mjs

echo ========================================
echo NapCat Launcher (UTF-8)
echo ========================================
echo.

if not exist "%QQ_PATH%" (
    echo ERROR: QQ.exe not found at %QQ_PATH%
    pause
    exit /b 1
)
if not exist "%NAPCAT_LAUNCHER_PATH%" (
    echo ERROR: NapCatWinBootMain.exe not found
    pause
    exit /b 1
)
if not exist "%NAPCAT_INJECT_PATH%" (
    echo ERROR: NapCatWinBootHook.dll not found
    pause
    exit /b 1
)

echo All files OK. Starting NapCat + QQ...
echo Wait for QQ window, then scan QR or login.
echo.

set "NAPCAT_MAIN_PATH=%NAPCAT_MAIN_PATH://=/%"
echo (async () =^> {await import("file:///%NAPCAT_MAIN_PATH%")})() > "%NAPCAT_LOAD_PATH%"

"%NAPCAT_LAUNCHER_PATH%" "%QQ_PATH%" "%NAPCAT_INJECT_PATH%"

echo.
echo NapCat exited. Press any key to close.
pause >nul
