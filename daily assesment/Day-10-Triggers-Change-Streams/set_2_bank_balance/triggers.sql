-- Day 10 - Set 2: Set-Based Audit & Guard Triggers (SQL Server 2025)
USE BankGuardDB;
GO

-- 1. AFTER INSERT/UPDATE/DELETE audit trigger on account_transaction (multi-row safe)
CREATE OR ALTER TRIGGER dbo.trg_account_txn_audit
ON dbo.account_transaction
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;
    IF @@NESTLEVEL > 1 RETURN; -- prevent unintended recursive/nested audit loops

    INSERT INTO dbo.account_txn_audit (txn_id, account_id, action_type, old_amount, new_amount, changed_by, changed_at)
    SELECT
        COALESCE(i.txn_id, d.txn_id),
        COALESCE(i.account_id, d.account_id),
        CASE
            WHEN i.txn_id IS NOT NULL AND d.txn_id IS NULL THEN 'INSERT'
            WHEN i.txn_id IS NOT NULL AND d.txn_id IS NOT NULL THEN 'UPDATE'
            ELSE 'DELETE'
        END,
        d.amount,
        i.amount,
        SUSER_SNAME(),
        SYSUTCDATETIME()
    FROM inserted i
    FULL OUTER JOIN deleted d ON i.txn_id = d.txn_id;
END;
GO

-- 2. INSTEAD OF UPDATE trigger on vw_accounts blocking negative SAVINGS balance
CREATE OR ALTER TRIGGER dbo.trg_vw_accounts_no_negative_savings
ON dbo.vw_accounts
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        WHERE i.account_type = 'SAVINGS' AND i.balance < 0
    )
    BEGIN
        THROW 54001, 'Savings account balance cannot be negative. Batch aborted.', 1;
    END

    UPDATE a
    SET a.balance = i.balance
    FROM dbo.accounts a
    INNER JOIN inserted i ON a.account_id = i.account_id;
END;
GO
