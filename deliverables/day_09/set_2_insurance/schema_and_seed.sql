-- Day 9 - Set 2: Insurance Premium Processing (Schema & Seed Data)
CREATE DATABASE InsuranceRenewalDB;
GO
USE InsuranceRenewalDB;
GO

CREATE TABLE Customers (
    customer_id INT IDENTITY(1,1) PRIMARY KEY,
    full_name NVARCHAR(120) NOT NULL,
    email NVARCHAR(120) NOT NULL,
    pan_number VARCHAR(20) NOT NULL,
    ssn_last4 CHAR(4) NOT NULL
);

CREATE TABLE Policies (
    policy_id INT IDENTITY(1,1) PRIMARY KEY,
    policy_number VARCHAR(30) NOT NULL UNIQUE,
    customer_id INT NOT NULL FOREIGN KEY REFERENCES Customers(customer_id),
    agent_id INT NOT NULL,
    base_premium DECIMAL(10,2) NOT NULL,
    no_claim_years INT NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    due_date DATE NOT NULL,
    has_pending_claim BIT NOT NULL DEFAULT 0
);

CREATE TABLE RenewalAudit (
    audit_id INT IDENTITY(1,1) PRIMARY KEY,
    policy_id INT NOT NULL FOREIGN KEY REFERENCES Policies(policy_id),
    action_type VARCHAR(30) NOT NULL,
    old_status VARCHAR(20) NOT NULL,
    new_status VARCHAR(20) NOT NULL,
    calculated_premium DECIMAL(10,2) NULL,
    logged_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);

INSERT INTO Customers (full_name, email, pan_number, ssn_last4) VALUES
('Rudresh S', 'rudresh@example.com', 'ABCDE1234F', '1234'),
('Ananya K', 'ananya@example.com', 'PQRSX5678L', '5678');

INSERT INTO Policies (policy_number, customer_id, agent_id, base_premium, no_claim_years, status, due_date, has_pending_claim) VALUES
('POL-2001', 1, 10, 12000.00, 3, 'ACTIVE', DATEADD(DAY, 15, CAST(GETDATE() AS DATE)), 0),
('POL-2002', 2, 10, 15000.00, 0, 'ACTIVE', DATEADD(DAY, -10, CAST(GETDATE() AS DATE)), 0),
('POL-2003', 1, 11, 20000.00, 2, 'ACTIVE', DATEADD(DAY, 20, CAST(GETDATE() AS DATE)), 1);
GO

SELECT * FROM Policies;
