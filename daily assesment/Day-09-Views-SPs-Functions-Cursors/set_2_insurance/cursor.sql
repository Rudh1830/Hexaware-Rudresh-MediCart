-- Day 9 - Set 2: Cursor vs Set-Based Lapse Update
USE InsuranceRenewalDB;
GO

-- A. Cursor-based approach
SET NOCOUNT ON;
DECLARE @PolicyId INT;

DECLARE lapse_cur CURSOR LOCAL FAST_FORWARD FOR
    SELECT policy_id FROM dbo.Policies
    WHERE status = 'ACTIVE' AND due_date < CAST(GETDATE() AS DATE);

OPEN lapse_cur;
FETCH NEXT FROM lapse_cur INTO @PolicyId;

WHILE @@FETCH_STATUS = 0
BEGIN
    UPDATE dbo.Policies SET status = 'Lapsed' WHERE policy_id = @PolicyId;
    INSERT INTO dbo.RenewalAudit (policy_id, action_type, old_status, new_status)
    VALUES (@PolicyId, 'LAPSE_CURSOR', 'ACTIVE', 'Lapsed');
    FETCH NEXT FROM lapse_cur INTO @PolicyId;
END

CLOSE lapse_cur;
DEALLOCATE lapse_cur;
GO

-- B. Set-based rewrite (preferred)
UPDATE p
SET p.status = 'Lapsed'
OUTPUT inserted.policy_id, 'LAPSE_SET', deleted.status, inserted.status
INTO dbo.RenewalAudit (policy_id, action_type, old_status, new_status)
FROM dbo.Policies p
WHERE p.status = 'ACTIVE' AND p.due_date < CAST(GETDATE() AS DATE);
GO

SELECT * FROM dbo.RenewalAudit;
