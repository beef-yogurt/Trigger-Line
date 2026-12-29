; Trigger Line installer: installs for the current person only, so it never asks for an administrator
Unicode true
ManifestDPIAware true
SetCompressor /SOLID /FINAL lzma
SetCompressorDictSize 64
!include MUI2.nsh
!include LogicLib.nsh
!define KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\TriggerLine"
Name "Trigger Line"
OutFile "..\release\TriggerLine-Setup.exe"
InstallDir "$LOCALAPPDATA\Programs\Trigger Line"
InstallDirRegKey HKCU "${KEY}" "InstallLocation"
RequestExecutionLevel user
BrandingText "Trigger Line ${VERSION}"
VIProductVersion "${VERSION}.0"
VIAddVersionKey "ProductName" "Trigger Line"
VIAddVersionKey "FileDescription" "Trigger Line setup"
VIAddVersionKey "FileVersion" "${VERSION}"
VIAddVersionKey "LegalCopyright" "Copyright 2026 beef-yogurt"
!define MUI_ICON "..\release\icon.ico"
!define MUI_UNICON "..\release\icon.ico"
!define MUI_WELCOMEFINISHPAGE_BITMAP "setup-side.bmp"
!define MUI_HEADERIMAGE
!define MUI_HEADERIMAGE_RIGHT
!define MUI_HEADERIMAGE_BITMAP "setup-head.bmp"
!define MUI_FINISHPAGE_RUN "$INSTDIR\Trigger Line.exe"
!define MUI_FINISHPAGE_RUN_TEXT "Play now"
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"
!macro CLOSED
  ClearErrors
  ${If} ${FileExists} "$INSTDIR\Trigger Line.exe"
    ${Do}
      ClearErrors
      FileOpen $0 "$INSTDIR\Trigger Line.exe" a
      ${IfNot} ${Errors}
        FileClose $0
        ${ExitDo}
      ${EndIf}
      MessageBox MB_RETRYCANCEL|MB_ICONEXCLAMATION "Trigger Line is running. Close it, then press Retry." /SD IDCANCEL IDRETRY +2
      Abort
    ${Loop}
  ${EndIf}
!macroend
Section
  !insertmacro CLOSED
  SetOutPath "$INSTDIR"
  RMDir /r "$INSTDIR\resources"
  File /r "..\release\win-unpacked\*.*"
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  CreateShortcut "$SMPROGRAMS\Trigger Line.lnk" "$INSTDIR\Trigger Line.exe"
  CreateShortcut "$DESKTOP\Trigger Line.lnk" "$INSTDIR\Trigger Line.exe"
  WriteRegStr HKCU "${KEY}" "DisplayName" "Trigger Line"
  WriteRegStr HKCU "${KEY}" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "${KEY}" "Publisher" "beef-yogurt"
  WriteRegStr HKCU "${KEY}" "DisplayIcon" "$INSTDIR\Trigger Line.exe"
  WriteRegStr HKCU "${KEY}" "InstallLocation" "$INSTDIR"
  WriteRegStr HKCU "${KEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  WriteRegStr HKCU "${KEY}" "QuietUninstallString" '"$INSTDIR\Uninstall.exe" /S'
  WriteRegDWORD HKCU "${KEY}" "NoModify" 1
  WriteRegDWORD HKCU "${KEY}" "NoRepair" 1
SectionEnd
Section "Uninstall"
  !insertmacro CLOSED
  Delete "$SMPROGRAMS\Trigger Line.lnk"
  Delete "$DESKTOP\Trigger Line.lnk"
  RMDir /r "$INSTDIR\resources"
  RMDir /r "$INSTDIR\locales"
  Delete "$INSTDIR\*.dll"
  Delete "$INSTDIR\*.pak"
  Delete "$INSTDIR\*.bin"
  Delete "$INSTDIR\*.dat"
  Delete "$INSTDIR\*.json"
  Delete "$INSTDIR\LICENSE.electron.txt"
  Delete "$INSTDIR\LICENSES.chromium.html"
  Delete "$INSTDIR\Trigger Line.exe"
  Delete "$INSTDIR\Uninstall.exe"
  RMDir "$INSTDIR"
  DeleteRegKey HKCU "${KEY}"
SectionEnd
