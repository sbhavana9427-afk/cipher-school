# 🚀 WSL Installation & Linux Build - Next Steps

## ⚠️ IMPORTANT: Reboot Required

WSL has been installed, but **you need to reboot your Windows system** for it to take effect.

### Step 1: Reboot Windows
```powershell
Restart-Computer
```

Or manually restart via Windows.

---

## After Reboot: Complete Setup

### Step 2: Open PowerShell or WSL Terminal

Option A: PowerShell
```powershell
# Open PowerShell
wsl
```

Option B: Windows Terminal or Ubuntu app
- Search for "Ubuntu" in Windows Start menu
- Or open Windows Terminal and select "Ubuntu"

### Step 3: Complete Ubuntu Setup

When WSL starts for the first time, it will ask:
1. **Username**: Enter your desired WSL username (can be different from Windows)
2. **Password**: Enter password (won't show as you type - normal)
3. **Confirm Password**: Re-enter password

Example:
```
Installing, this may take a few minutes...
Please create a default UNIX user account. The username does not need to match your Windows username.
For more information visit: https://aka.ms/wslusersetup
Enter new UNIX username: sbhav
New password: ••••••
Retype new password: ••••••
```

---

## Step 4: Install Node.js (in WSL)

After Ubuntu setup completes, run these commands in WSL:

```bash
# Update package list
sudo apt update

# Install Node.js 20 LTS
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs

# Verify installation
node --version
npm --version
```

---

## Step 5: Build the Linux Package

```bash
# Navigate to project
cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school

# Make script executable
chmod +x build-linux.sh

# Run the build
./build-linux.sh
```

**Wait 15-30 minutes** for the first build to complete (downloading dependencies).

---

## Expected Output

After successful build:
```
=========================================
✅ Build Successful!
=========================================

📦 Output files:
-rw-r--r-- 1 ... dist/Cipher-Schools-1.0.0-x64.deb

Install with:
  sudo dpkg -i dist/Cipher-Schools-1.0.0-x64.deb
```

---

## Quick Reference After Setup

### Build Commands (in WSL)
```bash
cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school

# Build .deb
./build-linux.sh

# Or manual
npm install --save-dev electron-builder
npm run build -- -l deb
```

### From Windows (PowerShell)
```powershell
wsl -d Ubuntu -e bash -c "cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school && npm run build -- -l deb"
```

---

## 🆘 Troubleshooting After Reboot

### WSL still not working
```powershell
# Check WSL status
wsl --list --verbose

# Update WSL
wsl --update
```

### Ubuntu not starting
```powershell
# Reinstall
wsl --uninstall Ubuntu
wsl --install Ubuntu
```

### npm not found in WSL
```bash
# Reinstall Node.js
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs
```

---

## 📋 Complete Checklist

After Reboot:
- [ ] Reboot Windows
- [ ] Open WSL/Ubuntu terminal
- [ ] Create UNIX username and password
- [ ] Install Node.js
- [ ] Navigate to project directory
- [ ] Run `./build-linux.sh`
- [ ] Wait for build to complete
- [ ] Check `dist/` for `.deb` file

---

## 🎯 Final Goal

```
✅ Cipher-Schools-1.0.0-x64.deb is created
✅ Ready to distribute to Linux users
✅ Can be installed with: sudo dpkg -i Cipher-Schools-1.0.0-x64.deb
```

---

## 📚 Available Documentation

Review these guides for more details:
- `LINUX_COMPLETE_REFERENCE.md` - Everything in one place
- `LINUX_BUILD_GUIDE.md` - Detailed setup
- `WSL_QUICK_REFERENCE.md` - Quick commands
- `build-linux.sh` - Automated build script

---

## ⏱️ Timeline

1. **Now**: WSL installation initiated
2. **~5-10 minutes**: Complete Windows reboot
3. **~5 minutes**: Ubuntu first-time setup
4. **~5 minutes**: Node.js installation
5. **15-30 minutes**: Build the .deb package
6. **Total**: ~45-60 minutes

---

## 🎉 You're All Set!

Once rebooted and Node.js is installed, building the Linux package is as simple as:

```bash
./build-linux.sh
```

See you after the reboot! 🚀
