; NSIS Modern User Interface
; Cipher Schools Installer

!include "MUI2.nsh"
!include "x64.nsh"

; Name and file
Name "Cipher Schools"
OutFile "dist\Cipher-Schools-Setup-1.0.0.exe"

; Default installation folder
InstallDir "$PROGRAMFILES\Cipher Schools"

; Request application privileges for Windows Vista and higher
RequestExecutionLevel admin

; MUI Settings
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_LANGUAGE "English"

; Installer sections
Section "Install"
  SetOutPath "$INSTDIR"
  
  ; Copy all application files from win-unpacked
  File "dist\win-unpacked\*.*"
  
  ; Copy subdirectories
  SetOverwrite try
  File /r "dist\win-unpacked\locales\*.*"
  File /r "dist\win-unpacked\resources\*.*"
  
  ; Create shortcuts
  CreateDirectory "$SMPROGRAMS\Cipher Schools"
  CreateShortcut "$SMPROGRAMS\Cipher Schools\Cipher Schools.lnk" "$INSTDIR\Cipher Schools.exe"
  CreateShortcut "$SMPROGRAMS\Cipher Schools\Uninstall.lnk" "$INSTDIR\uninstall.exe"
  CreateShortcut "$DESKTOP\Cipher Schools.lnk" "$INSTDIR\Cipher Schools.exe"
  
  ; Create uninstaller
  WriteUninstaller "$INSTDIR\uninstall.exe"
  
  ; Write registry entries for uninstall
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\CipherSchools" "DisplayName" "Cipher Schools"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\CipherSchools" "UninstallString" "$INSTDIR\uninstall.exe"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\CipherSchools" "DisplayVersion" "1.0.0"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\CipherSchools" "Publisher" "Cipher Schools"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\CipherSchools" "InstallLocation" "$INSTDIR"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\CipherSchools" "NoModify" 1
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\CipherSchools" "NoRepair" 1
SectionEnd

; Uninstaller section
Section "Uninstall"
  ; Delete application files and directories
  RMDir /r "$INSTDIR\locales"
  RMDir /r "$INSTDIR\resources"
  Delete "$INSTDIR\*.*"
  Delete "$INSTDIR\uninstall.exe"
  
  ; Delete shortcuts
  Delete "$SMPROGRAMS\Cipher Schools\Cipher Schools.lnk"
  Delete "$SMPROGRAMS\Cipher Schools\Uninstall.lnk"
  Delete "$DESKTOP\Cipher Schools.lnk"
  RMDir "$SMPROGRAMS\Cipher Schools"
  
  ; Remove registry entries
  DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\CipherSchools"
  
  ; Delete installation directory
  RMDir "$INSTDIR"
SectionEnd
