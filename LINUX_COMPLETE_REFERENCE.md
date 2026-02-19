# 🐧 Linux .deb Builder - Complete Reference

## ⚡ FASTEST START (2 minutes)

### From Windows PowerShell:
```powershell
cd "c:\Users\sbhav\OneDrive\Desktop\cipher school"
wsl
```

### Then in WSL:
```bash
cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school
chmod +x build-linux.sh
./build-linux.sh
```

**Result**: `dist/Cipher-Schools-1.0.0-x64.deb` ✅

---

## 📋 ALL AVAILABLE COMMANDS

### Windows (PowerShell/Command Prompt)

**Interactive Menu**:
```batch
build-linux.bat
```
Then choose:
- 1: Build .deb
- 2: Build .deb + AppImage
- 3: Verify WSL setup
- 4: Install dependencies
- 5: Open WSL terminal
- 6: Exit

**One-Liner Build**:
```powershell
wsl -d Ubuntu -e bash -c "cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school && npm install && npm run build -- -l deb"
```

**Open WSL**:
```powershell
wsl
```

---

### In WSL (Bash Terminal)

**Quick Build**:
```bash
cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school
./build-linux.sh
```

**Verify Setup**:
```bash
bash verify-wsl-setup.sh
```

**Manual Build**:
```bash
npm install --save-dev electron-builder
npm run build -- -l deb
```

**Build .deb + AppImage**:
```bash
npm run build -- -l deb,AppImage
```

**Just .deb**:
```bash
npm run build -- -l deb
```

**Just AppImage**:
```bash
npm run build -- -l AppImage
```

---

## 🛠️ SETUP (First Time Only)

### 1. Check WSL (Windows PowerShell)
```powershell
wsl --list --verbose
```

If not installed:
```powershell
wsl --install Ubuntu
```

### 2. Install Node.js (in WSL)
```bash
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs
```

Verify:
```bash
node --version
npm --version
```

### 3. Verify Setup (in WSL)
```bash
cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school
bash verify-wsl-setup.sh
```

---

## 📁 FILE STRUCTURE

```
Your Project/
├── build-linux.bat                 ← Run from Windows (menu-based)
├── build-linux.sh                  ← Run from WSL (main builder)
├── verify-wsl-setup.sh             ← Check if WSL ready
├── LINUX_BUILD_GUIDE.md            ← Detailed guide
├── LINUX_BUILD_SETUP.md            ← This info
├── WSL_QUICK_REFERENCE.md          ← Quick commands
├── package.json                    ← Updated with deb settings
└── dist/
    └── Cipher-Schools-1.0.0-x64.deb ← Output file
```

---

## 🎯 COMMON TASKS

### Build Once
```bash
./build-linux.sh
```

### Build with Portable Version Too
```bash
npm run build -- -l deb,AppImage
```

### Check Progress
```bash
# In another WSL terminal
watch -n 1 ls -lh dist/
```

### Install on Linux
```bash
sudo dpkg -i Cipher-Schools-1.0.0-x64.deb
```

### Uninstall
```bash
sudo apt-get remove cipher-schools-wrapper
```

### See Package Info
```bash
dpkg -I dist/Cipher-Schools-1.0.0-x64.deb
```

### Check for Errors
```bash
npm run build -- -l deb 2>&1 | tee build.log
```

---

## 📊 BUILD TIMES

- **First build**: 15-30 minutes (downloads tools)
- **Subsequent builds**: 3-10 minutes
- **With AppImage too**: Add 2-3 minutes

---

## 🔄 BUILDING DIFFERENT VERSIONS

### Version 1.0.1
1. Edit `package.json`: `"version": "1.0.1"`
2. Build: `./build-linux.sh`
3. Result: `Cipher-Schools-1.0.1-x64.deb`

### Version 2.0.0
1. Edit `package.json`: `"version": "2.0.0"`
2. Build: `./build-linux.sh`
3. Result: `Cipher-Schools-2.0.0-x64.deb`

---

## 🐧 WHICH LINUX DISTROS?

The .deb package works on:
- ✅ Ubuntu 18.04+
- ✅ Debian 10+
- ✅ Linux Mint
- ✅ Elementary OS
- ✅ Pop!_OS
- ✅ Any Debian-based distro

For other Linux types (Fedora, Arch, etc), use AppImage instead:
```bash
npm run build -- -l AppImage
```

---

## ⚠️ COMMON ISSUES & FIXES

| Issue | Solution |
|-------|----------|
| `command not found: wsl` | Use PowerShell, not cmd.exe |
| `node: command not found` | Install Node.js: `curl -fsSL https://deb.nodesource.com/setup_20.x \| sudo -E bash - && sudo apt-get install -y nodejs` |
| `permission denied: build-linux.sh` | Run: `chmod +x build-linux.sh` |
| `WSL not installed` | Run: `wsl --install Ubuntu` (as Admin) |
| Build is very slow | This is normal for first build. Check internet connection |
| Out of space | Clean: `npm cache clean --force && rm -rf node_modules` |

---

## 💾 DISK SPACE NEEDED

- **WSL Installation**: 5-10 GB
- **Node.js + dependencies**: 1-2 GB
- **Project build**: 1-2 GB
- **Total recommended**: 15+ GB free

---

## 🚀 PRODUCTION DEPLOYMENT

### Create Installer Package
```bash
./build-linux.sh
```

### Test Before Distribution
```bash
# On Ubuntu/Debian machine
sudo dpkg -i Cipher-Schools-1.0.0-x64.deb
Cipher\ Schools
```

### Distribute
- Share `.deb` file via website/email
- Host on package repository
- Include in software repository

### Users Install With
```bash
sudo dpkg -i Cipher-Schools-1.0.0-x64.deb
```

Or double-click in file manager.

---

## 🔍 TROUBLESHOOT BUILDS

### See detailed build output
```bash
npm run build -- -l deb 2>&1 | tee build.log
```

### Check installed packages
```bash
npm list
```

### Clean rebuild
```bash
rm -rf node_modules dist
npm install
./build-linux.sh
```

### View package contents
```bash
ar x dist/Cipher-Schools-1.0.0-x64.deb
tar -tzf data.tar.xz | head -20
```

---

## 📝 CUSTOMIZATION

### Change Installation Path
Edit `package.json`:
```json
"deb": {
  "artifactName": "${productName}-${version}.deb"
}
```

### Add Dependencies
Edit `package.json`:
```json
"deb": {
  "depends": [
    "existing-deps",
    "your-new-dep"
  ]
}
```

### Change Category
Edit `package.json`:
```json
"linux": {
  "category": "Office"  // or "Games", "Education", etc
}
```

---

## 🔐 SECURITY

The .deb package:
- ✅ Runs with user permissions
- ✅ Doesn't modify system files
- ✅ Can be uninstalled cleanly
- ✅ No elevated privileges required (except uninstall)

---

## 📚 REFERENCE DOCUMENTS

| Document | Purpose |
|----------|---------|
| `LINUX_BUILD_SETUP.md` | Complete setup guide |
| `LINUX_BUILD_GUIDE.md` | Detailed instructions |
| `WSL_QUICK_REFERENCE.md` | Quick command reference |
| `build-linux.sh` | Automated build script |
| `build-linux.bat` | Windows menu interface |
| `verify-wsl-setup.sh` | Setup verification |

---

## 🎓 LEARN MORE

- **WSL**: https://docs.microsoft.com/en-us/windows/wsl/
- **Electron Builder**: https://www.electron.build/linux
- **Debian Packaging**: https://wiki.debian.org/Packaging
- **AppImage**: https://appimage.org/

---

## ✅ CHECKLIST

Before building:
- [ ] WSL installed
- [ ] Node.js in WSL
- [ ] Project files copied to WSL path
- [ ] 15GB+ free disk space
- [ ] Internet connection

Building:
- [ ] Run `./build-linux.sh`
- [ ] Wait 15-30 minutes
- [ ] Check `dist/` for `.deb` file

Testing:
- [ ] Copy `.deb` to Linux machine
- [ ] Install: `sudo dpkg -i *.deb`
- [ ] Run app
- [ ] Check System menu
- [ ] Test uninstall

---

## 🎯 QUICK DECISION TREE

```
Want to build Linux package?
    ↓
Have WSL installed?
    ├─ NO → Run: wsl --install Ubuntu
    └─ YES ↓
Have Node.js in WSL?
    ├─ NO → Install from guide above
    └─ YES ↓
Run ./build-linux.sh
    ↓
Wait 15-30 minutes
    ↓
✅ dist/Cipher-Schools-1.0.0-x64.deb ready!
```

---

## 🆘 NEED HELP?

1. **Read**: `LINUX_BUILD_GUIDE.md`
2. **Check**: `verify-wsl-setup.sh`
3. **Try**: Clean rebuild (`rm -rf node_modules dist && npm install`)
4. **Search**: Issue on Electron Builder GitHub
5. **Consult**: WSL documentation

---

**Version**: 1.0.0  
**Last Updated**: February 18, 2026  
**Tested on**: Windows 10/11, WSL2, Ubuntu 20.04+
