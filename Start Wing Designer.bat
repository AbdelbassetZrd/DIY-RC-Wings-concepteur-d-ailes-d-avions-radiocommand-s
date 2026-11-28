@echo off
title RC Wing Designer - Offline Launcher
cd /d "%~dp0"

set PYCMD=

where python >nul 2>nul
if not errorlevel 1 (
    set PYCMD=python
) else (
    where py >nul 2>nul
    if not errorlevel 1 (
        set PYCMD=py
    )
)

if "%PYCMD%"=="" (
    echo.
    echo ============================================================
    echo   Python was not found on this computer.
    echo.
    echo   Please install it first from:
    echo   https://www.python.org/downloads/
    echo.
    echo   IMPORTANT: during setup, check the box that says
    echo   "Add python.exe to PATH" before clicking Install.
    echo.
    echo   Once installed, double-click this file again.
    echo ============================================================
    echo.
    pause
    exit /b
)

echo Starting local server, please wait...
start "RC Wing Designer Server - do not close while using the app" /min cmd /c "%PYCMD% -m http.server 8000"

timeout /t 2 /nobreak >nul

start "" "http://localhost:8000/app/"

echo.
echo ============================================================
echo   The Wing Designer should now be open in your browser.
echo.
echo   Keep the other small window titled
echo   "RC Wing Designer Server" open in the background
echo   while you use the app. Closing it will stop the app.
echo.
echo   You can close THIS window now.
echo ============================================================
echo.
pause
