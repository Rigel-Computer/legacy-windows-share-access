@echo off
setlocal
rem ============================================================
rem  win95-an.cmd  -  Zugriff auf Windows-95-Freigabe einschalten
rem  Start: Eingabeaufforderung "Als Administrator ausfuehren",
rem         in den Skript-Ordner wechseln, win95-an.cmd aufrufen
rem
rem  Aendert: SMB1-Client wird aktiviert, 3 Registry-Werte
rem  werden gesetzt. Schreibt keine Dateien.
rem  Rueckbau auf Windows-Standard mit win95-aus.cmd.
rem ============================================================

set "W95IP=192.168.178.25"
set "W95SHARE=C"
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

rem --- Registry-Werte setzen --------------------------------------
reg add "%KEY_WS%" /v EnablePlainTextPassword /t REG_DWORD /d 1 /f >nul
reg add "%KEY_WS%" /v AllowInsecureGuestAuth  /t REG_DWORD /d 1 /f >nul
reg add "%KEY_LSA%" /v LmCompatibilityLevel   /t REG_DWORD /d 1 /f >nul
echo Registry-Werte gesetzt.

rem --- SMB1-Client pruefen / aktivieren ---------------------------
set "STATE="
for /f %%s in ('powershell -NoProfile -Command "(Get-WindowsOptionalFeature -Online -FeatureName SMB1Protocol-Client).State"') do set "STATE=%%s"

if /i "%STATE%"=="Enabled" (
  echo SMB1-Client ist aktiv. Verbinde Freigabe ...
  net use %LW% /delete /y >nul 2>&1
  net use %LW% \\%W95IP%\%W95SHARE% /persistent:no
  if errorlevel 1 (
    echo.
    echo Verbindung fehlgeschlagen. Freigabename, Passwort und NetBIOS ueber TCP/IP pruefen.
  ) else (
    echo.
    echo Hinweis: %LW% ist nur in Admin-Fenstern sichtbar.
    echo Im Explorer wird die Freigabe direkt geoeffnet: \\%W95IP%\%W95SHARE%
    explorer \\%W95IP%\%W95SHARE%
  )
  pause
  exit /b 0
)

echo Aktiviere SMB1-Client ...
powershell -NoProfile -Command "Enable-WindowsOptionalFeature -Online -FeatureName SMB1Protocol-Client -All -NoRestart | Out-Null"

echo.
echo Fertig. Ein NEUSTART ist noetig.
echo Danach wieder eine Eingabeaufforderung als Administrator oeffnen
echo und win95-an.cmd nochmal aufrufen - dann wird die Freigabe verbunden.
echo.
choice /m "Jetzt neu starten"
if errorlevel 2 exit /b 0
shutdown /r /t 5
exit /b 0
