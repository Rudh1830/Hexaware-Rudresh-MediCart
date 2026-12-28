-- Day 8 - Set 1: Bank Funds Transfer — Schema & Seed Data (SQL Server / T-SQL)

DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS accounts;

CREATE TABLE accounts (
    account_id   INT PRIMARY KEY,
    holder_name  VARCHAR(100) NOT NULL,
    status       VARCHAR(20)  NOT NULL CHECK (status IN ('ACTIVE', 'INACTIVE', 'FROZEN')),
    balance      DECIMAL(12,2) NOT NULL CHECK (balance >= 0)
);

CREATE TABLE transactions (
    txn_id        INT PRIMARY KEY,
    account_id    INT NOT NULL FOREIGN KEY REFERENCES accounts(account_id),
    txn_date      DATE NOT NULL,
    amount        DECIMAL(12,2) NOT NULL,
    balance_after DECIMAL(12,2) NOT NULL
);

INSERT INTO accounts (account_id, holder_name, status, balance) VALUES
    (1, 'Aarav Sharma',  'ACTIVE',   25000.00),
    (2, 'Priya Nair',    'ACTIVE',   12000.00),
    (3, 'Kiran Reddy',   'INACTIVE',  8500.00),
    (4, 'Meera Iyer',    'ACTIVE',    3000.00);

INSERT INTO transactions (txn_id, account_id, txn_date, amount, balance_after) VALUES
    (101, 1, DATEADD(DAY, -25, CAST(GETDATE() AS DATE)),  10000.00, 30000.00),
    (102, 1, DATEADD(DAY, -15, CAST(GETDATE() AS DATE)),  -3500.00, 26500.00),
    (103, 1, DATEADD(DAY,  -5, CAST(GETDATE() AS DATE)),  -1500.00, 25000.00),
    (201, 2, DATEADD(DAY, -20, CAST(GETDATE() AS DATE)),   7000.00, 10000.00),
    (202, 2, DATEADD(DAY,  -8, CAST(GETDATE() AS DATE)),   2000.00, 12000.00);
