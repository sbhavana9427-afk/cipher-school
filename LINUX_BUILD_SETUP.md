# Linux .deb Build Setup Complete ✅

Your Cipher Schools application is now configured to build Linux Debian packages using Windows Subsystem for Linux (WSL).

## 📋 What's Been Setup

### 1. Package Configuration ✅
- ✅ Updated `package.json` with Linux/deb build settings
- ✅ Configured .deb package dependencies
- ✅ Added AppImage support (portable Linux app)

### 2. Build Scripts Created ✅

| Script | Purpose | How to Use |
|--------|---------|-----------|
| `build-linux.sh` | Main Linux build script | `./build-linux.sh` (in WSL) |
| `build-linux.bat` | Windows menu to control WSL builds | `build-linux.bat` (in Windows) |
| `verify-wsl-setup.sh` | Check if WSL is ready | `bash verify-wsl-setup.sh` (in WSL) |

### 3. Documentation ✅
- ✅ `LINUX_BUILD_GUIDE.md` - Comprehensive setup guide
- ✅ `WSL_QUICK_REFERENCE.md` - Quick command reference
- ✅ `LINUX_BUILD_SETUP.md` - This file

---

## 🚀 Quick Start (3 Steps)

### Step 1: Open WSL Terminal
```powershell
# From Windows PowerShell
wsl
```

### Step 2: Navigate to Project
```bash
cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school
```

### Step 3: Build
```bash
chmod +x build-linux.sh
./build-linux.sh
```

**Result**: `dist/Cipher-Schools-1.0.0-x64.deb` ✅

---

## ⚙️ Prerequisites Checklist

### Required
- [ ] **Windows Subsystem for Linux (WSL)** installed
  - Check: `wsl --list --verbose` (in PowerShell)
  - Install: `wsl --install Ubuntu` (Windows 11, as Admin)

- [ ] **Node.js 20+** installed in WSL
  - Check: `node --version` (in WSL)
  - Install: See section below

### Optional
- [ ] Git (for version control)
- [ ] Build tools (for native modules)

---

## 📦 Node.js Installation in WSL

If Node.js is not installed, run these commands in WSL:

```bash
# Update package lists
sudo apt update

# Install Node.js 20 LTS
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs

# Verify installation
node --version
npm --version

# Optional: Install build tools
sudo apt-get install -y build-essential
```

---

## 🛠️ Building Methods

### Method 1: Interactive Menu (Easiest for Windows Users)
```batch
# From Windows Command Prompt or PowerShell
cd "c:\Users\sbhav\OneDrive\Desktop\cipher school"
build-linux.bat
```

Then select option 1 or 2 from the menu.

### Method 2: Bash Script (Direct)
```bash
# In WSL terminal
cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school
chmod +x build-linux.sh
./build-linux.sh
```

### Method 3: One-Liner (Power Users)
```powershell
# From Windows PowerShell
wsl -d Ubuntu -e bash -c "cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school && npm install && npm run build -- -l deb"
```

### Method 4: Manual Commands
```bash
# In WSL terminal
cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school
npm install --save-dev electron-builder
npm run build -- -l deb
```

---

## 📁 Output Files

After building, you'll find in the `dist/` folder:

```
dist/
├── Cipher-Schools-1.0.0-x64.deb        ← Main installer
├── Cipher-Schools-1.0.0-x86_64.AppImage ← Portable app (if built)
└── other build files
```

### File Information
- **Cipher-Schools-1.0.0-x64.deb** (50-100 MB)
  - Standard Debian/Ubuntu installer
  - Installs to `/opt/Cipher Schools/`
  - Creates menu entry
  - Manages dependencies automatically

- **Cipher-Schools-1.0.0-x86_64.AppImage** (optional)
  - Portable, no installation needed
  - Just run the file
  - Works on most Linux distributions

---

## 🔧 Installing the .deb Package

### On Ubuntu/Debian Systems

#### GUI Method
1. Double-click `Cipher-Schools-1.0.0-x64.deb`
2. Click "Install"
3. Enter password if prompted

#### Command Line
```bash
# Install
sudo apt install ./Cipher-Schools-1.0.0-x64.deb

# If dependencies are missing
sudo apt-get install -f

# Uninstall later
sudo apt-get remove cipher-schools-wrapper
```

---

## 🐧 WSL Paths Reference

Your Windows folders appear in WSL as:

```
Windows                     →  WSL
C:\                        →  /mnt/c/
C:\Users\sbhav\OneDrive    →  /mnt/c/Users/sbhav/OneDrive
Desktop\cipher school      →  /mnt/c/Users/sbhav/OneDrive/Desktop/cipher school
```

Note: Replace spaces with `\ ` (backslash-space) in WSL bash commands.

---

## 🔄 Version Updates

To release version 1.0.1:

1. **Update package.json** (in Windows or WSL):
   ```json
   "version": "1.0.1"
   ```

2. **Rebuild in WSL**:
   ```bash
   ./build-linux.sh
   ```

3. **New package**: `Cipher-Schools-1.0.1-x64.deb`

---

## ⚠️ Troubleshooting

### "wsl: command not found"
- **Solution**: Open PowerShell instead of Command Prompt
- WSL commands only work in PowerShell, not cmd.exe

### "node: command not found" in WSL
```bash
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs
```

### "Permission denied" on build-linux.sh
```bash
chmod +x build-linux.sh
./build-linux.sh
```

### "WSL not found" on Windows
- **Solution**: Install WSL first
- Windows 11: `wsl --install Ubuntu` (as Administrator)
- Windows 10: Follow https://docs.microsoft.com/en-us/windows/wsl/install-win10

### Build is slow
- **First build takes 10-20 minutes** (downloading tools)
- Subsequent builds are faster
- Make sure you have internet connection

### Out of disk space
```bash
# Clean npm cache
npm cache clean --force
rm -rf node_modules
npm install
```

---

## 📚 Configuration Details

### Linux Package Settings (package.json)
```json
"linux": {
  "target": ["deb", "AppImage"],
  "icon": "icon.ico",
  "category": "Utility"
},
"deb": {
  "depends": [
    "gconf2",
    "gconf-service",
    "libnotify4",
    "libappindicator1",
    "libxss1",
    "fonts-liberation"
  ],
  "artifactName": "${productName}-${version}-${arch}.deb"
}
```

### What Dependencies Do
- **gconf2, gconf-service**: Configuration management
- **libnotify4**: Desktop notifications
- **libappindicator1**: System tray integration
- **libxss1**: Screensaver support
- **fonts-liberation**: Font support

---

## 🔒 Installation Locations

When users install the .deb package:

```
/opt/Cipher Schools/              ← Application files
/usr/share/applications/          ← Menu entry
/usr/share/icons/                 ← Application icon
/usr/share/doc/cipher-schools/    ← Documentation
```

---

## 📊 Build Artifacts

Each build creates:
1. **Compressed Application** - Optimized for Linux
2. **Desktop Entry** - Menu integration
3. **Icon Files** - System tray and menu icons
4. **Package Metadata** - Version, dependencies, info
5. **Installer Scripts** - Pre/post installation hooks

---

## 🎯 Next Steps

1. **Verify WSL Setup**:
   ```bash
   bash verify-wsl-setup.sh
   ```

2. **Build the Package**:
   ```bash
   ./build-linux.sh
   ```

3. **Test Installation** (on Linux):
   ```bash
   sudo dpkg -i Cipher-Schools-1.0.0-x64.deb
   ```

4. **Distribute** to Linux users

---

## 💡 Tips

- **Use WSL2** for better performance (check with `wsl --list --verbose`)
- **Store files in WSL** (`~/projects/`) for better performance than `/mnt/c/`
- **Keep WSL updated**: `sudo apt update && sudo apt upgrade`
- **Use VSCode WSL extension** for editing in WSL from Windows

---

## 📖 More Information

- **Full Guide**: See `LINUX_BUILD_GUIDE.md`
- **Quick Reference**: See `WSL_QUICK_REFERENCE.md`
- **WSL Docs**: https://docs.microsoft.com/en-us/windows/wsl/
- **Electron Builder**: https://www.electron.build/

---

## 🎉 Status

```
✅ Linux (.deb) package building is configured
✅ WSL build scripts created
✅ Dependencies configured
✅ Documentation provided
✅ Ready to build!
```

**Next**: Open WSL and run `./build-linux.sh`

---

*Last Updated: February 18, 2026*
*Electron Builder v26.8.1 | Electron v40.4.1*
