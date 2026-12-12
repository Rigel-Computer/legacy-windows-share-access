# legacy-windows-share-access

Zugriff von Windows 10/11 auf Netzwerkfreigaben alter Windows-Versionen - Skripte zum Ein- und Ausschalten plus Checkliste.

Begleitmaterial zum Medium-Artikel **„Auf ältere Windows-Versionen im Netzwerk zugreifen: So geht's"**:
https://medium.com/rigel-computer-com/auf-%C3%A4ltere-windows-versionen-im-netzwerk-zugreifen-so-gehts-3b3ac18edc28?sharedUserId=rigel-computer

## Worum es geht

Windows 10 und 11 haben abgeschaltet, was alte Windows-Versionen für Netzwerkfreigaben brauchen: SMB1, Klartext-Passwörter und die alte LM-Anmeldung. Die Skripte schalten das für die Dauer des Zugriffs wieder ein und danach zurück auf den Windows-Standard.

**Getestet:** Windows 10 → Windows 95.
**Ungeprüft:** alle anderen Kombinationen, insbesondere Windows 11 24H2. Details im Artikel, Abschnitt „Ungeprüft".

## ⚠️ Vorher lesen

Die Skripte ändern das eigene System:

- Das Windows-Feature „SMB 1.0/CIFS-Client" wird aktiviert.
- Drei Registry-Werte unter `HKEY_LOCAL_MACHINE` werden gesetzt.
- Ein- und Ausschalten erfordern jeweils einen Neustart.

Solange der Zugang aktiv ist, ist der Rechner weniger gut geschützt. `win95-aus.cmd` setzt die Werte fest auf den Windows-Standard - wer vorher eigene Werte gesetzt hatte, muss sie danach selbst wieder eintragen. **Empfehlung:** einen Zweitrechner verwenden, vorher den Ist-Zustand notieren (siehe Checkliste), nach der Arbeit vollständig zurückbauen.

Nutzung auf eigenes Risiko.

## Dateien

| Datei           | Zweck                                                                                             |
| --------------- | ------------------------------------------------------------------------------------------------- |
| `win95-an.cmd`  | SMB1-Client aktivieren, Registry-Werte setzen, Freigabe verbinden                                 |
| `win95-aus.cmd` | Alles zurück auf Windows-Standard, SMB1 komplett aus                                              |
| `checkliste.md` | Ablauf zum Abhaken: Ist-Zustand notieren, einschalten, Daten sichern, ausschalten, Rückbau prüfen |

## Anpassen

Oben in `win95-an.cmd` die eigenen Werte eintragen:

```cmd
set "W95IP=192.168.178.25"
set "W95SHARE=C"
set "LW=X:"
```

Ist der Laufwerksbuchstabe schon belegt (Systemfehler 1202), in **beiden** Skripten `set "LW=X:"` ändern.

## Benutzung

Nicht per Rechtsklick auf die `.cmd`-Datei starten - das läuft nicht zuverlässig. Stattdessen:

1. Eingabeaufforderung per Rechtsklick „Als Administrator ausführen" öffnen.
2. In den Ordner mit den Skripten wechseln und `win95-an.cmd` aufrufen:
   ```cmd
   cd /d C:\Tools\Win95
   win95-an.cmd
   ```
3. Neustart bestätigen.
4. Nach dem Neustart wieder eine Admin-Eingabeaufforderung öffnen und `win95-an.cmd` **noch einmal** aufrufen. Die Freigabe öffnet sich direkt im Explorer.
5. Daten sichern.
6. `win95-aus.cmd` in einer Admin-Eingabeaufforderung aufrufen, Neustart bestätigen.

**Hinweis:** Der Laufwerksbuchstabe erscheint im normalen Explorer nicht - das Admin-Fenster verbindet ihn nur für sich selbst. Einfach das Explorer-Fenster benutzen, das sich mit `\\IP\Freigabe` öffnet.

## Was `win95-aus.cmd` setzt

| Wert                      | Nach dem Rückbau |
| ------------------------- | ---------------- |
| `EnablePlainTextPassword` | 0                |
| `AllowInsecureGuestAuth`  | gelöscht         |
| `LmCompatibilityLevel`    | gelöscht         |
| SMB1 (Client und Server)  | deaktiviert      |

## Lizenz
