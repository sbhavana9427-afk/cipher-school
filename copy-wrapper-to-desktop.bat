@echo off
REM Copy Cipher-Schools-Wrapper.exe to Desktop

setlocal enabledelayedexpansion

set "SOURCE=%~dp0Cipher-Schools-Wrapper.exe"
set "DESKTOP=%USERPROFILE%\Desktop"

echo.
echo Copying Cipher-Schools-Wrapper.exe to Desktop...
echo.

REM Copy the file
copy "!SOURCE!" "!DESKTOP!\" >nul 2>&1

if exist "!DESKTOP!\Cipher-Schools-Wrapper.exe" (
    echo Success! Cipher-Schools-Wrapper.exe is now on your Desktop
    echo.
    echo Opening Desktop folder...
    start "" "!DESKTOP!"
) else (
    echo Error: Could not copy file to Desktop
    echo Source: !SOURCE!
    echo Destination: !DESKTOP!
)

echo.
pause
