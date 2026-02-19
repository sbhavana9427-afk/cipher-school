@echo off
REM Create Desktop Shortcut for Cipher Schools Wrapper App

setlocal enabledelayedexpansion

set "WRAPPER=%~dp0Cipher-Schools-Wrapper.exe"
set "ICON=%~dp0icon.ico"
set "DESKTOP=%USERPROFILE%\Desktop"

echo Creating Cipher Schools Web App shortcut on Desktop...
echo.

REM Copy the wrapper to Desktop first
copy "!WRAPPER!" "!DESKTOP!\Cipher Schools.exe" >nul 2>&1

if exist "!DESKTOP!\Cipher Schools.exe" (
    echo Success! Your Cipher Schools Web App is now on the Desktop
    echo.
    echo You can now:
    echo - Double-click "Cipher Schools.exe" on Desktop to launch the app
    echo - Right-click and pin to Start Menu
    echo - Create additional shortcuts as needed
    echo.
    echo Opening Desktop...
    start "" "!DESKTOP!"
) else (
    echo Error: Could not copy wrapper to Desktop
    echo Source: !WRAPPER!
    echo Destination: !DESKTOP!
)

echo.
pause
