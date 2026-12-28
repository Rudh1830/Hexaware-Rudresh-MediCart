-- Day 6 - Set 1: Retail Sales Reporting — Schema & Seed Data (SQL Server 2025)

DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id   INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    first_name    VARCHAR(50)  NOT NULL,
    last_name     VARCHAR(50)  NOT NULL,
    city          VARCHAR(50)  NOT NULL
);

CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category     VARCHAR(50)  NOT NULL
);

CREATE TABLE orders (
    order_id     INT PRIMARY KEY,
    customer_id  INT NOT NULL FOREIGN KEY REFERENCES customers(customer_id),
    order_date   DATE NOT NULL,
    total_amount DECIMAL(12,2) NOT NULL
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id      INT NOT NULL FOREIGN KEY REFERENCES orders(order_id),
    product_id    INT NOT NULL FOREIGN KEY REFERENCES products(product_id),
    quantity      INT NOT NULL CHECK (quantity > 0),
    unit_price    DECIMAL(10,2) NOT NULL
);

CREATE TABLE payments (
    payment_id   INT PRIMARY KEY,
    order_id     INT NOT NULL FOREIGN KEY REFERENCES orders(order_id),
    amount       DECIMAL(12,2) NOT NULL,
    payment_date DATE NOT NULL
);

INSERT INTO customers VALUES
    (1, 'Aarav Sharma', 'Aarav', 'Sharma', 'Chennai'),
    (2, 'Priya Nair',   'Priya', 'Nair',   'Bengaluru'),
    (3, 'Rohan Verma',  'Rohan', 'Verma',  'Mumbai');

INSERT INTO products VALUES
    (101, 'Wireless Mouse', 'Electronics'),
    (102, 'Mechanical Keyboard', 'Electronics'),
    (103, 'Desk Lamp', 'Home'),
    (104, 'Coffee Mug', 'Home'),
    (105, 'Notebook Set', 'Stationery');

INSERT INTO orders VALUES
    (1001, 1, '2026-10-01', 2500.00),
    (1002, 1, '2026-10-12', 4200.00),
    (1003, 1, '2026-11-03', 1800.00),
    (1004, 1, '2026-11-18', 3100.00),
    (1005, 2, '2026-11-20', 5400.00);

INSERT INTO order_items VALUES
    (1, 1001, 101, 2,  750.00),
    (2, 1001, 104, 2,  500.00),
    (3, 1002, 102, 1, 3200.00),
    (4, 1002, 103, 1, 1000.00),
    (5, 1003, 105, 3,  600.00),
    (6, 1004, 101, 2,  750.00),
    (7, 1004, 103, 1, 1600.00),
    (8, 1005, 102, 1, 3200.00),
    (9, 1005, 103, 2, 1100.00);

INSERT INTO payments VALUES
    (501, 1001, 2500.00, '2026-10-01'),
    (502, 1002, 4200.00, '2026-10-12'),
    (503, 1003, 1800.00, '2026-11-03'),
    (504, 1004, 3100.00, '2026-11-18');
-- Order 1005 intentionally has no payment to test LEFT JOIN
