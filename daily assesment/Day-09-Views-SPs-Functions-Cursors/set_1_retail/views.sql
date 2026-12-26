-- Day 9 - Set 1: Views (SQL Server 2025)
USE RetailFulfilmentDB;
GO

-- 1. vw_order_summary (hides cost_price and supplier_name)
CREATE OR ALTER VIEW dbo.vw_order_summary
AS
SELECT
    o.order_id,
    o.order_number,
    o.customer_id,
    o.order_status,
    o.order_date,
    p.product_name,
    ol.quantity,
    ol.unit_price,
    (ol.quantity * ol.unit_price) AS line_total
FROM dbo.Orders o
JOIN dbo.OrderLines ol ON o.order_id = ol.order_id
JOIN dbo.Products p ON ol.product_id = p.product_id;
GO

-- 2. vw_low_stock
CREATE OR ALTER VIEW dbo.vw_low_stock
AS
SELECT product_id, product_name, stock_qty, reorder_level
FROM dbo.Products
WHERE stock_qty < reorder_level;
GO

-- 3. Updatable view with WITH CHECK OPTION
CREATE OR ALTER VIEW dbo.vw_pending_orders
AS
SELECT order_id, order_number, customer_id, order_status, order_date
FROM dbo.Orders
WHERE order_status = 'PENDING'
WITH CHECK OPTION;
GO

-- Verification queries
SELECT * FROM dbo.vw_order_summary;
SELECT * FROM dbo.vw_low_stock;
SELECT * FROM dbo.vw_pending_orders;
-- Failing update check (blocked by WITH CHECK OPTION):
-- UPDATE dbo.vw_pending_orders SET order_status = 'CANCELLED' WHERE order_id = 1;
