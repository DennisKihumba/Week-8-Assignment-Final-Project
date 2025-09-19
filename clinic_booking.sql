-- Create the database
CREATE DATABASE  ClinicBookingSystem;

-- Patients Table
CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender ENUM('Male', 'Female', 'Other') NOT NULL,
    phone_number VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE
);

-- Doctors Table
CREATE TABLE Doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialty VARCHAR(50) NOT NULL,
    phone_number VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE
);

-- Appointments Table (One-to-Many: Patient → Appointments, Doctor → Appointments)
CREATE TABLE Appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

-- Treatments Table (Many-to-Many: Appointments ↔ Treatments)
CREATE TABLE Treatments (
    treatment_id INT AUTO_INCREMENT PRIMARY KEY,
    treatment_name VARCHAR(100) NOT NULL,
    description TEXT
);

-- Appointment_Treatments Table (Join Table for Many-to-Many)
CREATE TABLE Appointment_Treatments (
    appointment_id INT NOT NULL,
    treatment_id INT NOT NULL,
    dosage VARCHAR(50),
    PRIMARY KEY (appointment_id, treatment_id),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id),
    FOREIGN KEY (treatment_id) REFERENCES Treatments(treatment_id)
);

-- Billing Table (One-to-One: Appointment → Billing)
CREATE TABLE Billing (
    billing_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT UNIQUE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_status ENUM('Pending', 'Paid', 'Cancelled') DEFAULT 'Pending',
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);
-- Insert Patients
USE ClinicBookingSystem;
INSERT INTO Patients (full_name, date_of_birth, gender, phone_number, email)
VALUES 
('Alice Mwangi', '1990-05-12', 'Female', '0712345678', 'alice@example.com'),
('Brian Otieno', '1985-11-23', 'Male', '0723456789', 'brian@example.com'),
('Cynthia Wanjiku', '2000-02-14', 'Female', '0734567890', 'cynthia@example.com');

-- Insert Doctors
INSERT INTO Doctors (full_name, specialty, phone_number, email)
VALUES 
('Dr. John Kamau', 'Cardiology', '0745678901', 'john.kamau@clinic.com'),
('Dr. Grace Njeri', 'Dermatology', '0756789012', 'grace.njeri@clinic.com');

-- Insert Appointments
INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status)
VALUES 
(1, 1, '2025-09-20 10:00:00', 'Scheduled'),
(2, 2, '2025-09-21 14:30:00', 'Completed'),
(3, 1, '2025-09-22 09:00:00', 'Scheduled');

-- Insert Treatments
INSERT INTO Treatments (treatment_name, description)
VALUES 
('Blood Pressure Check', 'Routine blood pressure monitoring'),
('Skin Allergy Test', 'Patch test for allergic reactions'),
('ECG Scan', 'Electrocardiogram for heart rhythm analysis');

-- Link Treatments to Appointments
INSERT INTO Appointment_Treatments (appointment_id, treatment_id, dosage)
VALUES 
(1, 1, 'Standard'),
(2, 2, 'Mild'),
(2, 3, 'Full Scan');

-- Insert Billing Records
INSERT INTO Billing (appointment_id, amount, payment_status)
VALUES 
(1, 1500.00, 'Pending'),
(2, 2500.00, 'Paid'),
(3, 1800.00, 'Pending');
