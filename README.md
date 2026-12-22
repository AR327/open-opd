# Open OPD: Outpatient Department Manager

A desktop app for a hospital outpatient department. Managers set up doctors and receptionists, and receptionists book patient appointments. Built as a university team project.

**Stack:** Electron, React, TypeScript, Tailwind CSS, DaisyUI, Microsoft SQL Server

## Screenshots

**Login**

![Login screen](screenshots/login.png)

**Booking an appointment**

![Appointment booking](screenshots/booking.png)

**Managing doctors**

![Doctor list](screenshots/doctors.png)

## What it does
- **Managers** add, view and remove doctors and receptionists.
- **Receptionists** search for a doctor, choose a time from the doctor's timetable, look up the patient by phone number and confirm the booking in four steps.
- A PDF appointment slip is generated for each booking.

## Database
Eight SQL Server tables: `Users`, `Manager`, `Receptionist`, `Doctor`, `Patient`, `Timetable`, `DoctorTimetable` and `Appoinment`. Doctors and time slots have a many-to-many relationship through `DoctorTimetable`, and each appointment links a doctor, a patient and a time slot. The full script is in [`db/open_opd.sql`](db/open_opd.sql).

## Team
- Faiyaz Ahmed Rabbi ([@AR327](https://github.com/AR327))
- Muhammad Naimul Islam ([@KingKon963](https://github.com/Kingkon963))

The project is built on the [electron-react-boilerplate](https://github.com/electron-react-boilerplate/electron-react-boilerplate) template.

## My contribution (Faiyaz)
- Designed the database schema.
- Wrote the SQL queries.
- Built the four-step appointment booking.
- Built the doctor timetable and patient search.
- Set up the Electron, React and TypeScript project.

## Run it locally
You need Node.js (tested with version 20) and SQL Server Express with SQL logins and TCP/IP enabled.

1. Create an empty database named `open_opd` and run `db/open_opd.sql` once.
2. In `src/main/main.ts`, set `user`, `password` and `server` for your SQL Server. If it uses a fixed port, set `server: '127.0.0.1'` and add `port: 1433`.
3. Run `npm install`, then `npm run start`.
4. Sign in with a demo account. The password for both is `demo1234`.

| Role | Phone |
|---|---|
| Manager | `01700000000` |
| Receptionist | `01700000001` |

To test a booking, use the demo patient's phone number, `01700000010`.

## Known limitations
- The manager's statistics page is a mockup with sample numbers.
- Doctor login and nurse management are not built.
- Appointments use weekly time slots, without a calendar date or a check for double bookings.
- Passwords are stored as plain text and queries are built from strings. A real system would need hashed passwords and parameterized queries.

## Project history
This repository was uploaded in December 2026 from a local copy, so it doesn't show the original development history. The original database script and build configuration were missing. They were restored that month, along with a login fix, with assistance from Claude (Anthropic).
