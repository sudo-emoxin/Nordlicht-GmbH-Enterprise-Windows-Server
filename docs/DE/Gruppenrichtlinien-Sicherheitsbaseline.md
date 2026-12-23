# Gruppenrichtlinien und Sicherheitsbaseline

## 1. Domänenkennwortrichtlinie

Die Domänenkennwortrichtlinie wurde konfiguriert und überprüft.

| Einstellung | Wert |
|---|---|
| Mindestkennwortlänge | 12 Zeichen |
| Kennwortverlauf | 24 Kennwörter |
| Kennwortkomplexität | Aktiviert |
| Maximales Kennwortalter | Keine erzwungene regelmäßige Ablauffrist |
| Minimales Kennwortalter | 1 Tag |
| Kontosperrungsschwelle | 10 fehlgeschlagene Anmeldeversuche |
| Dauer der Kontosperrung | 15 Minuten |
| Beobachtungszeitraum | 15 Minuten |

## 2. Sicherheitsbaseline für Arbeitsstationen

GPO: NORDLICHT - Workstation Security Baseline

Ziel-OU:
OU=Workstations,OU=Workstation Infrastructure,DC=nordlicht,DC=test

Folgende Einstellungen wurden konfiguriert:

### Windows-Firewall
- Domänenprofil: Aktiviert
- Privates Profil: Aktiviert
- Öffentliches Profil: Aktiviert

### Benutzerkontensteuerung (UAC)
- EnableLUA: 1
- ConsentPromptBehaviorAdmin: 2
- ConsentPromptBehaviorUser: 0
- PromptOnSecureDesktop: 1

### AutoRun-Schutz
- NoDriveTypeAutoRun: 255
- NoDriveAutoRun: 67108863

## 3. Sicherheitsbaseline für Benutzer

GPO: NORDLICHT - User Security Baseline

Ziel-OU:
OU=User Accounts,DC=nordlicht,DC=test

Folgende Benutzereinstellungen wurden konfiguriert:

| Einstellung | Wert |
|---|---|
| ScreenSaveActive | 1 |
| ScreenSaverIsSecure | 1 |
| ScreenSaveTimeOut | 600 Sekunden |
| SCRNSAVE.EXE | scrnsave.scr |

Der Bildschirmschoner ist aktiviert, ein Kennwortschutz ist erforderlich und die Wartezeit beträgt 10 Minuten.

## 4. GPO-Verknüpfungen

Beide benutzerdefinierten GPOs wurden mit den vorgesehenen Organisationseinheiten verknüpft.

- Link Enabled: True
- Enforced: False
- Link Order: 1

## 5. Validierung

Folgende Punkte wurden überprüft:

- Werte der Domänenkennwortrichtlinie
- Erstellung der benutzerdefinierten GPOs
- GPO-Beschreibungen
- GPO-Verknüpfungen und Ziel-OUs
- Aktivierungs- und Erzwingungsstatus
- Konfigurierte Richtlinien-Registrywerte

Die tatsächliche Anwendung der Richtlinien auf einem Domänenclient steht noch aus.
