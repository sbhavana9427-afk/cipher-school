@echo off
REM Simple portable build using electron-builder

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
    echo Error: Node.js is not installed.
    pause
    exit /b 1
)

REM Install dependencies if needed
if not exist "node_modules" (
    echo Installing npm dependencies...
    call npm install
)

REM Build the portable executable
call npx electron-builder --win portable

if %errorlevel% equ 0 (
    echo.
    echo SUCCESS: Portable build created in dist folder!
    pause
) else (
    echo.
    echo FAILED: Build failed. Check errors above.
    pause
    exit /b 1
)

pause
