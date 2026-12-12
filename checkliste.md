# To-do: Zugriff auf den Windows-95-Rechner

**Ziel-Rechner:** 192.168.178.25, Freigabe `C`
**Datum:** ____________

> **Hinweis:** Der Zugriff auf einen Windows-95-Rechner erfordert Änderungen an diesem Windows-10/11-System: SMB1-Client wird aktiviert, drei Registry-Werte werden gesetzt. `win95-aus.cmd` setzt alles fest auf den Windows-Standard zurück - eigene Werte, die vorher abwichen, müssen danach selbst wieder eingetragen werden (deshalb Schritt 1 notieren). Solange der Zugang aktiv ist, ist der Rechner schlechter geschützt. Deshalb: Zweitrechner verwenden, Ist-Zustand notieren, nach der Arbeit vollständig zurückbauen (Schritt 4 und 5).

---

## 1. Vorbereitung und Ist-Zustand notieren

- [ ] Dateien `win95-an.cmd` und `win95-aus.cmd` in einen festen Ordner legen (z. B. `C:\Tools\Win95`)
- [ ] Windows-95-Rechner einschalten und hochfahren lassen
- [ ] Am Win95-Rechner prüfen: Freigabe vorhanden? Wie heißt sie genau? Passwort?
  - Freigabename: ____________
  - Passwort (falls gesetzt): ____________
  - Rechnername (Systemsteuerung → Netzwerk → Identifikation): ____________
- [ ] Erreichbarkeit testen (Eingabeaufforderung am Win10-PC):
  ```cmd
  ping 192.168.178.25
  ```
  - Ergebnis: ☐ Antwort  ☐ keine Antwort
- [ ] Eigene IP am Win10-PC prüfen (`ipconfig`), muss 192.168.178.x (bzw. im selben Netz wie der 95er) sein
  - Eigene IP: ____________
- [ ] Ist-Zustand der Registry notieren (Eingabeaufforderung **als Administrator**):
  ```cmd
  reg query "HKLM\SYSTEM\CurrentControlSet\Control\Lsa" /v LmCompatibilityLevel
  reg query "HKLM\SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters"
  ```
  - LmCompatibilityLevel: ☐ nicht vorhanden  ☐ Wert: ______
  - EnablePlainTextPassword: ☐ nicht vorhanden  ☐ Wert: ______
  - AllowInsecureGuestAuth: ☐ nicht vorhanden  ☐ Wert: ______
  - RequireSecuritySignature (muss 0 sein, sonst klappt nichts): ______
- [ ] Ist-Zustand SMB1 notieren (PowerShell **als Administrator**):
  ```powershell
  Get-WindowsOptionalFeature -Online -FeatureName SMB1Protocol*
  ```
  - SMB1Protocol: ☐ Disabled  ☐ Enabled
  - SMB1Protocol-Client: ☐ Disabled  ☐ Enabled
- [ ] Prüfen, ob Laufwerk X: frei ist (`net use`)

## 2. Zugang einschalten

**Wichtig:** Skripte nicht per Rechtsklick auf die `.cmd` starten (funktioniert nicht zuverlässig), sondern so:

- [ ] Startmenü → „cmd“ eintippen → Rechtsklick auf **Eingabeaufforderung** → „Als Administrator ausführen“
- [ ] In den Skript-Ordner wechseln und Skript aufrufen:
  ```cmd
  cd /d C:\Tools\Win95
  win95-an.cmd
  ```
- [ ] Neustart bestätigen
- [ ] Nach dem Neustart wieder Eingabeaufforderung **als Administrator** öffnen und `win95-an.cmd` **nochmal** aufrufen
- [ ] Explorer-Fenster mit `\\192.168.178.25\C` öffnet sich
  - **Achtung:** X: taucht im Explorer **nicht** als Laufwerk auf - das ist normal. Einfach das geöffnete Explorer-Fenster benutzen (ggf. in der Taskleiste suchen).
  - Ergebnis: ☐ klappt  ☐ Fehlermeldung: ______________________

**Falls es nicht klappt:**
- [ ] Systemfehler 1202 → Laufwerksbuchstabe belegt, in beiden Skripten `set "LW=X:"` ändern
- [ ] Freigabename im Skript prüfen (`set "W95SHARE=C"`)
- [ ] NetBIOS über TCP/IP am Netzwerkadapter aktivieren (IPv4 → Erweitert → WINS)
- [ ] `lmhosts`-Eintrag anlegen und per Rechnername verbinden

## 3. Arbeiten und Daten sichern

- [ ] Daten bzw. das komplette Programmverzeichnis vom 95er auf den Win10-PC kopieren
  - Quellordner auf dem 95er: ____________
  - Zielordner auf dem Win10-PC: ____________
- [ ] Kopie stichprobenartig prüfen (Dateianzahl und -größe vergleichen, einige Dateien öffnen)
- [ ] Zusätzlich auf externen Datenträger oder ins Backup sichern
- [ ] Eigentliche Arbeit erledigen: ______________________

## 4. Zugang wieder ausschalten

- [ ] Alle Explorer-Fenster auf `\\192.168.178.25\C` schließen
- [ ] Eingabeaufforderung **als Administrator** öffnen und aufrufen:
  ```cmd
  cd /d C:\Tools\Win95
  win95-aus.cmd
  ```
- [ ] Neustart bestätigen

## 5. Rückbau kontrollieren

- [ ] Registry erneut abfragen (gleiche Befehle wie in Schritt 1). Erwartet (Windows-Standard):
  - EnablePlainTextPassword = 0x0
  - AllowInsecureGuestAuth = nicht vorhanden
  - LmCompatibilityLevel = nicht vorhanden
  - ☐ stimmt  ☐ weicht von den Notizen aus Schritt 1 ab → eigenen Wert von Hand wieder eintragen
- [ ] SMB1 erneut abfragen (gleicher Befehl wie in Schritt 1). Erwartet: beide **Disabled**
  - ☐ stimmt
- [ ] Falls NetBIOS oder `lmhosts` manuell geändert wurde: zurückgesetzt
- [ ] Win95-Rechner ordentlich herunterfahren

---

## Notizen

&nbsp;

&nbsp;

&nbsp;
