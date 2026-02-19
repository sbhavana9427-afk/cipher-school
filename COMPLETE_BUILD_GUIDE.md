# 🎯 Complete Build Guide - Windows & Linux

## Current Status

✅ **Windows Build**: Pre-built application ready in `dist/win-unpacked/`
⏳ **Linux Build**: Waiting for WSL installation & reboot

---

## ⚡ IMMEDIATE: Create Windows Portable

If you can't wait for WSL setup, you can create a portable Windows version right now:

```batch
create-portable.bat
```

This creates a folder in `dist/portable/` with the standalone app ready to run.

---

## 🐧 Linux Build (After WSL Reboot)

### 1. Reboot Windows (if not done already)
```powershell
Restart-Computer
```

### 2. Complete Ubuntu Setup in WSL

When Ubuntu starts for the first time:
```
Username: sbhav
Password: (your password)
Confirm: (re-enter password)
```

### 3. Install Node.js (in WSL)
```bash
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs
node --version  # Should show v20.x.x
```

### 4. Navigate & Build
```bash
cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school
chmod +x build-linux.sh
./build-linux.sh
```

Wait 15-30 minutes for completion.

---

## 📦 Alternative: Single Command Build (WSL)

After Node.js is installed, run this single command:

```bash
cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school
chmod +x complete-build.sh
./complete-build.sh
```

This builds everything automatically.

---

## 🚀 What Gets Created

### Windows Portable (No Installation Needed)
```
dist/portable/
├── Cipher Schools.exe
├── *.dll files
├── resources/
└── locales/
```

**Run**: Double-click `Cipher Schools.exe`

### Linux Debian Package
```
dist/Cipher-Schools-1.0.0-x64.deb
```

**Install**: 
```bash
sudo dpkg -i dist/Cipher-Schools-1.0.0-x64.deb
```

---

## 📊 Building Timeline

| Step | Time |
|------|------|
| WSL Install | ~10 min |
| Reboot | ~5 min |
| Ubuntu Setup | ~5 min |
| Node.js Install | ~5 min |
| First Build | 15-30 min |
| **Total** | **~45-60 min** |

---

## 🎯 Quick Decision Tree

```
Do you want to start using the app immediately?
├─ YES → Run: create-portable.bat
│        (Creates portable version in dist/portable/)
│
└─ NO → Proceed with Linux .deb build
        1. Reboot computer
        2. Complete Ubuntu setup
        3. Install Node.js
        4. Run ./build-linux.sh or ./complete-build.sh
```

---

## 📝 Available Scripts

| Script | Purpose | Usage |
|--------|---------|-------|
| `create-portable.bat` | Create Windows portable app | Double-click or `create-portable.bat` |
| `build-linux.sh` | Build Linux .deb package | `./build-linux.sh` (in WSL) |
| `complete-build.sh` | Full build (app + .deb) | `./complete-build.sh` (in WSL) |
| `build-linux.bat` | Windows menu interface | `build-linux.bat` (in Windows) |
| `verify-wsl-setup.sh` | Check WSL readiness | `bash verify-wsl-setup.sh` (in WSL) |

---

## 🔄 Version Updates

### Windows Portable
Just copy updated app from `dist/win-unpacked/` to `dist/portable/`

### Linux .deb
1. Update `package.json`: `"version": "1.0.1"`
2. Run: `./build-linux.sh`
3. New file: `Cipher-Schools-1.0.1-x64.deb`

---

## 🆘 Troubleshooting

### "App is slow to start"
- Normal for first run (Electron startup)
- Add to startup to improve load time

### "Windows Defender warning"
- Unsigned executables may trigger warning
- This is normal for unsigned apps
- Can be resolved by code signing (optional)

### "Ubuntu won't start after reboot"
```powershell
# Troubleshoot WSL
wsl --status
wsl --update
wsl -d Ubuntu
```

### "npm build fails"
```bash
# Clean and retry
rm -rf node_modules dist
npm install
./build-linux.sh
```

---

## 📦 Distribution Options

### Option 1: Windows Portable
- **File**: `dist/portable/`
- **How Users Install**: Extract and run
- **Pros**: No installation, works immediately
- **Cons**: Takes more disk space per installation

### Option 2: Linux .deb
- **File**: `dist/Cipher-Schools-1.0.0-x64.deb`
- **How Users Install**: `sudo dpkg -i *.deb`
- **Pros**: Integrates with package manager
- **Cons**: Linux only

### Option 3: Both (Recommended)
- Distribute portable for Windows
- Distribute .deb for Linux
- Users choose based on their OS

---

## 🎓 Learning Resources

- **Electron**: https://www.electronjs.org/
- **Electron Builder**: https://www.electron.build/
- **WSL**: https://docs.microsoft.com/en-us/windows/wsl/
- **Debian Packaging**: https://wiki.debian.org/Packaging

---

## ✅ Final Checklist

### Right Now
- [ ] Review available options
- [ ] Decide: Windows portable or Linux .deb or both?

### If Building Portable (Windows)
- [ ] Run `create-portable.bat`
- [ ] Test `dist/portable/Cipher Schools.exe`
- [ ] Ready to distribute!

### If Building Linux
- [ ] Reboot if not done
- [ ] Complete Ubuntu setup
- [ ] Install Node.js
- [ ] Run `./build-linux.sh`
- [ ] Wait 15-30 minutes
- [ ] Check `dist/Cipher-Schools-1.0.0-x64.deb`

---

## 🎉 You're Ready!

Choose your path:
1. **Quick**: Create portable Windows version now
2. **Complete**: Wait for WSL, build Linux .deb
3. **Best**: Do both!

---

**Status**: ✅ Ready to proceed
**Next Action**: Your choice!
