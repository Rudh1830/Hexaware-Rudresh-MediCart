-- MediCart Sprint 1: Constraint Verification Script (MySQL 8)
USE MediCartDB;

-- 1. Row-count verification
SELECT 'Customer' AS tbl, COUNT(*) AS row_count FROM Customer
UNION ALL SELECT 'Warehouse', COUNT(*) FROM Warehouse
UNION ALL SELECT 'Medicine', COUNT(*) FROM Medicine
UNION ALL SELECT 'Stock', COUNT(*) FROM Stock
UNION ALL SELECT 'Prescription', COUNT(*) FROM Prescription
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders;

-- 2. Valid insert test
INSERT INTO Customer (full_name, email, phone)
VALUES ('Test User', 'test.user@medicart.in', '9800009999');

-- 3. Invalid inserts (uncomment individually to verify rejection):
-- UNIQUE violation on Customer.email:
-- INSERT INTO Customer (full_name, email, phone) VALUES ('Dup User', 'rudresh@medicart.in', '9800009998');

-- CHECK violation on Medicine.price < 0:
-- INSERT INTO Medicine (name, manufacturer, medicine_type, price, expiry_date) VALUES ('Bad Med', 'X', 'OTC', -5.00, '2027-01-01');

-- CHECK violation on Stock.quantity_available < 0:
-- INSERT INTO Stock (warehouse_id, medicine_id, quantity_available) VALUES (1, 1, -10);

-- FK violation on Orders.customer_id:
-- INSERT INTO Orders (customer_id, total_amount) VALUES (9999, 100.00);
