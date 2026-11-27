@echo off
chcp 65001 >nul
title 小明智能体 · 手机端服务
cd /d "%~dp0Windows\小明智能体\resources\app"

set HOST=0.0.0.0
set PORT=3000
rem Share tasks and model settings with the desktop app.
set "TODO_DATA_DIR=%APPDATA%\小明智能体\data"
set "TODO_CONFIG_FILE=%APPDATA%\小明智能体\data\config.json"

echo ==========================================
echo   小明智能体 · Tonkenow 手机端服务
echo ==========================================
echo.
echo 请让手机和电脑连接同一个 Wi-Fi。
echo 为避免同时写入任务，请先关闭电脑桌面版小明智能体。
echo 手机浏览器或 APK 的服务器地址可使用：
powershell -NoProfile -Command "Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.IPAddress -notlike '127.*' -and $_.IPAddress -notlike '169.254.*' -and $_.InterfaceAlias -notmatch 'vEthernet|VMware|Virtual|Loopback|WSL|VPN' } | ForEach-Object { Write-Host ('  http://' + $_.IPAddress + ':3000') }"
echo.
echo 如 Windows 弹出防火墙提示，请选择“专用网络”允许。
echo 按 Ctrl+C 可停止服务。
echo.

"%~dp0Windows\小明智能体\resources\node\node.exe" "%~dp0Windows\小明智能体\resources\app\server\index.ts"
pause
