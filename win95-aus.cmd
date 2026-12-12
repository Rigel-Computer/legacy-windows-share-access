@echo off
setlocal
rem ============================================================
rem  win95-aus.cmd  -  Zurueck auf Windows-Standard
rem  Start: Eingabeaufforderung "Als Administrator ausfuehren",
rem         in den Skript-Ordner wechseln, win95-aus.cmd aufrufen
rem
rem  Setzt fest die Windows-Standardwerte (keine Sicherung noetig):
rem    EnablePlainTextPassword = 0
rem    AllowInsecureGuestAuth  = geloescht
rem    LmCompatibilityLevel    = geloescht
rem    SMB1                    = komplett deaktiviert
rem ============================================================

set "LW=X:"
set "KEY_WS=HKLM\SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters"
set "KEY_LSA=HKLM\SYSTEM\CurrentControlSet\Control\Lsa"

net session >nul 2>&1
if errorlevel 1 (
  echo Keine Admin-Rechte.
  echo Eingabeaufforderung per Rechtsklick "Als Administrator ausfuehren" oeffnen
  echo und das Skript dort aufrufen.
  pause
  exit /b 1
)

rem --- Laufwerk trennen -------------------------------------------
net use %LW% /delete /y >nul 2>&1

rem --- Registry auf Windows-Standard ------------------------------
reg add    "%KEY_WS%"  /v EnablePlainTextPassword /t REG_DWORD /d 0 /f >nul
reg delete "%KEY_WS%"  /v AllowInsecureGuestAuth /f >nul 2>&1
reg delete "%KEY_LSA%" /v LmCompatibilityLevel   /f >nul 2>&1
echo Registry-Werte auf Windows-Standard gesetzt.

rem --- SMB1 komplett abschalten -----------------------------------
echo Deaktiviere SMB1 ...
powershell -NoProfile -Command "Disable-WindowsOptionalFeature -Online -FeatureName SMB1Protocol-Client -NoRestart | Out-Null"
powershell -NoProfile -Command "Disable-WindowsOptionalFeature -Online -FeatureName SMB1Protocol -NoRestart | Out-Null"

echo.
echo Fertig. Ein NEUSTART ist noetig, damit alles wirksam wird.
echo.
choice /m "Jetzt neu starten"
if errorlevel 2 exit /b 0
shutdown /r /t 5
exit /b 0
