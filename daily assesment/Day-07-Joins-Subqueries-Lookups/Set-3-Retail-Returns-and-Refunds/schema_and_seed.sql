-- Day 7 - Set 3: Retail Returns and Refunds — Schema & Seed Data (SQL Server 2025)

DROP TABLE IF EXISTS refunds;
DROP TABLE IF EXISTS returns;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS stores;
DROP TABLE IF EXISTS employees;

CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(80) NOT NULL
);

CREATE TABLE stores (
    store_id INT PRIMARY KEY,
    region   VARCHAR(40) NOT NULL
);

CREATE TABLE employees (
    employee_id   INT PRIMARY KEY,
    employee_name VARCHAR(80) NOT NULL,
    manager_id    INT NULL FOREIGN KEY REFERENCES employees(employee_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    product_id    INT NOT NULL FOREIGN KEY REFERENCES products(product_id)
);

CREATE TABLE returns (
    return_id     INT PRIMARY KEY,
    order_item_id INT NOT NULL FOREIGN KEY REFERENCES order_items(order_item_id),
    customer_id   INT NOT NULL
);

CREATE TABLE refunds (
    refund_id     INT PRIMARY KEY,
    return_id     INT NULL FOREIGN KEY REFERENCES returns(return_id),
    store_id      INT NOT NULL FOREIGN KEY REFERENCES stores(store_id),
    refund_amount DECIMAL(10,2) NOT NULL
);

INSERT INTO products VALUES (1, 'Headphones'), (2, 'Charger');
INSERT INTO stores VALUES (10, 'South'), (20, 'South'), (30, 'North');
INSERT INTO employees VALUES (1, 'Ananya', NULL), (2, 'Karthik', 1);
INSERT INTO order_items VALUES (101, 1), (102, 1), (103, 1), (104, 2);
INSERT INTO returns VALUES (501, 101, 1001), (502, 102, 1002);
INSERT INTO refunds VALUES
    (901, 501, 10, 1500.00),
    (902, NULL, 20, 400.00);
-- NULL return_id demonstrates the NOT IN pitfall vs NOT EXISTS
