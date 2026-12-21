-- Day 8 - Set 1: Bank Funds Transfer with TRY...CATCH, ROLLBACK and SAVEPOINT
DECLARE @FromAccount INT = 1,
        @ToAccount   INT = 2,
        @Amount      DECIMAL(12,2) = 5000.00,
        @Fee         DECIMAL(12,2) = 25.00;

BEGIN TRY
    BEGIN TRAN;

    -- Validate status and balance
    IF NOT EXISTS (
        SELECT 1 FROM accounts
        WHERE account_id = @FromAccount AND status = 'ACTIVE' AND balance >= @Amount
    )
        THROW 50001, 'Source account inactive or insufficient balance.', 1;

    IF NOT EXISTS (
        SELECT 1 FROM accounts
        WHERE account_id = @ToAccount AND status = 'ACTIVE'
    )
        THROW 50002, 'Destination account inactive or missing.', 1;

    UPDATE accounts SET balance = balance - @Amount WHERE account_id = @FromAccount;
    UPDATE accounts SET balance = balance + @Amount WHERE account_id = @ToAccount;

    -- Savepoint before fee posting so fee failure rolls back only the fee
    SAVE TRAN BeforeFee;
    UPDATE accounts SET balance = balance - @Fee WHERE account_id = @FromAccount;

    -- Simulate conditional fee rollback if balance dips below minimum
    IF (SELECT balance FROM accounts WHERE account_id = @FromAccount) < 0
        ROLLBACK TRAN BeforeFee;

    COMMIT TRAN;
    PRINT 'Transfer committed successfully.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRAN;
    THROW;
END CATCH;

