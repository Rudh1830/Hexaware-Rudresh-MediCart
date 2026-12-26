-- Day 10 - Set 2: Bank Account Balance Guard (Schema & Seed Data)
CREATE DATABASE BankGuardDB;
GO
USE BankGuardDB;
GO

CREATE TABLE dbo.accounts (
    account_id INT IDENTITY(1,1) PRIMARY KEY,
    account_no VARCHAR(20) NOT NULL UNIQUE,
    account_type VARCHAR(15) NOT NULL CHECK (account_type IN ('SAVINGS', 'CURRENT')),
    balance DECIMAL(14,2) NOT NULL
);

CREATE TABLE dbo.account_transaction (
    txn_id INT IDENTITY(1,1) PRIMARY KEY,
    account_id INT NOT NULL FOREIGN KEY REFERENCES dbo.accounts(account_id),
    amount DECIMAL(14,2) NOT NULL,
    txn_date DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);

CREATE TABLE dbo.account_txn_audit (
    audit_id INT IDENTITY(1,1) PRIMARY KEY,
    txn_id INT NOT NULL,
    account_id INT NOT NULL,
    action_type VARCHAR(10) NOT NULL,
    old_amount DECIMAL(14,2) NULL,
    new_amount DECIMAL(14,2) NULL,
    changed_by NVARCHAR(128) NOT NULL DEFAULT SUSER_SNAME(),
    changed_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);

INSERT INTO dbo.accounts (account_no, account_type, balance) VALUES
('ACC-101', 'SAVINGS', 5000.00),
('ACC-102', 'SAVINGS', 1200.00),
('ACC-103', 'CURRENT', 2000.00),
('ACC-104', 'SAVINGS', 800.00),
('ACC-105', 'SAVINGS', 3000.00);
GO

CREATE OR ALTER VIEW dbo.vw_accounts
AS
SELECT account_id, account_no, account_type, balance
FROM dbo.accounts;
GO
