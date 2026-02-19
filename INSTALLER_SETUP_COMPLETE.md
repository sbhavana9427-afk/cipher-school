# Windows System-Level Installer Setup Complete ✓

Your Cipher Schools application has been configured for building a **system-level Windows installer**. Here's what has been set up:

## What You Have

### 1. **Application Build** (Created)
- ✅ Unpacked application in: `dist/win-unpacked/`
- ✅ Ready-to-install executable and all dependencies
- Size: ~150-200 MB

### 2. **Installer Configuration Files** (Created)
- ✅ `package.json` - Updated with NSIS build configuration
- ✅ `installer.nsi` - Custom NSIS script for system-level installation
- ✅ `cipher-schools.nsi` - Standalone NSIS installer script
- ✅ Build scripts for easy installer creation

### 3. **Build Scripts** (Created)
- ✅ `build-installer.bat` - Batch script for Windows Command Prompt
- ✅ `build-installer.ps1` - PowerShell script with color output
- ✅ `build-nsis-installer.bat` - Manual NSIS builder

## Installation Details

When users run the installer, it will:
✅ Request administrator privileges
✅ Install to: `C:\Program Files\Cipher Schools`
✅ Create Start Menu shortcuts
✅ Create Desktop shortcut
✅ Register in Windows Control Panel (Programs and Features)
✅ Allow uninstall from Control Panel
✅ Support clean uninstallation

## How to Build the Installer

### Option 1: Simple Batch File
```batch
cd "c:\Users\sbhav\OneDrive\Desktop\cipher school"
build-installer.bat
```

### Option 2: PowerShell
```powershell
cd "c:\Users\sbhav\OneDrive\Desktop\cipher school"
.\build-installer.ps1
```

### Option 3: Manual npm
```bash
npm install --save-dev electron-builder
npm run build
```

## Where the Installer Will Be Created

Once the build completes, the installer will be located at:
```
dist/Cipher-Schools-Setup-1.0.0.exe
```

## Installer Features

### System-Level Installation
- Installs to `C:\Program Files\Cipher Schools` (requires admin)
- All system users can run the application
- Proper Windows integration

### User Experience
- **Welcome Page**: Professional installer welcome screen
- **Installation Path Selection**: Users can choose where to install (within Program Files)
- **Shortcuts**: Automatic creation of:
  - Start Menu folder with application shortcut
  - Desktop shortcut (if user selects)
  - Uninstall shortcut
- **Control Panel Integration**: Full uninstall support via Windows Control Panel

### Registry Entries
The installer creates the following registry entries:
```
HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Uninstall\CipherSchools
├── DisplayName: Cipher Schools
├── DisplayVersion: 1.0.0
├── UninstallString: C:\Program Files\Cipher Schools\uninstall.exe
├── InstallLocation: C:\Program Files\Cipher Schools
└── Publisher: Cipher Schools
```

## Distribution

The final `Cipher-Schools-Setup-1.0.0.exe` file can be:
- ✅ Distributed via email
- ✅ Hosted on a website
- ✅ Shared on cloud storage
- ✅ Put on USB drives
- ✅ Used for automated deployment

## Troubleshooting

### Issue: Build Takes a Long Time
The first build may take 10-30 minutes as electron-builder:
- Downloads the application packaging tools
- Packs the Electron app
- Creates the NSIS installer
- Generates uninstaller

Subsequent builds will be faster.

### Issue: Administrator Rights Required
This is intentional - installing to Program Files requires admin privileges. Users will see a UAC (User Account Control) prompt.

### Issue: Want to Change Installation Directory
Users can change where the app installs (within Program Files) using the installer's directory selection dialog. To change the default installation path, edit `package.json`:

```json
"nsis": {
  "installerPath": "C:\\Program Files\\YourCompany\\App"
}
```

## File Structure

```
cipher school/
├── dist/
│   ├── Cipher-Schools-Setup-1.0.0.exe    ← Final installer
│   ├── win-unpacked/                      ← Unpacked app
│   │   ├── Cipher Schools.exe
│   │   ├── *.dll files
│   │   ├── locales/
│   │   └── resources/
│   └── builder-effective-config.yaml
├── installer.nsi                          ← Custom NSIS config
├── cipher-schools.nsi                     ← Standalone NSIS script
├── build-installer.bat                    ← Build script
├── build-installer.ps1                    ← PowerShell build
├── build-nsis-installer.bat               ← NSIS build script
├── package.json                           ← Build configuration
├── main.js
├── index.html
└── ...
```

## Next Steps

1. **Build the Installer**
   ```bash
   npm run build
   ```

2. **Test the Installer**
   - Run `Cipher-Schools-Setup-1.0.0.exe` 
   - Go through the installation process
   - Verify shortcuts are created
   - Check Control Panel for uninstall entry

3. **Distribute**
   - Share the `.exe` file with users
   - Users just need to run it (admin rights required)
   - The application installs to Program Files
   - Users can uninstall via Control Panel

## Version Updates

To release version 1.0.1:

1. Update `package.json`:
   ```json
   "version": "1.0.1"
   ```

2. Build again:
   ```bash
   npm run build
   ```

3. New installer will be: `Cipher-Schools-Setup-1.0.1.exe`

## Advanced Customization

To customize further, edit these files:

### `package.json` - Build Configuration
```json
"nsis": {
  "oneClick": false,              // Multi-step installer
  "allowToChangeInstallationDirectory": true,  // User can choose path
  "createDesktopShortcut": true,  // Desktop shortcut
  "createStartMenuShortcut": true // Start menu shortcut
}
```

### `installer.nsi` - NSIS Script
Custom NSIS configuration for advanced features:
- File associations
- Auto-start on login
- Custom installer pages
- License agreement pages

## Support & Resources

- **Electron Builder Docs**: https://www.electron.build/
- **NSIS Documentation**: https://nsis.sourceforge.io/Docs/
- **Windows Installer Guide**: https://docs.microsoft.com/en-us/windows/win32/msi/

---

**Status**: ✅ Ready to Build
**Installation Type**: System-Level
**Install Path**: C:\Program Files\Cipher Schools
**Requirements**: Windows 7+, Admin Rights
**Architecture**: x64
