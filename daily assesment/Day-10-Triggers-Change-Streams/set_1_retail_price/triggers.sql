-- Day 10 - Set 1: Set-Based Triggers (SQL Server 2025)
USE PriceAuditDB;
GO

-- 1. AFTER UPDATE trigger: tamper-evident price audit (multi-row safe)
CREATE OR ALTER TRIGGER dbo.trg_product_price_audit
ON dbo.product_price
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT UPDATE(selling_price) RETURN;

    INSERT INTO dbo.price_audit (product_id, old_price, new_price, changed_by, changed_at)
    SELECT
        i.product_id,
        d.selling_price,
        i.selling_price,
        SUSER_SNAME(),
        SYSUTCDATETIME()
    FROM inserted i
    INNER JOIN deleted d ON i.product_id = d.product_id
    WHERE i.selling_price <> d.selling_price;
END;
GO

-- 2. INSTEAD OF UPDATE trigger: block below-cost price updates & log rejects (multi-row safe)
CREATE OR ALTER TRIGGER dbo.trg_product_price_no_below_cost
ON dbo.product_price
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Log every rejected below-cost row (does NOT abort valid rows)
    INSERT INTO dbo.price_reject_log (product_id, attempted_price, cost_price, attempted_by, attempted_at)
    SELECT i.product_id, i.selling_price, d.cost_price, SUSER_SNAME(), SYSUTCDATETIME()
    FROM inserted i
    INNER JOIN deleted d ON i.product_id = d.product_id
    WHERE i.selling_price < i.cost_price;

    -- Apply only valid updates (selling_price >= cost_price)
    UPDATE p
    SET p.cost_price = i.cost_price,
        p.selling_price = i.selling_price
    FROM dbo.product_price p
    INNER JOIN inserted i ON p.product_id = i.product_id
    WHERE i.selling_price >= i.cost_price;
END;
GO
