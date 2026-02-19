@echo off
REM Copy Cipher Schools apps to Desktop

setlocal enabledelayedexpansion

set "SOURCE_DIR=%~dp0"
set "DESKTOP=%USERPROFILE%\Desktop"

echo Copying Cipher Schools applications to Desktop...
echo.

REM Copy main app
echo Copying Cipher Schools.exe...
copy "!SOURCE_DIR!dist\win-unpacked\Cipher Schools.exe" "!DESKTOP!\Cipher Schools.exe" >nul 2>&1
if !errorlevel! equ 0 (
    echo [OK] Cipher Schools.exe copied
) else (
    echo [FAILED] Could not copy Cipher Schools.exe
)

REM Copy wrapper
echo Copying Cipher-Schools-Wrapper.exe...
copy "!SOURCE_DIR!Cipher-Schools-Wrapper.exe" "!DESKTOP!\Cipher-Schools-Wrapper.exe" >nul 2>&1
if !errorlevel! equ 0 (
    echo [OK] Cipher-Schools-Wrapper.exe copied
) else (
    echo [FAILED] Could not copy Cipher-Schools-Wrapper.exe
)

REM Copy launcher script
echo Copying LAUNCH_APP.bat...
copy "!SOURCE_DIR!LAUNCH_APP.bat" "!DESKTOP!\LAUNCH_APP.bat" >nul 2>&1
if !errorlevel! equ 0 (
    echo [OK] LAUNCH_APP.bat copied
) else (
    echo [FAILED] Could not copy LAUNCH_APP.bat
)

echo.
echo All done! Check your Desktop.
echo.
pause
