-- Day 10 - Set 1: Single-Row & Multi-Row Test Evidence
USE PriceAuditDB;
GO

-- Test 1: Single-row valid update
UPDATE dbo.product_price SET selling_price = 95.00 WHERE sku = 'MED-101';

-- Test 2: Single-row below-cost attempt (blocked & logged)
UPDATE dbo.product_price SET selling_price = 40.00 WHERE sku = 'MED-101';

-- Test 3: Multi-row update (MED-102 valid, MED-103 below cost)
UPDATE dbo.product_price
SET selling_price = CASE sku
    WHEN 'MED-102' THEN 195.00
    WHEN 'MED-103' THEN 150.00
END
WHERE sku IN ('MED-102', 'MED-103');

-- Expected:
-- MED-101 selling_price = 95.00 (40.00 rejected)
-- MED-102 selling_price = 195.00 (audited)
-- MED-103 selling_price = 260.00 (150.00 rejected)
SELECT * FROM dbo.product_price;
SELECT * FROM dbo.price_audit;
SELECT * FROM dbo.price_reject_log;
