-- Day 9 - Set 3: Stored Procedure, Scalar Function & iTVF
USE TelecomPrepaidDB;
GO

CREATE OR ALTER PROCEDURE dbo.usp_Recharge
    @SubscriberId INT,
    @PlanId       INT,
    @Amount       DECIMAL(10,2),
    @NewBalance   DECIMAL(10,2) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @MinAmount DECIMAL(10,2), @Validity INT;

    BEGIN TRY
        BEGIN TRAN;

        SELECT @MinAmount = min_recharge, @Validity = validity_days
        FROM dbo.Plans WHERE plan_id = @PlanId;

        IF @MinAmount IS NULL THROW 53001, 'Invalid plan selected.', 1;
        IF @Amount < @MinAmount THROW 53002, 'Recharge amount below plan minimum.', 1;

        UPDATE dbo.Subscribers
        SET balance = balance + @Amount,
            plan_id = @PlanId,
            expiry_date = DATEADD(DAY, @Validity,
                CASE WHEN expiry_date > CAST(GETDATE() AS DATE) THEN expiry_date ELSE CAST(GETDATE() AS DATE) END)
        WHERE subscriber_id = @SubscriberId AND plan_type = 'PREPAID';

        IF @@ROWCOUNT = 0 THROW 53003, 'Prepaid subscriber not found.', 1;

        INSERT INTO dbo.RechargeHistory (subscriber_id, plan_id, amount)
        VALUES (@SubscriberId, @PlanId, @Amount);

        SELECT @NewBalance = balance FROM dbo.Subscribers WHERE subscriber_id = @SubscriberId;

        COMMIT TRAN;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRAN;
        THROW;
    END CATCH
END;
GO

-- Scalar function: Validity days left
CREATE OR ALTER FUNCTION dbo.fn_ValidityDaysLeft (@SubscriberId INT)
RETURNS INT
AS
BEGIN
    DECLARE @Days INT;
    SELECT @Days = DATEDIFF(DAY, CAST(GETDATE() AS DATE), expiry_date)
    FROM dbo.Subscribers WHERE subscriber_id = @SubscriberId;
    RETURN CASE WHEN @Days < 0 THEN 0 ELSE @Days END;
END;
GO

-- Table-valued function: Last 5 recharges
CREATE OR ALTER FUNCTION dbo.fn_LastFiveRecharges (@SubscriberId INT)
RETURNS TABLE
AS
RETURN (
    SELECT TOP 5 recharge_id, plan_id, amount, recharged_at
    FROM dbo.RechargeHistory
    WHERE subscriber_id = @SubscriberId
    ORDER BY recharged_at DESC
);
GO

-- Verification
DECLARE @Bal DECIMAL(10,2);
EXEC dbo.usp_Recharge @SubscriberId = 1, @PlanId = 1, @Amount = 199.00, @NewBalance = @Bal OUTPUT;
SELECT @Bal AS UpdatedBalance, dbo.fn_ValidityDaysLeft(1) AS DaysLeft;
SELECT * FROM dbo.fn_LastFiveRecharges(1);
