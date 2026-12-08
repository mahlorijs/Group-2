# Community Health Clinic Appointment and Information Portal

A secure, accessible web portal where patients book and manage clinic appointments and read reliable health information, and where clinic staff manage daily bookings.

**Methodology:** SDLC (state chosen model: Waterfall / Agile-Scrum / Iterative) with Git version control
**Due:** Monday, 14 December 2026

> **Data rule:** Use ONLY fictional test data. Never place real patient information or real passwords in this repository or database.

## Team
| Name | Student No. | Role | GitHub |
| --- | --- | --- | --- |
| | | Project Manager / Scrum Master | |
| | | Business Analyst | |
| | | UI/UX Designer | |
| | | Developer | |
| | | Tester / Documentation Lead | |

## Tools
HTML, plain CSS, JavaScript, MySQL, Python (Flask), Git & GitHub.

## Repository layout
```
docs/     SDLC documents, privacy/security documents, group records
src/      Flask app, database scripts, daily reminder and CSV export scripts
design/   Wireframes, mockups, diagrams (ERD, DFD, architecture)
tests/    Test plan, test cases, security checks, bug log, UAT evidence
```

## How to run the site
```bash
# 1. Clone and enter the project
git clone <repo-url> && cd community-health-clinic-portal/src

# 2. Create a virtual environment and install dependencies
python -m venv venv
source venv/bin/activate          # Windows: venv\Scripts\activate
pip install -r requirements.txt

# 3. Create the database (fictional seed data only)
mysql -u root -p < database/schema.sql
mysql -u root -p clinic_portal < database/seed.sql

# 4. Configure (copy and edit; never commit .env)
cp .env.example .env

# 5. Run
python run.py
```
Open http://127.0.0.1:5000

## Helper scripts
```bash
python scripts/daily_reminders.py          # tomorrow's appointments -> output/reminders_YYYY-MM-DD.txt
python scripts/export_daily_appointments.py # today's appointments   -> exports/appointments_YYYY-MM-DD.csv
```
Schedule the reminder script once a day (cron / Task Scheduler).

## Git workflow
- `main` - stable only, no direct commits
- `develop` - integration branch
- `feature/<name>` - one branch per feature (e.g. `feature/appointment-booking`, `feature/staff-dashboard`)
- Merge into `develop` via pull request reviewed by at least one other member.
- Every member commits under their own account, with clear messages.
