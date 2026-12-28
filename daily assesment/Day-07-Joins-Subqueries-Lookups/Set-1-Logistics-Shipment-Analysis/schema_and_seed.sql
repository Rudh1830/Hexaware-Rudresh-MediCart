-- Day 7 - Set 1: Logistics Shipment Analysis — Schema & Seed Data (SQL Server 2025)

DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS hubs;
DROP TABLE IF EXISTS carriers;

CREATE TABLE carriers (
    carrier_id   INT PRIMARY KEY,
    carrier_name VARCHAR(60) NOT NULL
);

CREATE TABLE hubs (
    hub_id   INT PRIMARY KEY,
    hub_name VARCHAR(60) NOT NULL
);

CREATE TABLE customers (
    customer_id   INT PRIMARY KEY,
    customer_name VARCHAR(80) NOT NULL
);

CREATE TABLE employees (
    emp_id        INT PRIMARY KEY,
    emp_name      VARCHAR(80) NOT NULL,
    supervisor_id INT NULL FOREIGN KEY REFERENCES employees(emp_id)
);

CREATE TABLE shipments (
    shipment_id    INT PRIMARY KEY,
    carrier_id     INT NOT NULL FOREIGN KEY REFERENCES carriers(carrier_id),
    customer_id    INT NOT NULL FOREIGN KEY REFERENCES customers(customer_id),
    origin_hub_id  INT NOT NULL FOREIGN KEY REFERENCES hubs(hub_id),
    dest_hub_id    INT NOT NULL FOREIGN KEY REFERENCES hubs(hub_id),
    promised_date  DATE NOT NULL,
    delivered_date DATE NOT NULL,
    shipping_cost  DECIMAL(10,2) NOT NULL
);

INSERT INTO carriers VALUES (1, 'BlueDart'), (2, 'Delhivery'), (3, 'DTDC');
INSERT INTO hubs VALUES (10, 'Chennai'), (20, 'Bengaluru'), (30, 'Delhi');
INSERT INTO customers VALUES (101, 'Acme Corp'), (102, 'Global Retail');
INSERT INTO employees VALUES (1, 'Vikram Rao', NULL), (2, 'Neha Singh', 1), (3, 'Arjun Das', 2);

INSERT INTO shipments VALUES
    (1001, 1, 101, 10, 10, '2026-11-01', '2026-11-01', 1200.00),
    (1002, 1, 101, 10, 20, '2026-11-01', '2026-11-04', 1800.00),
    (1003, 2, 101, 20, 30, '2026-11-02', '2026-11-06', 2400.00),
    (1004, 3, 102, 10, 20, '2026-11-03', '2026-11-04',  900.00);
-- Hub 30 has no outbound shipments
