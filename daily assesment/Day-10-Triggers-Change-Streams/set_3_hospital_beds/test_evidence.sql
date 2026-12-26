-- Day 10 - Set 3: Multi-Row Overflow Test Evidence
USE HospitalBedsDB;
GO

-- ICU currently has 1/2 beds occupied.
-- Multi-row insert adds 2 more patients -> 3 > 2 -> ENTIRE statement rolls back!
BEGIN TRY
    INSERT INTO dbo.admissions (ward_id, patient_name, status) VALUES
    (1, 'Patient B', 'ADMITTED'),
    (1, 'Patient C', 'ADMITTED');
END TRY
BEGIN CATCH
    SELECT ERROR_NUMBER() AS ErrNo, ERROR_MESSAGE() AS ErrMsg;
END CATCH;

-- Verify ICU still has only 1 ADMITTED patient
SELECT ward_id, COUNT(*) AS occupied_beds FROM dbo.admissions WHERE status = 'ADMITTED' GROUP BY ward_id;
SELECT * FROM dbo.admission_audit;
