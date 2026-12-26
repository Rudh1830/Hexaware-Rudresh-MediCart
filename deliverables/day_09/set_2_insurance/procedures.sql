-- Day 9 - Set 2: Stored Procedure, Scalar Function & iTVF
USE InsuranceRenewalDB;
GO

-- Scalar function: No-Claim Bonus discount (5% per claim-free year, capped at 25%)
CREATE OR ALTER FUNCTION dbo.fn_PremiumWithNoClaimDiscount (
    @BasePremium DECIMAL(10,2),
    @NoClaimYears INT
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @DiscountPct DECIMAL(5,2) = CASE WHEN @NoClaimYears * 0.05 > 0.25 THEN 0.25 ELSE @NoClaimYears * 0.05 END;
    RETURN ROUND(@BasePremium * (1 - @DiscountPct), 2);
END;
GO

-- Table-valued function: Renewal quotes for an agent
CREATE OR ALTER FUNCTION dbo.fn_AgentRenewalQuotes (@AgentId INT)
RETURNS TABLE
AS
RETURN (
    SELECT
        p.policy_id,
        p.policy_number,
        p.due_date,
        p.base_premium,
        dbo.fn_PremiumWithNoClaimDiscount(p.base_premium, p.no_claim_years) AS renewal_quote
    FROM dbo.Policies p
    WHERE p.agent_id = @AgentId AND p.status = 'ACTIVE'
);
GO

-- Stored Procedure: usp_RenewPolicy
CREATE OR ALTER PROCEDURE dbo.usp_RenewPolicy
    @PolicyId INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @Status VARCHAR(20), @HasClaim BIT, @Base DECIMAL(10,2), @Ncb INT, @FinalPremium DECIMAL(10,2);

    BEGIN TRY
        BEGIN TRAN;

        SELECT @Status = status, @HasClaim = has_pending_claim, @Base = base_premium, @Ncb = no_claim_years
        FROM dbo.Policies WITH (UPDLOCK, HOLDLOCK)
        WHERE policy_id = @PolicyId;

        IF @Status IS NULL THROW 52001, 'Policy not found.', 1;
        IF @Status <> 'ACTIVE' THROW 52002, 'Only ACTIVE policies can be renewed.', 1;
        IF @HasClaim = 1 THROW 52003, 'Cannot renew policy with a pending claim.', 1;

        SET @FinalPremium = dbo.fn_PremiumWithNoClaimDiscount(@Base, @Ncb);

        UPDATE dbo.Policies
        SET due_date = DATEADD(YEAR, 1, due_date)
        WHERE policy_id = @PolicyId;

        INSERT INTO dbo.RenewalAudit (policy_id, action_type, old_status, new_status, calculated_premium)
        VALUES (@PolicyId, 'RENEWAL', @Status, 'ACTIVE', @FinalPremium);

        COMMIT TRAN;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRAN;
        THROW;
    END CATCH
END;
GO

-- Verification
SELECT * FROM dbo.fn_AgentRenewalQuotes(10);
EXEC dbo.usp_RenewPolicy @PolicyId = 1;
SELECT * FROM dbo.RenewalAudit;
