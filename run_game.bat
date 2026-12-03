@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"

set "HOST=127.0.0.1"
set "PORT=8000"
set "URL=http://%HOST%:%PORT%/index.html"

echo ============================================
echo   Obsidian Vault - Local Game Launcher
echo ============================================
echo.

rem ---- Locate Python (tries py, python, python3) ----
set "PY="
for %%P in (py python python3) do (
    if not defined PY (
        where %%P >nul 2>nul && set "PY=%%P"
    )
)
if not defined PY (
    echo [ERROR] Python was not found on this system.
    echo Install Python from https://www.python.org/downloads/
    echo and during setup tick "Add Python to PATH", then try again.
    echo.
    pause
    exit /b 1
)

echo Using Python launcher: %PY%

rem ---- If something already listens on the port, just open the game ----
netstat -ano | findstr /r /c:":%PORT% .*LISTENING" >nul
if not errorlevel 1 (
    echo.
    echo A server already appears to be running on port %PORT%.
    echo Opening the game in your browser...
    start "" "%URL%"
    exit /b 0
)

rem ---- Start the server in its own visible window ----
echo.
echo Starting local server at %URL% ...
start "Obsidian Vault - Server" cmd /k "%PY% -m http.server %PORT% --bind %HOST%"

rem ---- Give the server a moment to be ready ----
timeout /t 2 /nobreak >nul

rem ---- Open the game in the default browser ----
echo Opening the game in your default browser...
start "" "%URL%"

echo.
echo ---------------------------------------------------------------
echo  The game should now be open in your browser.
echo  Keep the 'Obsidian Vault - Server' window open while playing.
echo  Close that window to stop the server when you are done.
echo ---------------------------------------------------------------
echo.
pause
