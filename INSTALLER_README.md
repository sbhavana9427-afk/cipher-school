# Cipher Schools Windows Installer Setup

This directory contains configuration and scripts to build a **system-level Windows installer** for the Cipher Schools application.

## Overview

The installer will:
- ✅ Install the application to `C:\Program Files\Cipher Schools` (system-level)
- ✅ Require administrator privileges for installation
- ✅ Create Start Menu shortcuts
- ✅ Create Desktop shortcut
- ✅ Register in Windows Control Panel (Add/Remove Programs)
- ✅ Allow standard users to run the application after installation
- ✅ Provide clean uninstallation

## Prerequisites

Before building the installer, you need:

1. **Node.js** - Download from [nodejs.org](https://nodejs.org/)
   - Verify installation: `node --version` and `npm --version`

2. **NSIS** (Optional but recommended for advanced customization)
   - Download from [nsis.sourceforge.io](https://nsis.sourceforge.io/)
   - Electron-builder includes NSIS, but having it installed separately can help with troubleshooting

3. **Application Icon**
   - Ensure `icon.ico` exists in the project root (already included)

## Building the Installer

### Method 1: Using PowerShell (Recommended)

```powershell
# Right-click build-installer.ps1 and select "Run with PowerShell"
# OR run in PowerShell terminal:
.\build-installer.ps1
```

### Method 2: Using Batch Script

```bash
# Double-click build-installer.bat
# OR run in Command Prompt:
build-installer.bat
```

### Method 3: Manual Build

```bash
# Install dependencies
npm install --save-dev electron-builder

# Build the installer
npm run build
```

## Output

After a successful build, the installer will be located in:
```
dist\Cipher Schools-Setup-1.0.0.exe
```

## Installer Configuration Details

### System-Level Installation Path
```
C:\Program Files\Cipher Schools\
```

### Registry Entries Created
- **Location**: `HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Uninstall\CipherSchools`
- **Keys**: 
  - DisplayName: "Cipher Schools"
  - DisplayVersion: "1.0.0"
  - UninstallString: Path to uninstaller
  - Publisher: "Cipher Schools"

### Shortcuts Created
1. **Start Menu**: `C:\ProgramData\Microsoft\Windows\Start Menu\Programs\Cipher Schools\`
2. **Desktop**: Desktop shortcut (if selected during installation)

## Distribution

The `Cipher Schools-Setup-1.0.0.exe` file can be distributed to any Windows 10/11 system with:
- **Admin rights required**: For installation to Program Files
- **User-level execution**: Application runs with current user privileges

## Advanced Customization

To customize the installer further, edit `installer.nsi` and modify:

- **Installation directory**: Change `InstallDir`
- **Shortcuts**: Add/remove shortcuts in relevant sections
- **Registry entries**: Modify registry values in `AddToPath` function
- **Visual elements**: Update NSIS icons and headers

## Troubleshooting

### Build Fails with "NSIS not found"
- Install NSIS from [nsis.sourceforge.io](https://nsis.sourceforge.io/)
- Or use electron-builder's bundled NSIS:
  ```bash
  npm install --save-dev nsis
  ```

### Installer Requires Admin Privileges
- This is intentional for system-level installation to Program Files
- Users will see a UAC prompt during installation

### File Association Issues
- To add file associations, edit `installer.nsi` and add file type registration

## Version Updates

To update the installer version:

1. Update version in `package.json`:
   ```json
   "version": "1.0.1"
   ```

2. Run build again:
   ```bash
   npm run build
   ```

The new installer will be named: `Cipher Schools-Setup-1.0.1.exe`

## Additional Resources

- [Electron Builder Documentation](https://www.electron.build/)
- [NSIS Documentation](https://nsis.sourceforge.io/Docs/)
- [Windows Installer Best Practices](https://docs.microsoft.com/en-us/windows/win32/msi/installer-introduction)

## License

This installer configuration is part of the Cipher Schools project.
