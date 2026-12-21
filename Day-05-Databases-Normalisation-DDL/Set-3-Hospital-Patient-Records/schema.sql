-- Day 5 - Set 3: Hospital Patient Records and Clinical Notes (SQL Server 2025)
CREATE DATABASE HospitalRecordsDB;
GO
USE HospitalRecordsDB;
GO

CREATE TABLE Departments (
    department_id INT IDENTITY(1,1) PRIMARY KEY,
    department_name NVARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Doctors (
    doctor_id INT IDENTITY(1,1) PRIMARY KEY,
    doctor_name NVARCHAR(120) NOT NULL,
    department_id INT NOT NULL,
    CONSTRAINT FK_Doctors_Departments FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Patients (
    patient_id INT IDENTITY(1,1) PRIMARY KEY,
    patient_name NVARCHAR(120) NOT NULL,
    address NVARCHAR(250) NOT NULL
);

CREATE TABLE Visits (
    visit_id INT IDENTITY(1,1) PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL CHECK (visit_date <= CAST(GETDATE() AS DATE)),
    diagnosis NVARCHAR(200) NOT NULL,
    prescription NVARCHAR(300) NULL,
    CONSTRAINT FK_Visits_Patients FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    CONSTRAINT FK_Visits_Doctors FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

CREATE TABLE Billing (
    bill_id INT IDENTITY(1,1) PRIMARY KEY,
    visit_id INT NOT NULL UNIQUE,
    bill_amount DECIMAL(10,2) NOT NULL CHECK (bill_amount >= 0),
    status VARCHAR(20) NOT NULL DEFAULT 'Open',
    CONSTRAINT FK_Billing_Visits FOREIGN KEY (visit_id) REFERENCES Visits(visit_id)
);

-- ALTER TABLE demonstrations
ALTER TABLE Patients ADD insurance_id VARCHAR(30) NULL;
-- Rename example: EXEC sp_rename 'Billing', 'PatientBilling';
-- Drop constraint example: ALTER TABLE Billing DROP CONSTRAINT CK__Billing__bill_am...;

