-- Day 5 - Set 2: Seed Data & Retrieval Queries
USE BankBranchDB;
GO

INSERT INTO Branches (branch_name, relationship_manager) VALUES
('Chennai Central', 'Anita Rao'), ('Mumbai Fort', 'Vikram Mehta'), ('Bengaluru MG', 'Priya Nair');

INSERT INTO Customers (full_name, address) VALUES
('Rudresh S', 'Chennai'), ('Karthik R', 'Mumbai'), ('Meera K', 'Bengaluru');

INSERT INTO Accounts (account_number, customer_id, branch_id, account_type, balance, opened_date) VALUES
('ACC10001', 1, 1, 'SAVINGS', 85000.00, DATEADD(DAY, -30, GETDATE())),
('ACC10002', 2, 2, 'CURRENT', 250000.00, DATEADD(DAY, -60, GETDATE())),
('ACC10003', 3, 3, 'SAVINGS', 12000.00, DATEADD(DAY, -15, GETDATE()));

-- Retrieval with AND, OR, IN, BETWEEN
SELECT account_number, account_type, balance, opened_date
FROM Accounts
WHERE account_type IN ('SAVINGS', 'CURRENT')
  AND opened_date BETWEEN DATEADD(DAY, -90, GETDATE()) AND GETDATE()
  AND (balance > 50000 OR branch_id = 1);

