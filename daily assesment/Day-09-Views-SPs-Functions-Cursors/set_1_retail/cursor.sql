-- Day 9 - Set 1: Cursor vs Set-Based Rewrite
USE RetailFulfilmentDB;
GO

-- A. Cursor-based approach (row-by-row)
SET NOCOUNT ON;
DECLARE @OrderId INT;

DECLARE pending_cur CURSOR LOCAL FAST_FORWARD FOR
    SELECT order_id
    FROM dbo.Orders
    WHERE order_status = 'PENDING'
      AND order_date < DATEADD(DAY, -3, SYSUTCDATETIME());

OPEN pending_cur;
FETCH NEXT FROM pending_cur INTO @OrderId;

WHILE @@FETCH_STATUS = 0
BEGIN
    INSERT INTO dbo.OrderFollowUps (order_id, reason)
    VALUES (@OrderId, N'Pending more than 3 days (cursor)');
    FETCH NEXT FROM pending_cur INTO @OrderId;
END

CLOSE pending_cur;
DEALLOCATE pending_cur;
GO

-- B. Set-based rewrite (preferred for production)
INSERT INTO dbo.OrderFollowUps (order_id, reason)
SELECT o.order_id, N'Pending more than 3 days (set-based)'
FROM dbo.Orders o
WHERE o.order_status = 'PENDING'
  AND o.order_date < DATEADD(DAY, -3, SYSUTCDATETIME())
  AND NOT EXISTS (
      SELECT 1 FROM dbo.OrderFollowUps f
      WHERE f.order_id = o.order_id AND f.reason LIKE N'%(set-based)'
  );
GO

-- Verification
SELECT * FROM dbo.OrderFollowUps;
