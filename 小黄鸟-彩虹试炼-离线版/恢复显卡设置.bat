@echo off
chcp 65001 >nul
echo 恢复浏览器默认 GPU 偏好（撤销 start.bat 写入的高性能设置）...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0gpu-restore.ps1"
pause
