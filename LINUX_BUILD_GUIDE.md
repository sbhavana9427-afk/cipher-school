# Building Linux (.deb) Package using WSL

This guide explains how to build a Linux Debian (.deb) package for Cipher Schools using Windows Subsystem for Linux (WSL).

## Quick Start

### 1. Open WSL Terminal
```powershell
# From Windows PowerShell
wsl
```

Or use the Ubuntu terminal from Windows Start Menu if you have WSL installed.

### 2. Navigate to Project
```bash
cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school
```

### 3. Run Build Script
```bash
chmod +x build-linux.sh
./build-linux.sh
```

The .deb package will be created in the `dist/` folder.

---

## Prerequisites

You need **Windows Subsystem for Linux (WSL)** installed on Windows.

### Check if WSL is Installed
```powershell
# In PowerShell
wsl --list --verbose
```

### Install WSL if Not Present

#### Option A: Windows 11
```powershell
# Run as Administrator
wsl --install Ubuntu
```

#### Option B: Windows 10
Follow the official guide: https://docs.microsoft.com/en-us/windows/wsl/install-win10

### Setup Node.js in WSL

Once WSL is running, install Node.js:

```bash
# Update package manager
sudo apt update

# Install Node.js 20 LTS
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs

# Verify installation
node --version
npm --version
```

### Install Build Dependencies

```bash
sudo apt-get install -y build-essential libx11-dev libxkbfile-dev
```

---

## Building the Package

### Method 1: Using Build Script (Easiest)
```bash
cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school
chmod +x build-linux.sh
./build-linux.sh
```

### Method 2: Manual Commands

```bash
# Navigate to project
cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school

# Install dependencies
npm install --save-dev electron-builder

# Build .deb package
npm run build -- -l deb

# Or build both .deb and AppImage
npm run build -- -l deb,AppImage
```

### Method 3: From PowerShell (Windows)

```powershell
# Open WSL and run build in one command
wsl -d Ubuntu -e bash -c "cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school && npm install && npm run build -- -l deb"
```

---

## Output Files

After a successful build, you'll find in the `dist/` folder:

1. **Cipher-Schools-1.0.0-x64.deb** - Debian package for 64-bit systems
2. **Cipher-Schools-1.0.0-x86_64.AppImage** - Portable AppImage (optional)

### Example Output
```
dist/
├── Cipher-Schools-1.0.0-x64.deb          (Main installer)
├── Cipher-Schools-1.0.0-x86_64.AppImage  (Portable app)
└── builder-effective-config.yaml
```

---

## Installing the .deb Package

### On Ubuntu/Debian Systems

#### Interactive Installation (GUI)
```bash
# Double-click the .deb file in file manager, or:
sudo apt install ./Cipher-Schools-1.0.0-x64.deb
```

#### Command Line Installation
```bash
sudo dpkg -i Cipher-Schools-1.0.0-x64.deb

# Install missing dependencies if needed
sudo apt-get install -f
```

### Uninstall
```bash
sudo apt-get remove cipher-schools
# or
sudo dpkg -r cipher-schools-wrapper
```

---

## Package Details

### What Gets Installed
- Application binary: `/opt/Cipher Schools/cipher-schools`
- Desktop entry: `/usr/share/applications/cipher-schools.desktop`
- Icon: `/usr/share/icons/hicolor/`
- License: `/usr/share/doc/cipher-schools/`

### Install Location
- **Binary**: `/opt/Cipher Schools/`
- **Menu**: Applications → Utilities → Cipher Schools

### Dependencies
The .deb package will automatically install:
- libnotify4 (notifications)
- libappindicator1 (system tray)
- libxss1 (screensaver)
- fonts-liberation (fonts)

---

## WSL Path Reference

### Windows to WSL Path Mapping
| Windows | WSL |
|---------|-----|
| C:\ | /mnt/c/ |
| D:\ | /mnt/d/ |
| OneDrive | /mnt/c/Users/{username}/OneDrive |

### Copy Files Between Windows and WSL
```bash
# From Windows to WSL
cp /mnt/c/Users/sbhav/OneDrive/Desktop/file.txt ~/file.txt

# From WSL to Windows (in WSL bash)
cp ~/file.txt /mnt/c/Users/sbhav/OneDrive/Desktop/
```

---

## Troubleshooting

### Issue: "node: command not found"
**Solution**: Install Node.js
```bash
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs
```

### Issue: "Permission denied" on build-linux.sh
**Solution**: Make script executable
```bash
chmod +x build-linux.sh
```

### Issue: npm install is slow
**Solution**: Use a different npm registry
```bash
npm config set registry https://registry.npmjs.org/
npm install
```

### Issue: Out of disk space in WSL
**Solution**: Clean npm cache
```bash
npm cache clean --force
rm -rf node_modules
npm install
```

### Issue: "electron-rebuild: not found"
**Solution**: Clean and reinstall
```bash
rm -rf node_modules package-lock.json
npm install
```

---

## Automating from Windows

### PowerShell Script for WSL Build

Create `build-linux.ps1`:

```powershell
Write-Host "Building Linux .deb package via WSL..." -ForegroundColor Cyan

$projectPath = "C:\Users\sbhav\OneDrive\Desktop\cipher school"
$wslPath = "/mnt/c/Users/sbhav/OneDrive/Desktop/cipher school"

Write-Host "Installing Node.js dependencies in WSL..." -ForegroundColor Yellow
wsl -d Ubuntu -e bash -c "cd '$wslPath' && npm install --save-dev electron-builder"

Write-Host "Building .deb package..." -ForegroundColor Yellow
wsl -d Ubuntu -e bash -c "cd '$wslPath' && npm run build -- -l deb"

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ Build Successful!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Output files:" -ForegroundColor Cyan
    Get-ChildItem -Path "$projectPath\dist\*.deb" | ForEach-Object {
        Write-Host "  📦 $($_.Name) ($('{0:F2}' -f ($_.Length/1MB)) MB)"
    }
} else {
    Write-Host "❌ Build Failed!" -ForegroundColor Red
}
```

Run it from PowerShell:
```powershell
.\build-linux.ps1
```

---

## Multiple Architecture Builds

To build for multiple architectures (requires setup):

```bash
# Build for both x64 and ARM64 (if cross-compilation is configured)
npm run build -- -l deb --arch=x64,arm64

# Individual builds
npm run build -- -l deb --arch=x64
npm run build -- -l deb --arch=arm64
```

---

## Distribution

The created `.deb` file can be:
- ✅ Distributed via website
- ✅ Hosted on package repositories
- ✅ Shared via email or USB
- ✅ Added to your own PPA (Personal Package Archive)
- ✅ Used with configuration management tools

---

## Version Updates

To release a new version:

1. Update version in `package.json`:
   ```json
   "version": "1.0.1"
   ```

2. Rebuild in WSL:
   ```bash
   ./build-linux.sh
   ```

3. New package: `Cipher-Schools-1.0.1-x64.deb`

---

## Configuration Details

### package.json Linux Settings
```json
"linux": {
  "target": ["deb", "AppImage"],
  "icon": "icon.ico",
  "category": "Utility"
},
"deb": {
  "depends": ["gconf2", "libnotify4", ...],
  "artifactName": "${productName}-${version}-${arch}.deb"
}
```

### Customizing the Package

Edit `package.json` to customize:

```json
"deb": {
  "depends": ["package1", "package2"],  // Dependencies
  "priority": "optional",                // Priority level
  "section": "utils",                    // Section (utils, games, etc)
  "homepage": "https://yourwebsite.com"  // Homepage
}
```

---

## Additional Resources

- **WSL Docs**: https://docs.microsoft.com/en-us/windows/wsl/
- **Electron Builder**: https://www.electron.build/
- **Debian Packaging**: https://wiki.debian.org/Packaging
- **AppImage**: https://appimage.org/

---

## Quick Command Reference

```bash
# Build .deb only
npm run build -- -l deb

# Build AppImage only
npm run build -- -l AppImage

# Build both
npm run build -- -l deb,AppImage

# Clean build (remove previous dist)
rm -rf dist && npm run build -- -l deb

# Install the package
sudo dpkg -i dist/Cipher-Schools-*.deb

# Uninstall
sudo apt-get remove cipher-schools-wrapper

# View package info
dpkg -I dist/Cipher-Schools-*.deb
```

---

**Status**: ✅ Ready to Build
**Output Format**: .deb (Debian Package)
**Architecture**: x64
**Dependency Management**: Automatic
