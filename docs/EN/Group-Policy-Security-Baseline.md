# Group Policy and Security Baseline

## 1. Domain Password Policy

The domain password policy was configured and verified.

| Setting | Value |
|---|---|
| Minimum Password Length | 12 characters |
| Password History | 24 passwords |
| Password Complexity | Enabled |
| Maximum Password Age | No forced periodic expiration |
| Minimum Password Age | 1 day |
| Account Lockout Threshold | 10 failed attempts |
| Account Lockout Duration | 15 minutes |
| Lockout Observation Window | 15 minutes |

## 2. Workstation Security Baseline

GPO: NORDLICHT - Workstation Security Baseline

Target OU:
OU=Workstations,OU=Workstation Infrastructure,DC=nordlicht,DC=test

The following settings were configured:

### Windows Firewall
- Domain Profile: Enabled
- Private Profile: Enabled
- Public Profile: Enabled

### User Account Control
- EnableLUA: 1
- ConsentPromptBehaviorAdmin: 2
- ConsentPromptBehaviorUser: 0
- PromptOnSecureDesktop: 1

### AutoRun Protection
- NoDriveTypeAutoRun: 255
- NoDriveAutoRun: 67108863

## 3. User Security Baseline

GPO: NORDLICHT - User Security Baseline

Target OU:
OU=User Accounts,DC=nordlicht,DC=test

The following user settings were configured:

| Setting | Value |
|---|---|
| ScreenSaveActive | 1 |
| ScreenSaverIsSecure | 1 |
| ScreenSaveTimeOut | 600 seconds |
| SCRNSAVE.EXE | scrnsave.scr |

The screen saver is enabled, password protection is required, and the timeout is 10 minutes.

## 4. GPO Link Configuration

Both custom GPOs were linked to their intended organizational units.

- Link Enabled: True
- Enforced: False
- Link Order: 1

## 5. Validation

The following were verified:

- Domain password policy values
- Custom GPO creation
- GPO descriptions
- GPO links and target OUs
- Link enabled and enforcement status
- Configured policy registry values

Actual policy application on a domain-joined Windows client remains pending.
