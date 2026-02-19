; Cipher Schools Installer Script
; This script creates a system-level Windows installer

!define MUI_ICON "icon.ico"
!define MUI_UNICON "icon.ico"
!define MUI_HEADERIMAGE
!define MUI_HEADERIMAGE_BITMAP "icon.ico"

; Installation directory - System-level installation in Program Files
InstallDir "$PROGRAMFILES\Cipher Schools"

; Request administrator privileges
RequestExecutionLevel admin

; Create uninstaller registry entries
Function .onInstSuccess
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\CipherSchools" "DisplayName" "Cipher Schools"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\CipherSchools" "DisplayVersion" "1.0.0"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\CipherSchools" "UninstallString" "$INSTDIR\Uninstall.exe"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\CipherSchools" "InstallLocation" "$INSTDIR"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\CipherSchools" "Publisher" "Cipher Schools"
  WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\CipherSchools" "NoModify" 1
  WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\CipherSchools" "NoRepair" 1
FunctionEnd

; Add to PATH if needed
Function AddToPath
  EnVar::SetHKLM
  EnVar::AddValue "PATH" "$INSTDIR"
FunctionEnd

; Create start menu shortcuts
Section "Create Start Menu Shortcuts"
  CreateDirectory "$SMPROGRAMS\Cipher Schools"
  CreateShortcut "$SMPROGRAMS\Cipher Schools\Cipher Schools.lnk" "$INSTDIR\Cipher Schools.exe" "" "$INSTDIR\icon.ico"
  CreateShortcut "$SMPROGRAMS\Cipher Schools\Uninstall.lnk" "$INSTDIR\Uninstall.exe"
SectionEnd

; Create desktop shortcut
Section "Create Desktop Shortcut"
  CreateShortcut "$DESKTOP\Cipher Schools.lnk" "$INSTDIR\Cipher Schools.exe" "" "$INSTDIR\icon.ico"
SectionEnd

; System-level installation section
Section "System Installation"
  SetOutPath "$INSTDIR"
  ; Files will be installed by electron-builder
SectionEnd
