# Security Checks

| ID | Check | Expected | Actual | Pass/Fail |
| --- | --- | --- | --- | --- |
| SC-001 | Patient A opens Patient B's appointment URL | Access denied | | |
| SC-002 | Patient opens /staff or /admin pages | Access denied | | |
| SC-003 | SQL injection in login and search fields | Rejected / no effect | | |
| SC-004 | Session expires after inactivity | Auto logout | | |
| SC-005 | Passwords stored hashed | Hash in database | | |
