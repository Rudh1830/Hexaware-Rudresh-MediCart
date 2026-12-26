-- Day 9 - Set 3: Cursor vs Set-Based Notification Insert + Timing
USE TelecomPrepaidDB;
GO

SET NOCOUNT ON;
DECLARE @t0 DATETIME2 = SYSUTCDATETIME(), @SubId INT, @Bal DECIMAL(10,2);

-- A. Cursor approach
DECLARE low_cur CURSOR LOCAL FAST_FORWARD FOR
    SELECT subscriber_id, balance FROM dbo.vw_prepaid_subscribers WHERE balance < 50.00;

OPEN low_cur;
FETCH NEXT FROM low_cur INTO @SubId, @Bal;
WHILE @@FETCH_STATUS = 0
BEGIN
    INSERT INTO dbo.LowBalanceNotifications (subscriber_id, balance_snapshot, message)
    VALUES (@SubId, @Bal, N'Low balance alert (< 50) [cursor]');
    FETCH NEXT FROM low_cur INTO @SubId, @Bal;
END
CLOSE low_cur;
DEALLOCATE low_cur;

SELECT DATEDIFF(MICROSECOND, @t0, SYSUTCDATETIME()) AS CursorDuration_us;
GO

-- B. Set-based INSERT...SELECT
DECLARE @t1 DATETIME2 = SYSUTCDATETIME();

INSERT INTO dbo.LowBalanceNotifications (subscriber_id, balance_snapshot, message)
SELECT subscriber_id, balance, N'Low balance alert (< 50) [set-based]'
FROM dbo.vw_prepaid_subscribers
WHERE balance < 50.00;

SELECT DATEDIFF(MICROSECOND, @t1, SYSUTCDATETIME()) AS SetBasedDuration_us;
GO

SELECT * FROM dbo.LowBalanceNotifications;
