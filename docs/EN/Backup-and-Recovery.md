# Backup and Recovery

## 1. Overview
Windows Server Backup is installed on NORD-DC01. The project includes backup inventory, backup version inspection, and file-level recovery validation.

## 2. Backup Configuration
- Backup source: F:\NORDLICHT
- Original backup target: C:
- Backup storage directory: C:\WindowsImageBackup
- Backup schedule: Not configured
- Recorded backup versions: 2

## 3. Backup Versions
| Backup time | Version ID |
|---|---|
| 22 December 2026, 13:07:03 | 12/22/2026-09:37 |
| 22 December 2026, 13:08:32 | 12/22/2026-09:38 |

## 4. File-Level Recovery Test
A test file was restored to C:\NORDLICHT-BACKUP\FileServer.
- Restored file: Backup-Recovery-Test.txt
- Recovery result: Successful
- Failed files: 0
- SHA256 comparison: Match
- NTFS permissions and owner: Verified

SHA256:
358C7B50355A64DC637FE171E3027FDE0C9FA370FE54C32BC61004DDBCC668DA

This test validates recovery of the selected file, not a complete server or volume recovery.

## 5. Independent Copy
On 22 December 2026, the WindowsImageBackup directory was copied from the server to the laptop project repository using VMware Shared Folders and Robocopy.

Destination: evidence/Backup-Recovery/WindowsImageBackup/

| Verification | Result |
|---|---:|
| Source files | 23 |
| Destination files | 23 |
| Source size | 67.12 MB |
| Destination size | 67.12 MB |
| Matching SHA256 hashes | 23 |
| Mismatched files | 0 |
| Missing files | 0 |

Robocopy completed without failed files. SHA256 verification confirmed that every copied file matched its source.

## 6. Recovery and Storage Limitations
- The original Windows Server Backup target is on the server's C: drive.
- The copied backup is stored on the laptop, physically separate from the server disk.
- The server and laptop are still in the same physical environment.
- This copy is not an off-site backup.
- No scheduled backup policy is configured.
- Full bare-metal recovery has not been tested.
- The original server backup was retained unchanged.

## 7. Recommendations
1. Configure a regular backup schedule.
2. Maintain an additional copy on external or network storage.
3. Keep an off-site backup where possible.
4. Perform periodic file and system recovery tests.
5. Monitor backup versions and storage capacity.

## 8. Conclusion
The project demonstrates successful file-level recovery and verified copying of the complete WindowsImageBackup directory. Full disaster recovery and off-site backup remain future tasks.
