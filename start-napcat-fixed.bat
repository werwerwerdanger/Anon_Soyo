@echo off
chcp 65001 >nul
set "NAPCAT_DIR=C:\Users\20633\NapCat"
set "QQ_PATH=C:\Program Files\Tencent\QQNT\QQ.exe"

set NAPCAT_PATCH_PACKAGE=%NAPCAT_DIR%\qqnt.json
set NAPCAT_LOAD_PATH=%NAPCAT_DIR%\loadNapCat.js
set NAPCAT_INJECT_PATH=%NAPCAT_DIR%\NapCatWinBootHook.dll
set NAPCAT_LAUNCHER_PATH=%NAPCAT_DIR%\NapCatWinBootMain.exe
set NAPCAT_MAIN_PATH=%NAPCAT_DIR%\napcat.mjs

echo ========================================
echo NapCat 启动器
echo ========================================
echo.
echo 检查文件...

if not exist "%QQ_PATH%" (
    echo [错误] 找不到 QQ.exe: %QQ_PATH%
    pause
    exit /b 1
)

if not exist "%NAPCAT_INJECT_PATH%" (
    echo [错误] 找不到 NapCatWinBootHook.dll
    pause
    exit /b 1
)

if not exist "%NAPCAT_LAUNCHER_PATH%" (
    echo [错误] 找不到 NapCatWinBootMain.exe
    pause
    exit /b 1
)

if not exist "%NAPCAT_MAIN_PATH%" (
    echo [错误] 找不到 napcat.mjs
    pause
    exit /b 1
)

echo [OK] 所有文件都存在
echo.
echo 正在生成 loadNapCat.js...
set "NAPCAT_MAIN_PATH=%NAPCAT_MAIN_PATH:\=/%"
echo (async () =^> {await import("file:///%NAPCAT_MAIN_PATH%")})() > "%NAPCAT_LOAD_PATH%"
echo [OK] 已生成
echo.
echo 正在启动 NapCat + QQ...
echo 请稍等 QQ 窗口弹出，然后扫码或输入密码登录
echo.

"%NAPCAT_LAUNCHER_PATH%" "%QQ_PATH%" "%NAPCAT_INJECT_PATH%"

echo.
echo NapCat 已退出，按任意键关闭窗口...
pause >nul