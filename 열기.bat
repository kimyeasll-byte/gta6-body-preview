@echo off
cd /d "%~dp0"
where python >nul 2>nul
if %errorlevel%==0 (
  python server.py
) else (
  "%LOCALAPPDATA%\Programs\Save Garage\app\python\python.exe" server.py
)
pause
