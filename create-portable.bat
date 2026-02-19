@echo off
REM Cipher Schools Portable Executable Builder
REM Creates a portable .exe from pre-built files

echo.
echo ==========================================
echo Cipher Schools Portable Installer Builder
echo ==========================================
echo.

setlocal enabledelayedexpansion

cd /d "%~dp0"

REM Check if win-unpacked exists
if not exist "dist\win-unpacked\Cipher Schools.exe" (
    echo ERROR: Pre-built application not found
    echo Please run: npm run build first
    pause
    exit /b 1
)

echo Creating portable executable...
echo.

REM Prepare portable output
if not exist "dist\portable" mkdir "dist\portable"

echo Copying files...
xcopy "dist\win-unpacked\*.*" "dist\portable\" /S /Y /Q >nul

REM Create a simple wrapper executable batch
echo @echo off > "dist\portable\launcher.bat"
echo cd /d "%%~dp0" >> "dist\portable\launcher.bat"
echo "Cipher Schools.exe" %%* >> "dist\portable\launcher.bat"

echo.
echo ==========================================
echo ✓ Portable Version Created!
echo ==========================================
echo.
echo Location: dist\portable\
echo.
echo To use:
echo   Double-click "Cipher Schools.exe"
echo.
echo Or from command line:
echo   cd dist\portable
echo   "Cipher Schools.exe"
echo.
pause
