@echo off
setlocal EnableExtensions EnableDelayedExpansion
cd /d "%~dp0"

echo ==========================================
echo   Letter Spammer Setup
echo ==========================================
echo.

where python >nul 2>nul
if %errorlevel%==0 (
    set "PYTHON_CMD=python"
) else (
    where py >nul 2>nul
    if %errorlevel%==0 (
        set "PYTHON_CMD=py -3"
    ) else (
        echo Python was not found.
        echo.
        where winget >nul 2>nul
        if %errorlevel%==0 (
            echo Trying to install Python via winget...
            winget install -e --id Python.Python.3.12 --accept-package-agreements --accept-source-agreements
            if errorlevel 1 (
                echo Python installation failed.
                echo Please install Python manually from https://www.python.org/downloads/
                pause
                exit /b 1
            )
            where python >nul 2>nul
            if %errorlevel%==0 (
                set "PYTHON_CMD=python"
            ) else (
                if exist "%LocalAppData%\Programs\Python\Python312\python.exe" (
                    set "PYTHON_CMD=%LocalAppData%\Programs\Python\Python312\python.exe"
                ) else (
                    echo Python was installed, but was not found in PATH yet.
                    echo Close this window and run setup.bat again.
                    pause
                    exit /b 1
                )
            )
        ) else (
            echo winget was not found.
            echo Please install Python manually from https://www.python.org/downloads/
            pause
            exit /b 1
        )
    )
)

if not exist ".venv" (
    echo Creating virtual environment...
    call %PYTHON_CMD% -m venv .venv
    if errorlevel 1 (
        echo Failed to create virtual environment.
        pause
        exit /b 1
    )
)

call ".venv\Scripts\python.exe" -m pip install --upgrade pip
if errorlevel 1 (
    echo Failed to upgrade pip.
    pause
    exit /b 1
)

echo Installing dependencies...
call ".venv\Scripts\python.exe" -m pip install -r requirements.txt
if errorlevel 1 (
    echo Failed to install dependencies.
    pause
    exit /b 1
)

echo.
echo Setup complete.
echo Starting app...
echo.
call ".venv\Scripts\python.exe" letter_spammer.py

endlocal
