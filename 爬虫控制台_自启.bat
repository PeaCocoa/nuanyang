@echo off
chcp 65001 >nul
title 暖阳爬虫控制台（开机自启）

rem git 路径已写进 crawler/config.py（GIT 常量），无需改 PATH

cd /d E:\claw\20260730-15-11-53-783\nuanyang

rem 用灵犀 Python 3.12（含 playwright，爬虫依赖）；绝对路径，不受 PATH 影响
set "PY=C:\Users\29666\AppData\Roaming\WPS 灵犀\python-env\python.exe"

echo ============================================
echo   暖阳爬虫控制台 - 开机自启
echo   %date% %time%
echo   地址: http://localhost:8899/console.html
echo ============================================
echo.

"%PY%" -m crawler.main >> crawler\autostart.log 2>&1

echo.
echo 服务已退出，窗口将在 15 秒后关闭...
timeout /t 15 /nobreak >nul
