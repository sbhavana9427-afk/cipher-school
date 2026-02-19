# Cipher Schools Windows Installer Build Script (PowerShell)
# This script builds a system-level Windows installer

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "Cipher Schools Installer Builder" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

# Check if Node.js is installed
$nodeCheck = Get-Command node -ErrorAction SilentlyContinue
if (-not $nodeCheck) {
    Write-Host "ERROR: Node.js is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please install Node.js from https://nodejs.org/" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "Node.js found: $(node --version)" -ForegroundColor Green
Write-Host "npm version: $(npm --version)" -ForegroundColor Green
Write-Host ""

# Install dependencies
Write-Host "Installing dependencies..." -ForegroundColor Cyan
npm install --save-dev electron-builder

if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Failed to install dependencies" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "Building installer..." -ForegroundColor Cyan
npm run build

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "======================================" -ForegroundColor Green
    Write-Host "Build Successful!" -ForegroundColor Green
    Write-Host "======================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Installer created in: dist\" -ForegroundColor Yellow
    Write-Host "Installer file: Cipher Schools-Setup-1.0.0.exe" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "This installer will:" -ForegroundColor Cyan
    Write-Host "  ✓ Install to Program Files (system-level)" -ForegroundColor Green
    Write-Host "  ✓ Create Start Menu shortcuts" -ForegroundColor Green
    Write-Host "  ✓ Create Desktop shortcut" -ForegroundColor Green
    Write-Host "  ✓ Register in Control Panel (Add/Remove Programs)" -ForegroundColor Green
    Write-Host "  ✓ Require administrator privileges" -ForegroundColor Green
    Write-Host ""
    Write-Host "You can now distribute this installer to other Windows systems." -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "======================================" -ForegroundColor Red
    Write-Host "Build Failed!" -ForegroundColor Red
    Write-Host "======================================" -ForegroundColor Red
    Write-Host "Please check the error messages above." -ForegroundColor Yellow
}

Read-Host "Press Enter to exit"
