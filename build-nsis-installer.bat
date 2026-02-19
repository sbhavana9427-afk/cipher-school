@echo off
REM Build NSIS Installer using electron-builder

echo.
echo ============================================
echo Building NSIS Installer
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

REM Build the NSIS installer
echo.
echo Building NSIS installer...
call npx electron-builder --win nsis

REM Check build result
if %errorlevel% equ 0 (
    echo.
    echo ===================================
    echo Build Successful!
    echo ===================================
    echo.
    echo NSIS installer created in: dist\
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

pause
