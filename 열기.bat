@echo off
cd /d "%~dp0"
set "SGPY=%LOCALAPPDATA%\Programs\Save Garage\app\python\python.exe"
if exist "%SGPY%" (
  "%SGPY%" server.py
) else (
  powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0serve.ps1"
)
pause
