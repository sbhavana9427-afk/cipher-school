@echo off
REM Builds Linux packages using electron-builder in WSL

echo.
echo ============================================
echo Building Linux Packages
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
    call npm install
)

REM Build Linux packages
echo Building Linux packages (AppImage + .deb)...
call npx electron-builder --linux

if %errorlevel% equ 0 (
    echo.
    echo SUCCESS: Linux packages created in dist folder!
    pause
) else (
    echo.
    echo FAILED: Build failed. Check errors above.
    pause
    exit /b 1
)

