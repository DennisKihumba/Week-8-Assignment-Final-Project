Clinic Booking System – Relational Database Project
📌 Objective
This project implements a full-featured relational database for a clinic booking system using MySQL. It models real-world entities such as patients, doctors, appointments, treatments, and billing, with proper relationships and constraints.

📂 Deliverables
clinic_booking.sql — SQL script containing:

CREATE DATABASE statement

CREATE TABLE statements

Primary and foreign key constraints

Relationship definitions

🧱 Schema Overview
1. Patients
Stores patient details.

patient_id (PK)

full_name, date_of_birth, gender

phone_number, email (unique)

2. Doctors
Stores doctor profiles and specialties.

doctor_id (PK)

full_name, specialty

phone_number, email (unique)

3. Appointments
Links patients and doctors with scheduled visits.

appointment_id (PK)

patient_id, doctor_id (FK)

appointment_date, status

Relationship:

One-to-Many: A patient or doctor can have multiple appointments.

4. Treatments
Catalog of available treatments.

treatment_id (PK)

treatment_name, description

5. Appointment_Treatments
Join table for treatments given during appointments.

Composite PK: appointment_id, treatment_id

dosage

Relationship:

Many-to-Many: An appointment can include multiple treatments.

6. Billing
Tracks payment details for each appointment.

billing_id (PK)

appointment_id (FK, unique)

amount, payment_status

Relationship:

One-to-One: Each appointment has one billing record.

🔧 How to Use
Open MySQL Workbench or CLI.

Run the script:

sql
SOURCE clinic_booking.sql;
The database ClinicBookingSystem will be created with all tables and constraints.

✅ Features
Realistic healthcare schema

Proper use of PRIMARY KEY, FOREIGN KEY, UNIQUE, ENUM

Supports scheduling, treatment tracking, and billing

Easily extendable for authentication, reporting, or web integration

💡 Next Steps
Populate with sample data using INSERT statements
Build a Flask or Django app to interact with the database

Add stored procedures or triggers for automation
