@echo off
setlocal
cd /d "%~dp0"

if not exist ".venv\Scripts\python.exe" (
    echo Virtual environment was not found.
    echo Run setup.bat first.
    pause
    exit /b 1
)

echo Installing PyInstaller...
call ".venv\Scripts\python.exe" -m pip install pyinstaller
if errorlevel 1 (
    echo Failed to install PyInstaller.
    pause
    exit /b 1
)

if exist "build" rmdir /s /q "build"
if exist "dist" rmdir /s /q "dist"

echo Building standalone exe...
call ".venv\Scripts\python.exe" -m PyInstaller --noconfirm --clean --onefile --name letter-spammer letter_spammer.py
if errorlevel 1 (
    echo Build failed.
    pause
    exit /b 1
)

echo.
echo Build complete.
echo Your exe is here:
echo %cd%\dist\letter-spammer.exe
pause
endlocal
