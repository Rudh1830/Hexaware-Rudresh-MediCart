-- Day 5 - Set 3: Seed Data & Queries
USE HospitalRecordsDB;
GO

INSERT INTO Departments (department_name) VALUES ('Cardiology'), ('Orthopaedics'), ('Pediatrics');
INSERT INTO Doctors (doctor_name, department_id) VALUES ('Dr. Rao', 1), ('Dr. Singh', 2), ('Dr. Iyer', 3);
INSERT INTO Patients (patient_name, address, insurance_id) VALUES ('Arun Kumar', 'Chennai', 'INS-101'), ('Divya Nair', 'Kochi', NULL);
INSERT INTO Visits (patient_id, doctor_id, visit_date, diagnosis, prescription) VALUES
(1, 1, CAST(GETDATE() AS DATE), 'Hypertension', 'Amlodipine 5mg'),
(2, 3, CAST(GETDATE() AS DATE), 'Viral Fever', 'Paracetamol');
INSERT INTO Billing (visit_id, bill_amount) VALUES (1, 1500.00), (2, 600.00);

SELECT p.patient_name, v.visit_date, v.diagnosis
FROM Visits v JOIN Patients p ON v.patient_id = p.patient_id
WHERE MONTH(v.visit_date) = MONTH(GETDATE()) AND YEAR(v.visit_date) = YEAR(GETDATE());

SELECT d.doctor_name, dep.department_name
FROM Doctors d JOIN Departments dep ON d.department_id = dep.department_id
WHERE dep.department_name LIKE 'Cardio%';

