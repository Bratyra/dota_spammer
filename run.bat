@echo off
setlocal
cd /d "%~dp0"

if exist ".venv\Scripts\python.exe" (
    call ".venv\Scripts\python.exe" letter_spammer.py
    exit /b %errorlevel%
)

where python >nul 2>nul
if %errorlevel%==0 (
    call python letter_spammer.py
    exit /b %errorlevel%
)

where py >nul 2>nul
if %errorlevel%==0 (
    call py -3 letter_spammer.py
    exit /b %errorlevel%
)

echo Python environment was not found.
echo Run setup.bat first.
pause
exit /b 1
