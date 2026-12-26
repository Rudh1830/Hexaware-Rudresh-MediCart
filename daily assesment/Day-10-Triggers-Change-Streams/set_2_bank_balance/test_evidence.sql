-- Day 10 - Set 2: Test Evidence (5-row batch with 1 violation)
USE BankGuardDB;
GO

-- Audit trigger tests
INSERT INTO dbo.account_transaction (account_id, amount) VALUES (1, 500.00), (2, -200.00);
UPDATE dbo.account_transaction SET amount = 600.00 WHERE txn_id = 1;
DELETE FROM dbo.account_transaction WHERE txn_id = 2;
SELECT * FROM dbo.account_txn_audit;

-- 5-row batch update on vw_accounts: ACC-104 (SAVINGS) violates >= 0 rule -> whole batch throws & rolls back
BEGIN TRY
    UPDATE dbo.vw_accounts
    SET balance = CASE account_no
        WHEN 'ACC-101' THEN 4500.00
        WHEN 'ACC-102' THEN 1000.00
        WHEN 'ACC-103' THEN -500.00  -- Allowed: CURRENT account
        WHEN 'ACC-104' THEN -100.00  -- Violation: SAVINGS account < 0
        WHEN 'ACC-105' THEN 2500.00
    END
    WHERE account_no IN ('ACC-101', 'ACC-102', 'ACC-103', 'ACC-104', 'ACC-105');
END TRY
BEGIN CATCH
    SELECT ERROR_NUMBER() AS ErrNo, ERROR_MESSAGE() AS ErrMsg;
END CATCH;

-- Verify all 5 balances remained unchanged
SELECT * FROM dbo.accounts;
