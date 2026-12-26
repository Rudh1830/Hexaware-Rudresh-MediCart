-- Day 5 - Set 1: Seed Data & Validation Tests
USE RetailInventoryDB;
GO

INSERT INTO Categories (category_name) VALUES
('Medicines'), ('Vitamins'), ('Skincare'), ('Devices'), ('FirstAid'),
('BabyCare'), ('Fitness'), ('Dental'), ('Vision'), ('Wellness');

INSERT INTO Suppliers (supplier_name, supplier_phone) VALUES
('Apollo Supply', '9800000001'), ('Cipla Dist', '9800000002'), ('Sun Pharma', '9800000003'),
('Dr Reddy', '9800000004'), ('Lupin Care', '9800000005'), ('Himalaya Co', '9800000006'),
('Abbott Health', '9800000007'), ('Zydus Med', '9800000008'), ('Glenmark', '9800000009'),
('BioCare Ltd', '9800000010');

INSERT INTO Warehouses (warehouse_name, location) VALUES
('WH-Chennai', 'Chennai'), ('WH-Mumbai', 'Mumbai'), ('WH-Delhi', 'Delhi'),
('WH-Bengaluru', 'Bengaluru'), ('WH-Hyderabad', 'Hyderabad'), ('WH-Pune', 'Pune'),
('WH-Kolkata', 'Kolkata'), ('WH-Jaipur', 'Jaipur'), ('WH-Kochi', 'Kochi'), ('WH-Ahmedabad', 'Ahmedabad');

INSERT INTO Products (sku, product_name, category_id, supplier_id, reorder_level, is_discontinued) VALUES
('SKU001', 'Paracetamol 500mg', 1, 1, 50, 0), ('SKU002', 'Vitamin C 1000mg', 2, 2, 30, 0),
('SKU003', 'Sunscreen SPF50', 3, 6, 20, 0), ('SKU004', 'Digital Thermometer', 4, 7, 15, 0),
('SKU005', 'Bandage Pack', 5, 1, 40, 0), ('SKU006', 'Baby Lotion', 6, 6, 25, 0),
('SKU007', 'Protein Mix', 7, 7, 10, 0), ('SKU008', 'Fluoride Paste', 8, 9, 35, 0),
('SKU009', 'Eye Drops', 9, 3, 20, 0), ('SKU010', 'Old Syrup X', 1, 4, 5, 1);

INSERT INTO Inventory (sku, warehouse_id, quantity) VALUES
('SKU001', 1, 200), ('SKU002', 2, 150), ('SKU003', 3, 80), ('SKU004', 4, 45), ('SKU005', 5, 300),
('SKU006', 6, 120), ('SKU007', 7, 60), ('SKU008', 8, 180), ('SKU009', 9, 90), ('SKU010', 10, 5);

-- UPDATE & DELETE with before/after verification
SELECT * FROM Suppliers WHERE supplier_id = 1;
UPDATE Suppliers SET supplier_phone = '9999990001' WHERE supplier_id = 1;
SELECT * FROM Suppliers WHERE supplier_id = 1;

SELECT * FROM Products WHERE is_discontinued = 1;
DELETE FROM Products WHERE is_discontinued = 1;
SELECT * FROM Products WHERE is_discontinued = 1;

-- Deliberately failing inserts (run individually to verify constraints):
-- 1. Duplicate key:   INSERT INTO Products (sku, product_name, category_id, supplier_id) VALUES ('SKU001', 'Dup', 1, 1);
-- 2. Missing parent:  INSERT INTO Products (sku, product_name, category_id, supplier_id) VALUES ('SKU999', 'Bad', 999, 1);
-- 3. Negative qty:    INSERT INTO Inventory (sku, warehouse_id, quantity) VALUES ('SKU001', 2, -5);
-- 4. NULL mandatory:  INSERT INTO Products (sku, product_name, category_id, supplier_id) VALUES ('SKU998', NULL, 1, 1);

