-- Day 10 - Set 3: Hospital Bed Capacity Control (Schema & Seed Data)
CREATE DATABASE HospitalBedsDB;
GO
USE HospitalBedsDB;
GO

CREATE TABLE dbo.wards (
    ward_id INT IDENTITY(1,1) PRIMARY KEY,
    ward_name NVARCHAR(80) NOT NULL UNIQUE,
    capacity INT NOT NULL CHECK (capacity > 0)
);

CREATE TABLE dbo.admissions (
    admission_id INT IDENTITY(1,1) PRIMARY KEY,
    ward_id INT NOT NULL FOREIGN KEY REFERENCES dbo.wards(ward_id),
    patient_name NVARCHAR(120) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'ADMITTED' CHECK (status IN ('ADMITTED', 'DISCHARGED')),
    admitted_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);

CREATE TABLE dbo.admission_audit (
    audit_id INT IDENTITY(1,1) PRIMARY KEY,
    admission_id INT NOT NULL,
    ward_id INT NOT NULL,
    action_type VARCHAR(10) NOT NULL,
    old_status VARCHAR(20) NULL,
    new_status VARCHAR(20) NULL,
    logged_by NVARCHAR(128) NOT NULL DEFAULT SUSER_SNAME(),
    logged_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);

INSERT INTO dbo.wards (ward_name, capacity) VALUES ('ICU', 2), ('General', 5);
INSERT INTO dbo.admissions (ward_id, patient_name, status) VALUES (1, 'Patient A', 'ADMITTED');
GO
