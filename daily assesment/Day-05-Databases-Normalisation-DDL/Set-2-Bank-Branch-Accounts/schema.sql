-- Day 5 - Set 2: Bank Branch Accounts and Customer Activity (SQL Server 2025)
CREATE DATABASE BankBranchDB;
GO
USE BankBranchDB;
GO

CREATE TABLE Branches (
    branch_id INT IDENTITY(1,1) PRIMARY KEY,
    branch_name NVARCHAR(100) NOT NULL UNIQUE,
    relationship_manager NVARCHAR(120) NOT NULL
);

CREATE TABLE Customers (
    customer_id INT IDENTITY(1,1) PRIMARY KEY,
    full_name NVARCHAR(120) NOT NULL,
    address NVARCHAR(250) NOT NULL
);

CREATE TABLE Accounts (
    account_id INT IDENTITY(1,1) PRIMARY KEY,
    account_number VARCHAR(20) NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    account_type VARCHAR(20) NOT NULL CHECK (account_type IN ('SAVINGS', 'CURRENT', 'FD')),
    balance DECIMAL(14,2) NOT NULL DEFAULT 0,
    opened_date DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    CONSTRAINT CHK_Savings_NonNegative CHECK (account_type <> 'SAVINGS' OR balance >= 0),
    CONSTRAINT FK_Accounts_Customers FOREIGN KEY (customer_id) REFERENCES Customers(customer_id) ON DELETE NO ACTION,
    CONSTRAINT FK_Accounts_Branches FOREIGN KEY (branch_id) REFERENCES Branches(branch_id) ON DELETE NO ACTION
);

