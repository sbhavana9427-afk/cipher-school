@echo off
REM Cipher Schools Windows Build Script
REM This script builds both NSIS installer and portable executable

echo.
echo ============================================
echo Building Cipher Schools (NSIS + Portable)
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

REM Build both targets
echo.
echo Building both NSIS installer and portable executable...
call npx electron-builder --win nsis portable

REM Check build result
if %errorlevel% equ 0 (
    echo.
    echo ===================================
    echo Build Successful!
    echo ===================================
    echo.
    echo Output files created in: dist\
    echo - NSIS installer (.exe)
    echo - Portable executable (.exe)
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
    exit /b 1
)
