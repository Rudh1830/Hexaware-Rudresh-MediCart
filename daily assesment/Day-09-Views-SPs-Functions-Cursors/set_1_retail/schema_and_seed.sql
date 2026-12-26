-- Day 9 - Set 1: Retail Order Fulfilment (Schema & Seed Data)
CREATE DATABASE RetailFulfilmentDB;
GO
USE RetailFulfilmentDB;
GO

CREATE TABLE Products (
    product_id INT IDENTITY(1,1) PRIMARY KEY,
    product_name NVARCHAR(120) NOT NULL,
    cost_price DECIMAL(10,2) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    supplier_name NVARCHAR(120) NOT NULL,
    stock_qty INT NOT NULL CHECK (stock_qty >= 0),
    reorder_level INT NOT NULL DEFAULT 10
);

CREATE TABLE Orders (
    order_id INT IDENTITY(1,1) PRIMARY KEY,
    order_number VARCHAR(30) NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    order_status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    order_date DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);

CREATE TABLE OrderLines (
    line_id INT IDENTITY(1,1) PRIMARY KEY,
    order_id INT NOT NULL FOREIGN KEY REFERENCES Orders(order_id),
    product_id INT NOT NULL FOREIGN KEY REFERENCES Products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL
);

CREATE TABLE OrderFollowUps (
    followup_id INT IDENTITY(1,1) PRIMARY KEY,
    order_id INT NOT NULL FOREIGN KEY REFERENCES Orders(order_id),
    reason NVARCHAR(200) NOT NULL,
    created_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);

INSERT INTO Products (product_name, cost_price, unit_price, supplier_name, stock_qty, reorder_level) VALUES
('Paracetamol 500mg', 18.00, 30.00, 'Apollo Supply', 100, 20),
('Vitamin C 1000mg', 60.00, 120.00, 'Cipla Dist', 5, 15),
('Digital Thermometer', 150.00, 299.00, 'Abbott Health', 30, 10);

INSERT INTO Orders (order_number, customer_id, order_status, order_date) VALUES
('ORD-1001', 101, 'PENDING', DATEADD(DAY, -5, SYSUTCDATETIME())),
('ORD-1002', 102, 'PENDING', DATEADD(DAY, -1, SYSUTCDATETIME())),
('ORD-1003', 101, 'SHIPPED', DATEADD(DAY, -4, SYSUTCDATETIME()));

INSERT INTO OrderLines (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 4, 30.00), (2, 3, 1, 299.00), (3, 1, 2, 30.00);
GO

-- Verification
SELECT * FROM Products;
SELECT * FROM Orders;
