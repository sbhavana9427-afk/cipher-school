@echo off
REM Build Portable Cipher Schools Application
REM This script creates a portable executable without installation

echo.
echo ============================================
echo Building Portable Cipher Schools Application
echo ============================================
echo.

REM Change to project directory
cd /d "%~dp0"

REM Check if Node.js is installed
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo Error: Node.js is not installed. Please install Node.js first.
    pause
    exit /b 1
)

REM Install dependencies if needed
echo Checking dependencies...
if not exist "node_modules" (
    echo Installing npm dependencies...
    call npm install
)

REM Build the portable executable
echo.
echo Building portable executable...
call npx electron-builder --win portable

REM Check build result
if %errorlevel% equ 0 (
    echo.
    echo ===================================
    echo Build Successful!
    echo ===================================
    echo.
    echo Portable executable created in: dist\
    echo.
    pause
) else (
    echo.
    echo ===================================
    echo Build Failed!
    echo ===================================
    echo Please check the error messages above.
    echo.
    pause


echo.
pause
