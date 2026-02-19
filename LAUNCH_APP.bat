@echo off
REM Quick Launch - Cipher Schools Application
REM Double-click this to launch the app immediately

cd /d "%~dp0"

echo Starting Cipher Schools...

REM Change to app directory
cd "dist\win-unpacked"

REM Launch the application
start "" "Cipher Schools.exe"

REM Return to project root
cd ..\..

echo.
echo Application launched!
echo.
timeout /t 2 /nobreak
