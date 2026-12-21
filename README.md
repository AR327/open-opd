# Open OPD: Outpatient Department Manager

A desktop app for a hospital outpatient department, where managers set up doctors and receptionists and receptionists book patient appointments. Built as a university team project.

**Stack:** Electron, React, TypeScript, Tailwind CSS, DaisyUI, Microsoft SQL Server

## What it does
- **Managers:** add, view and remove doctors and receptionists, and see statistics on a dashboard.
- **Receptionists:** search doctors and patients, view doctor timetables, and book an appointment in four steps.
- A PDF appointment slip is generated for each booking.

[Add 2-3 screenshots here: login, appointment booking, manager dashboard]

## Team
- Faiyaz Ahmed Rabbi ([@AR327](https://github.com/AR327))
- [Muhammad Naimul Islam ([@KingKon963](http://github.com/Kingkon963))]

The project is built on the electron-react-boilerplate template.

## My contribution (Faiyaz)
- Designed the database schema.
- Wrote the SQL queries.
- Built the four-step appointment booking.
- Built the doctor timetable and patient search.
- Set up the Electron, React and TypeScript project.

This repository was uploaded in December 2026 from my local copy of the project, so it has a single commit and doesn't show the original development history.

## Run it locally
1. Install Node.js 16.17 (LTS) and SQL Server with SQL Server Management Studio.
2. Create a database named `open_opd` and run `db/open_opd.sql`.
3. Set your database user, password and server in `src/main/main.ts` (these are placeholders, not real credentials).
4. Run `npm install`, then `npm run start`.
5. Sign in with the demo manager account: phone `01700000000`, password `demo1234`.