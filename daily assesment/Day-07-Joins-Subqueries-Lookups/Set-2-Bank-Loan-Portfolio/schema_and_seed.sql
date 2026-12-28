-- Day 7 - Set 2: Bank Loan Portfolio — Schema & Seed Data (SQL Server 2025)

DROP TABLE IF EXISTS repayments;
DROP TABLE IF EXISTS loans;
DROP TABLE IF EXISTS branches;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id   INT PRIMARY KEY,
    customer_name VARCHAR(80) NOT NULL
);

CREATE TABLE branches (
    branch_id   INT PRIMARY KEY,
    branch_name VARCHAR(60) NOT NULL
);

CREATE TABLE loans (
    loan_id             INT PRIMARY KEY,
    customer_id         INT NOT NULL FOREIGN KEY REFERENCES customers(customer_id),
    branch_id           INT NOT NULL FOREIGN KEY REFERENCES branches(branch_id),
    guarantor_id        INT NULL FOREIGN KEY REFERENCES customers(customer_id),
    principal_amount    DECIMAL(14,2) NOT NULL,
    overdue_instalments INT NOT NULL DEFAULT 0
);

CREATE TABLE repayments (
    repayment_id   INT PRIMARY KEY,
    loan_id        INT NOT NULL FOREIGN KEY REFERENCES loans(loan_id),
    repayment_date DATE NOT NULL,
    amount         DECIMAL(12,2) NOT NULL
);

INSERT INTO customers VALUES (1, 'Aarav'), (2, 'Priya'), (3, 'Kiran'), (4, 'Meera');
INSERT INTO branches VALUES (10, 'Anna Nagar'), (20, 'Indiranagar'), (30, 'Bandra');

INSERT INTO loans VALUES
    (101, 1, 10, 2, 500000.00, 4),
    (102, 1, 20, 3, 800000.00, 0),
    (103, 2, 10, 1, 300000.00, 1),
    (104, 3, 20, 4, 250000.00, 5);
-- Branch 30 has no loans

INSERT INTO repayments VALUES
    (1, 102, DATEADD(DAY, -15, CAST(GETDATE() AS DATE)), 25000.00),
    (2, 103, DATEADD(DAY, -20, CAST(GETDATE() AS DATE)), 15000.00);
-- Loans 101 and 104 have no repayments in the last 60 days
