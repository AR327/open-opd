USE open_opd;
-- Open OPD database schema (Microsoft SQL Server)
-- Run once on a new, empty database named open_opd.
--
-- The original full script was lost. This version was reconstructed in
-- December 2026 from the queries in queries/queries.ts.
-- All people and phone numbers below are made-up demo data.

-- ---------- Tables ----------

-- Shared login and personal details for all staff.
-- user_type says which table the person belongs to (Manager, Receptionist
-- or Doctor) and user_key holds their id in that table.
CREATE TABLE Users (
  u_id int identity(1, 1) not null unique
  , phone_number varchar(11) primary key
  , first_name varchar(50) not null
  , last_name varchar(50) not null
  , nid varchar(20) not null unique
  , age int
  , gender varchar(10) not null check (gender IN ('male', 'female', 'other'))
  , passcode varchar(50) not null check (LEN(passcode) > 6)
  , joining_date date default (GETDATE())
  , user_type varchar(20) not null check (user_type IN ('receptionist', 'doctor', 'manager'))
  , user_key int not null
  , CONSTRAINT uq_user UNIQUE (user_type, user_key)
);

CREATE TABLE Manager (
  m_id int identity(1, 1) primary key
  , designation varchar(50)
);

CREATE TABLE Receptionist (
  r_id int identity(1, 1) primary key
  , salary decimal(10, 2) not null check (salary >= 0)
  , desk_no int not null
);

CREATE TABLE Doctor (
  d_id int identity(1, 1) primary key
  , speciality varchar(100)
  , consultation_fee decimal(10, 2) not null check (consultation_fee >= 0)
);

CREATE TABLE Patient (
  p_id int identity(1, 1) primary key
  , phone_number varchar(11) not null unique
  , name varchar(100) not null
  , age int
  , gender varchar(10) not null check (gender IN ('male', 'female', 'other'))
);

-- Weekly time slots. t_day: 1 = Saturday ... 7 = Friday (matches the app).
-- t_from and t_to are hours on a 24-hour clock.
CREATE TABLE Timetable (
  time_id int identity(1, 1) primary key
  , t_day int not null check (t_day BETWEEN 1 AND 7)
  , t_from int not null check (t_from BETWEEN 0 AND 23)
  , t_to int not null check (t_to BETWEEN 1 AND 24)
  , CONSTRAINT ck_slot CHECK (t_from < t_to)
  , CONSTRAINT uq_slot UNIQUE (t_day, t_from, t_to)
);

-- Which doctors work in which slots (many-to-many).
CREATE TABLE DoctorTimetable (
  d_id int not null
  , time_id int not null
  , CONSTRAINT pk_doctor_timetable PRIMARY KEY (d_id, time_id)
  , CONSTRAINT fk_dt_doctor FOREIGN KEY (d_id) REFERENCES Doctor (d_id) ON DELETE CASCADE
  , CONSTRAINT fk_dt_time FOREIGN KEY (time_id) REFERENCES Timetable (time_id)
);

-- a_time = time slot, a_by = doctor, a_for = patient.
-- The table name keeps the spelling used in the app's queries.
-- Deleting a doctor also deletes that doctor's appointments.
CREATE TABLE Appoinment (
  a_id int identity(1, 1) primary key
  , a_time int not null
  , a_by int not null
  , a_for int not null
  , CONSTRAINT fk_a_time FOREIGN KEY (a_time) REFERENCES Timetable (time_id)
  , CONSTRAINT fk_a_doctor FOREIGN KEY (a_by) REFERENCES Doctor (d_id) ON DELETE CASCADE
  , CONSTRAINT fk_a_patient FOREIGN KEY (a_for) REFERENCES Patient (p_id)
);

-- ---------- Demo data ----------
-- The ids used below (1, 2, 3...) are correct on a new, empty database.

INSERT INTO Manager (designation) VALUES ('Demo Manager');
INSERT INTO Receptionist (salary, desk_no) VALUES (25000, 1);
INSERT INTO Doctor (speciality, consultation_fee) VALUES ('Cardiology', 1000), ('Medicine', 800);

INSERT INTO Users
  (phone_number, first_name, last_name, nid, age, gender, passcode, user_type, user_key)
VALUES
  ('01700000000', 'Demo', 'Manager', '0000000000', 30, 'male', 'demo1234', 'manager', 1)
  , ('01700000001', 'Demo', 'Receptionist', '0000000001', 27, 'female', 'demo1234', 'receptionist', 1)
  , ('01700000002', 'Demo', 'Cardiologist', '0000000002', 45, 'female', 'demo1234', 'doctor', 1)
  , ('01700000003', 'Demo', 'Physician', '0000000003', 40, 'male', 'demo1234', 'doctor', 2);

INSERT INTO Patient (phone_number, name, age, gender)
VALUES ('01700000010', 'Demo Patient', 35, 'male');

INSERT INTO Timetable (t_day, t_from, t_to)
VALUES (1, 10, 12), (2, 16, 18), (4, 10, 12);

INSERT INTO DoctorTimetable (d_id, time_id)
VALUES (1, 1), (1, 2), (2, 2), (2, 3);