# Sicherung und Wiederherstellung

## 1. Überblick
Windows Server Backup ist auf NORD-DC01 installiert. Das Projekt umfasst die Inventarisierung von Sicherungen, die Prüfung von Sicherungsversionen und einen Test der dateibasierten Wiederherstellung.

## 2. Sicherungskonfiguration
- Sicherungsquelle: F:\NORDLICHT
- Ursprüngliches Sicherungsziel: C:
- Sicherungsverzeichnis: C:\WindowsImageBackup
- Sicherungszeitplan: Nicht konfiguriert
- Erfasste Sicherungsversionen: 2

## 3. Sicherungsversionen
| Sicherungszeit | Versions-ID |
|---|---|
| 22. Dezember 2026, 13:07:03 | 12/22/2026-09:37 |
| 22. Dezember 2026, 13:08:32 | 12/22/2026-09:38 |

## 4. Dateibasierter Wiederherstellungstest
Eine Testdatei wurde nach C:\NORDLICHT-BACKUP\FileServer wiederhergestellt.
- Wiederhergestellte Datei: Backup-Recovery-Test.txt
- Wiederherstellungsergebnis: Erfolgreich
- Fehlgeschlagene Dateien: 0
- SHA256-Vergleich: Übereinstimmung
- NTFS-Berechtigungen und Besitzer: Überprüft

SHA256:
358C7B50355A64DC637FE171E3027FDE0C9FA370FE54C32BC61004DDBCC668DA

Dieser Test bestätigt die Wiederherstellung der ausgewählten Datei, nicht die vollständige Wiederherstellung des Servers oder eines Datenträgers.

## 5. Unabhängige Kopie
Am 22. Dezember 2026 wurde das Verzeichnis WindowsImageBackup vom Server über VMware Shared Folders und Robocopy in das Projektverzeichnis auf dem Laptop kopiert.

Ziel: evidence/Backup-Recovery/WindowsImageBackup/

| Prüfung | Ergebnis |
|---|---:|
| Quelldateien | 23 |
| Zieldateien | 23 |
| Quellgröße | 67,12 MB |
| Zielgröße | 67,12 MB |
| Übereinstimmende SHA256-Hashes | 23 |
| Abweichende Dateien | 0 |
| Fehlende Dateien | 0 |

Robocopy wurde ohne fehlgeschlagene Dateien abgeschlossen. Die SHA256-Prüfung bestätigte die Übereinstimmung aller kopierten Dateien mit den Quelldateien.

## 6. Einschränkungen der Sicherung und Wiederherstellung
- Das ursprüngliche Windows-Server-Backup-Ziel befindet sich auf dem Laufwerk C: des Servers.
- Die Kopie befindet sich auf dem Laptop und damit auf einem anderen physischen Datenträger.
- Server und Laptop befinden sich weiterhin in derselben physischen Umgebung.
- Diese Kopie ist keine externe Offsite-Sicherung.
- Es ist keine geplante Sicherungsrichtlinie konfiguriert.
- Eine vollständige Bare-Metal-Wiederherstellung wurde nicht getestet.
- Die ursprüngliche Serversicherung wurde unverändert beibehalten.

## 7. Empfehlungen
1. Einen regelmäßigen Sicherungszeitplan konfigurieren.
2. Eine zusätzliche Kopie auf externem oder netzwerkbasiertem Speicher aufbewahren.
3. Wenn möglich eine externe Offsite-Sicherung einrichten.
4. Regelmäßige Datei- und Systemwiederherstellungstests durchführen.
5. Sicherungsversionen und Speicherkapazität überwachen.

## 8. Zusammenfassung
Das Projekt zeigt eine erfolgreiche dateibasierte Wiederherstellung und das verifizierte Kopieren des vollständigen WindowsImageBackup-Verzeichnisses. Eine vollständige Notfallwiederherstellung und eine Offsite-Sicherung bleiben zukünftige Aufgaben.
