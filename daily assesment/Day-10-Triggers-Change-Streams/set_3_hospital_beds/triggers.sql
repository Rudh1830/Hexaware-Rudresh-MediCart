-- Day 10 - Set 3: Capacity Guard & Audit Triggers (SQL Server 2025)
USE HospitalBedsDB;
GO

-- 1. Capacity guard trigger (multi-row safe)
CREATE OR ALTER TRIGGER dbo.trg_admissions_capacity_guard
ON dbo.admissions
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT w.ward_id
        FROM dbo.wards w
        INNER JOIN (
            SELECT DISTINCT ward_id FROM inserted WHERE status = 'ADMITTED'
        ) chk ON w.ward_id = chk.ward_id
        OUTER APPLY (
            SELECT COUNT(*) AS occupied_beds
            FROM dbo.admissions a
            WHERE a.ward_id = w.ward_id AND a.status = 'ADMITTED'
        ) occ
        WHERE occ.occupied_beds > w.capacity
    )
    BEGIN
        THROW 55001, 'Admission blocked: ward bed capacity exceeded.', 1;
    END
END;
GO

-- 2. AFTER INSERT/UPDATE/DELETE audit trigger
CREATE OR ALTER TRIGGER dbo.trg_admissions_audit
ON dbo.admissions
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;
    IF @@NESTLEVEL > 1 RETURN;

    INSERT INTO dbo.admission_audit (admission_id, ward_id, action_type, old_status, new_status, logged_by, logged_at)
    SELECT
        COALESCE(i.admission_id, d.admission_id),
        COALESCE(i.ward_id, d.ward_id),
        CASE
            WHEN i.admission_id IS NOT NULL AND d.admission_id IS NULL THEN 'INSERT'
            WHEN i.admission_id IS NOT NULL AND d.admission_id IS NOT NULL THEN 'UPDATE'
            ELSE 'DELETE'
        END,
        d.status,
        i.status,
        SUSER_SNAME(),
        SYSUTCDATETIME()
    FROM inserted i
    FULL OUTER JOIN deleted d ON i.admission_id = d.admission_id;
END;
GO
