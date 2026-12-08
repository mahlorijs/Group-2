-- Community Health Clinic Portal schema (refine into your final ERD)
CREATE DATABASE IF NOT EXISTS clinic_portal;
USE clinic_portal;

CREATE TABLE User (
  UserID       INT AUTO_INCREMENT PRIMARY KEY,
  Name         VARCHAR(100) NOT NULL,
  Email        VARCHAR(150) NOT NULL UNIQUE,
  Phone        VARCHAR(20),
  PasswordHash VARCHAR(255) NOT NULL,
  Role         ENUM('patient','staff','admin') NOT NULL DEFAULT 'patient'
);

CREATE TABLE Patient (
  PatientID   INT AUTO_INCREMENT PRIMARY KEY,
  UserID      INT NOT NULL UNIQUE,
  DateOfBirth DATE NOT NULL,
  FOREIGN KEY (UserID) REFERENCES User(UserID) ON DELETE CASCADE
);

CREATE TABLE Doctor (
  DoctorID    INT AUTO_INCREMENT PRIMARY KEY,
  UserID      INT NULL,
  Name        VARCHAR(100) NOT NULL,
  Speciality  VARCHAR(100),
  Photo       VARCHAR(255),
  WorkingDays SET('Mon','Tue','Wed','Thu','Fri','Sat','Sun') NOT NULL,
  StartTime   TIME NOT NULL,
  EndTime     TIME NOT NULL,
  FOREIGN KEY (UserID) REFERENCES User(UserID) ON DELETE SET NULL
);

CREATE TABLE Service (
  ServiceID   INT AUTO_INCREMENT PRIMARY KEY,
  ServiceName VARCHAR(100) NOT NULL UNIQUE,
  Description TEXT
);

CREATE TABLE Appointment (
  AppointmentID INT AUTO_INCREMENT PRIMARY KEY,
  PatientID     INT NOT NULL,
  DoctorID      INT NOT NULL,
  ServiceID     INT NOT NULL,
  Date          DATE NOT NULL,
  Time          TIME NOT NULL,
  Status        ENUM('Booked','Completed','Cancelled') NOT NULL DEFAULT 'Booked',
  IsWalkIn      BOOLEAN NOT NULL DEFAULT FALSE,
  FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
  FOREIGN KEY (DoctorID)  REFERENCES Doctor(DoctorID),
  FOREIGN KEY (ServiceID) REFERENCES Service(ServiceID)
);
-- Double-booking protection. NOTE: this also blocks re-booking a slot after a cancellation.
-- Decide as a group: delete cancelled rows, or replace with a generated "active slot" column
-- (e.g. ActiveSlot = IF(Status='Cancelled', NULL, CONCAT(DoctorID,Date,Time)) with UNIQUE on it).
ALTER TABLE Appointment ADD CONSTRAINT uq_doctor_slot UNIQUE (DoctorID, Date, Time);

CREATE TABLE HealthArticle (
  ArticleID  INT AUTO_INCREMENT PRIMARY KEY,
  Title      VARCHAR(150) NOT NULL,
  Category   ENUM('Child health','Nutrition','Chronic illness','Mental health','Sexual health','Hygiene') NOT NULL,
  Content    TEXT NOT NULL,
  DatePosted DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE FAQ (
  FAQID    INT AUTO_INCREMENT PRIMARY KEY,
  Question VARCHAR(255) NOT NULL,
  Answer   TEXT NOT NULL
);

CREATE TABLE Announcement (
  AnnouncementID INT AUTO_INCREMENT PRIMARY KEY,
  Title          VARCHAR(150) NOT NULL,
  Body           TEXT NOT NULL,
  DatePosted     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);
