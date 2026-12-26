-- Day 9 - Set 2: Views (SQL Server 2025)
USE InsuranceRenewalDB;
GO

-- Policies due in 30 days without sensitive columns (pan_number, ssn_last4 hidden)
CREATE OR ALTER VIEW dbo.vw_policy_due
AS
SELECT
    p.policy_id,
    p.policy_number,
    c.full_name,
    c.email,
    p.base_premium,
    p.due_date,
    p.status
FROM dbo.Policies p
JOIN dbo.Customers c ON p.customer_id = c.customer_id
WHERE p.status = 'ACTIVE'
  AND p.due_date BETWEEN CAST(GETDATE() AS DATE) AND DATEADD(DAY, 30, CAST(GETDATE() AS DATE));
GO

-- Verification
SELECT * FROM dbo.vw_policy_due;
