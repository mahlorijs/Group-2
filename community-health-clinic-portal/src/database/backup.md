# Database backup
```bash
mysqldump -u root -p clinic_portal > backups/clinic_portal_$(date +%F).sql
```
Backups contain personal data: store securely and never commit them.
