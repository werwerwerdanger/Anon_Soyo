@echo off
cd /d "C:\Users\20633\NapCat"

REM 杀残留进程
taskkill /f /im "QQ.exe" >nul 2>&1
taskkill /f /im "NapCatWinBootMain.exe" >nul 2>&1
timeout /t 3 >nul

REM 设置环境变量
set NAPCAT_PATCH_PACKAGE=C:\Users\20633\NapCat\qqnt.json
set NAPCAT_LOAD_PATH=C:\Users\20633\NapCat\loadNapCat.js
set NAPCAT_INJECT_PATH=C:\Users\20633\NapCat\NapCatWinBootHook.dll
set NAPCAT_MAIN_PATH=C:\Users\20633\NapCat\napcat.mjs
set NAPCAT_QUICK_PASSWORD=werwerwer.jpg
set ACCOUNT=2458713318

echo 环境变量已设置 > "C:\Users\20633\NapCat\login_log.txt"
echo ACCOUNT=2458713318 >> "C:\Users\20633\NapCat\login_log.txt"
echo NAPCAT_QUICK_PASSWORD=*** >> "C:\Users\20633\NapCat\login_log.txt"
echo. >> "C:\Users\20633\NapCat\login_log.txt"
echo 启动 NapCat... >> "C:\Users\20633\NapCat\login_log.txt"
echo. >> "C:\Users\20633\NapCat\login_log.txt"

REM 启动 NapCat，输出重定向到日志
"C:\Users\20633\NapCat\NapCatWinBootMain.exe" "C:\Program Files\Tencent\QQNT\QQ.exe" "C:\Users\20633\NapCat\NapCatWinBootHook.dll" -q1 >> "C:\Users\20633\NapCat\login_log.txt" 2>&1

echo. >> "C:\Users\20633\NapCat\login_log.txt"
echo NapCat 进程结束 >> "C:\Users\20633\NapCat\login_log.txt"
