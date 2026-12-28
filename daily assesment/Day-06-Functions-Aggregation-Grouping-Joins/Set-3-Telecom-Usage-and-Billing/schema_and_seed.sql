-- Day 6 - Set 3: Telecom Usage and Billing — Schema & Seed Data (SQL Server 2025)

DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS call_records;
DROP TABLE IF EXISTS subscribers;
DROP TABLE IF EXISTS plans;

CREATE TABLE plans (
    plan_id       INT PRIMARY KEY,
    plan_name     VARCHAR(50) NOT NULL,
    data_limit_mb INT NOT NULL
);

CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY,
    phone_number  VARCHAR(15) NOT NULL UNIQUE,
    plan_id       INT NOT NULL FOREIGN KEY REFERENCES plans(plan_id),
    circle        VARCHAR(40) NOT NULL
);

CREATE TABLE call_records (
    call_id          INT PRIMARY KEY,
    subscriber_id    INT NOT NULL FOREIGN KEY REFERENCES subscribers(subscriber_id),
    duration_minutes INT NOT NULL,
    data_mb          INT NOT NULL
);

CREATE TABLE invoices (
    invoice_id    INT PRIMARY KEY,
    subscriber_id INT NOT NULL FOREIGN KEY REFERENCES subscribers(subscriber_id),
    invoice_date  DATE NOT NULL,
    due_date      DATE NOT NULL,
    paid_date     DATE NULL,
    amount        DECIMAL(10,2) NOT NULL
);

INSERT INTO plans VALUES
    (1, 'Basic 2GB',   2048),
    (2, 'Super 10GB', 10240),
    (3, 'Ultra 50GB', 51200);

INSERT INTO subscribers VALUES
    (101, '9800000001', 1, 'TN'),
    (102, '9800000002', 2, 'KA'),
    (103, '9800000003', 3, 'MH');

INSERT INTO call_records VALUES
    (1, 101, 120, 2600),
    (2, 102, 340, 6400);
-- Subscriber 103 intentionally has no usage

INSERT INTO invoices VALUES
    (1001, 101, '2026-10-01', '2026-10-15', NULL,         399.00),
    (1002, 102, '2026-10-01', '2026-10-15', '2026-10-10', 699.00),
    (1003, 103, '2026-11-01', '2026-11-15', '2026-11-12', 999.00);
