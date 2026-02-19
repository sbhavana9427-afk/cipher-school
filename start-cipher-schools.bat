@echo off
REM Cipher Schools Quick Launch & Fix Script
REM This script sets up and launches everything

setlocal enabledelayedexpansion

cd /d "%~dp0"

echo.
echo ==========================================
echo CIPHER SCHOOLS - SETUP & LAUNCH
echo ==========================================
echo.

REM Check if app exists
if not exist "dist\win-unpacked\Cipher Schools.exe" (
    echo ERROR: Application not found
    echo Building application...
    call npm run build
    if !errorlevel! neq 0 (
        echo Failed to build application
        pause
        exit /b 1
    )
)

echo.
echo ==========================================
echo OPTION 1: Launch Cipher Schools App
echo OPTION 2: Install WSL (for Linux builds)
echo OPTION 3: Create Windows Portable
echo OPTION 4: Exit
echo ==========================================
echo.

set /p choice="Select option (1-4): "

if "%choice%"=="1" (
    echo.
    echo Launching Cipher Schools...
    echo.
    start "" "dist\win-unpacked\Cipher Schools.exe"
    echo App launched! Check your taskbar.
    timeout /t 2 /nobreak
    exit /b 0
)

if "%choice%"=="2" (
    echo.
    echo Installing WSL with Ubuntu...
    echo.
    wsl --install -d Ubuntu
    echo.
    echo Installation initiated. Your system will need to reboot.
    echo After reboot, open WSL terminal and run:
    echo   cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school
    echo   chmod +x build-linux.sh
    echo   ./build-linux.sh
    pause
    exit /b 0
)

if "%choice%"=="3" (
    echo.
    echo Creating portable version...
    call create-portable.bat
    exit /b 0
)

if "%choice%"=="4" (
    exit /b 0
)

echo Invalid choice
pause
exit /b 1
