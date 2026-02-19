# Quick Commands for Building Linux .deb Package using WSL

## 1. OPEN WSL TERMINAL (from Windows PowerShell)
```powershell
wsl
```

---

## 2. NAVIGATE TO PROJECT
```bash
cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school
```

---

## 3. BUILD THE .DEB PACKAGE

### Quick Build (recommended)
```bash
chmod +x build-linux.sh
./build-linux.sh
```

### Manual Build
```bash
npm install --save-dev electron-builder
npm run build -- -l deb
```

### Build .deb + AppImage (portable)
```bash
npm run build -- -l deb,AppImage
```

---

## 4. FIND YOUR INSTALLER
Look in the `dist/` folder for:
- **Cipher-Schools-1.0.0-x64.deb** ← Main installer

---

## 5. INSTALL ON UBUNTU/DEBIAN
```bash
sudo dpkg -i Cipher-Schools-1.0.0-x64.deb
```

Or double-click the .deb file in file manager

---

## ONE-LINER (From Windows PowerShell)
```powershell
wsl -d Ubuntu -e bash -c "cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school && npm install && npm run build -- -l deb"
```

---

## FIRST TIME SETUP IN WSL

If Node.js not installed:
```bash
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs
```

Verify:
```bash
node --version
npm --version
```

---

## TROUBLESHOOTING

### Issue: "command not found: wsl"
- Open Windows PowerShell instead of cmd.exe
- Or use Ubuntu app from Start Menu

### Issue: "node: command not found" in WSL
```bash
sudo apt update
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs
```

### Issue: "permission denied" on build-linux.sh
```bash
chmod +x build-linux.sh
```

### Issue: WSL not installed
```powershell
# From PowerShell (as Administrator)
wsl --install Ubuntu
```

---

## KEY PATHS

| What | Path |
|------|------|
| Your project | `/mnt/c/Users/sbhav/OneDrive/Desktop/cipher school` |
| .deb installer | `dist/Cipher-Schools-1.0.0-x64.deb` |
| Build script | `./build-linux.sh` |

---

## WHAT GETS CREATED

✅ `.deb` package for Ubuntu/Debian  
✅ Automatic dependencies installation  
✅ Desktop menu entry  
✅ Application launcher  
✅ Uninstall support  

---

## VERSION UPDATE

1. Edit `package.json` and change:
   ```json
   "version": "1.0.1"
   ```

2. Rebuild:
   ```bash
   ./build-linux.sh
   ```

3. New package: `Cipher-Schools-1.0.1-x64.deb`

---

📖 **Full Guide**: See `LINUX_BUILD_GUIDE.md` for detailed instructions
