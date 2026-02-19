# 🔧 Cipher Schools - Troubleshooting & Fixes

## ✅ QUICK FIXES

### Issue: App Not Opening

**Solution 1**: Use the launcher script
```batch
LAUNCH_APP.bat
```

**Solution 2**: Manual launch
```powershell
cd "c:\Users\sbhav\OneDrive\Desktop\cipher school\dist\win-unpacked"
& ".\Cipher Schools.exe"
```

**Solution 3**: Use the comprehensive launcher
```batch
start-cipher-schools.bat
```

---

### Issue: WSL Not Installed

**Solution**: Install WSL
```powershell
wsl --install -d Ubuntu
```

Then reboot and complete Ubuntu setup.

**Or use the launcher menu**:
```batch
start-cipher-schools.bat
```
Then select Option 2.

---

## 🚀 QUICK LAUNCH OPTIONS

### Option A: Fastest (Double-click)
```
LAUNCH_APP.bat
```

### Option B: With Menu
```batch
start-cipher-schools.bat
```

### Option C: Direct PowerShell
```powershell
cd "c:\Users\sbhav\OneDrive\Desktop\cipher school\dist\win-unpacked"
& ".\Cipher Schools.exe"
```

---

## 📋 WHAT YOU HAVE

| Item | Location | Status |
|------|----------|--------|
| Application | `dist\win-unpacked\Cipher Schools.exe` | ✅ Ready |
| App files | `dist\win-unpacked\` | ✅ Complete |
| Launcher | `LAUNCH_APP.bat` | ✅ Ready |
| Menu Launcher | `start-cipher-schools.bat` | ✅ Ready |
| WSL Setup | Not installed | ⏳ Optional |

---

## 🎯 NEXT STEPS

### If You Just Want to Use the App
1. Double-click `LAUNCH_APP.bat`
2. App starts immediately
3. Done! 🎉

### If You Want Linux Version Too
1. Run: `start-cipher-schools.bat`
2. Select Option 2: Install WSL
3. Reboot your computer
4. Follow WSL setup
5. Then build Linux version

---

## ✨ YOUR LAUNCH FILES

### `LAUNCH_APP.bat`
- **What**: Direct launcher
- **How**: Double-click
- **Time**: Instant

### `start-cipher-schools.bat`
- **What**: Menu launcher
- **How**: Double-click or run
- **Options**: Launch app, Install WSL, Create portable

---

## 🔍 HOW TO DEBUG

### Check if app file exists
```powershell
Test-Path "c:\Users\sbhav\OneDrive\Desktop\cipher school\dist\win-unpacked\Cipher Schools.exe"
```

Result: `True` means app is there ✅

### Check if app starts
```powershell
cd "c:\Users\sbhav\OneDrive\Desktop\cipher school\dist\win-unpacked"
& ".\Cipher Schools.exe"
```

App should appear in taskbar/start menu

### Check app files
```powershell
Get-ChildItem "c:\Users\sbhav\OneDrive\Desktop\cipher school\dist\win-unpacked\" | measure
```

Should show ~20+ files

---

## 🛠️ REPAIR OPTIONS

### If Nothing Works - Rebuild App

```powershell
cd "c:\Users\sbhav\OneDrive\Desktop\cipher school"
npm install
npm run build
```

Then try launching again.

---

## 📱 FIRST TIME LAUNCH

When you first launch, Electron apps:
- May take 5-10 seconds to start
- May show security warnings (normal)
- Create cache folders
- Appear in taskbar

Just wait and let it load!

---

## 🎓 SIMPLE INSTRUCTIONS FOR OTHERS

**To run Cipher Schools:**
1. Go to: `cipher school\` folder
2. Double-click: `LAUNCH_APP.bat`
3. App opens
4. Done!

---

## 📊 INSTALLATION PATHS

### Windows (Portable)
```
c:\Users\sbhav\OneDrive\Desktop\cipher school\dist\win-unpacked\
```

### Linux (After .deb)
```
/opt/Cipher Schools/
```

---

## ✅ VERIFICATION CHECKLIST

- [ ] Can locate `LAUNCH_APP.bat`
- [ ] Can double-click without errors
- [ ] App appears in taskbar
- [ ] Window opens
- [ ] App is functional

---

## 🆘 STILL NOT WORKING?

Try these in order:

1. **Restart computer**
   ```powershell
   Restart-Computer
   ```

2. **Rebuild application**
   ```powershell
   cd "c:\Users\sbhav\OneDrive\Desktop\cipher school"
   npm run build
   ```

3. **Check for updates**
   ```powershell
   npm install
   ```

4. **Reinstall Electron**
   ```powershell
   npm install electron --save-dev
   ```

---

## 📞 ERROR MESSAGES

| Error | Cause | Fix |
|-------|-------|-----|
| "File not found" | App missing | Run `npm run build` |
| "No such file" | Wrong path | Use `LAUNCH_APP.bat` |
| "Access denied" | Permission issue | Restart Windows |
| "Can't find node" | Node not installed | Run `npm install` |

---

## 🎉 SUCCESS INDICATORS

✅ App starts in 5-10 seconds
✅ Window appears with UI
✅ No error dialogs
✅ Taskbar shows app
✅ App responds to clicks

---

## 📚 AVAILABLE LAUNCHERS

| File | Purpose | Status |
|------|---------|--------|
| `LAUNCH_APP.bat` | Quick launch | ✅ Ready |
| `start-cipher-schools.bat` | Menu launcher | ✅ Ready |
| `create-portable.bat` | Portable creator | ✅ Ready |
| `build-linux.bat` | Linux builder | ✅ Ready |

---

**Choose your launcher and run it!** 🚀

Most common: **`LAUNCH_APP.bat`** ← Double-click this!
