-- Day 9 - Set 3: Views (SQL Server 2025)
USE TelecomPrepaidDB;
GO

-- Row-level hiding of POSTPAID users
CREATE OR ALTER VIEW dbo.vw_prepaid_subscribers
AS
SELECT subscriber_id, phone_number, plan_id, balance, expiry_date
FROM dbo.Subscribers
WHERE plan_type = 'PREPAID';
GO

CREATE OR ALTER VIEW dbo.vw_recharge_summary
AS
SELECT
    s.subscriber_id,
    s.phone_number,
    COUNT(r.recharge_id) AS total_recharges,
    ISNULL(SUM(r.amount), 0) AS total_amount
FROM dbo.vw_prepaid_subscribers s
LEFT JOIN dbo.RechargeHistory r ON s.subscriber_id = r.subscriber_id
GROUP BY s.subscriber_id, s.phone_number;
GO

-- Verification
SELECT * FROM dbo.vw_prepaid_subscribers;
SELECT * FROM dbo.vw_recharge_summary;
