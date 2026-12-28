-- Day 8 - Set 3: Retail Inventory Reservation — Schema & Seed Data (SQL Server / T-SQL)

DROP TABLE IF EXISTS order_lines;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS monthly_product_sales;
DROP TABLE IF EXISTS product_sales_summary;
DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id  INT PRIMARY KEY,
    category    VARCHAR(50) NOT NULL,
    stock_qty   INT NOT NULL CHECK (stock_qty >= 0)
);

CREATE TABLE orders (
    order_id    INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date  DATETIME NOT NULL DEFAULT GETDATE(),
    status      VARCHAR(20) NOT NULL
);

CREATE TABLE order_lines (
    order_id    INT NOT NULL FOREIGN KEY REFERENCES orders(order_id),
    product_id  INT NOT NULL FOREIGN KEY REFERENCES products(product_id),
    quantity    INT NOT NULL CHECK (quantity > 0),
    unit_price  DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE product_sales_summary (
    category    VARCHAR(50) NOT NULL,
    product_id  INT PRIMARY KEY FOREIGN KEY REFERENCES products(product_id),
    total_sales DECIMAL(12,2) NOT NULL
);

CREATE TABLE monthly_product_sales (
    product_id    INT NOT NULL FOREIGN KEY REFERENCES products(product_id),
    sales_month   DATE NOT NULL,
    monthly_sales DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (product_id, sales_month)
);

INSERT INTO products (product_id, category, stock_qty) VALUES
    (501, 'Electronics', 25),
    (502, 'Electronics', 10),
    (503, 'Electronics', 40),
    (504, 'Home',        18),
    (505, 'Home',        50),
    (506, 'Home',        32);

INSERT INTO product_sales_summary (category, product_id, total_sales) VALUES
    ('Electronics', 501, 145000.00),
    ('Electronics', 502,  98000.00),
    ('Electronics', 503, 210000.00),
    ('Home',        504,  42000.00),
    ('Home',        505,  88000.00),
    ('Home',        506,  64000.00);

INSERT INTO monthly_product_sales (product_id, sales_month, monthly_sales) VALUES
    (501, '2026-09-01', 42000.00),
    (501, '2026-10-01', 49000.00),
    (501, '2026-11-01', 54000.00),
    (504, '2026-09-01', 12000.00),
    (504, '2026-10-01', 14500.00),
    (504, '2026-11-01', 15500.00);
