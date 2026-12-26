-- Day 9 - Set 3: Telecom Low-Balance Follow-up (Schema & Seed Data)
CREATE DATABASE TelecomPrepaidDB;
GO
USE TelecomPrepaidDB;
GO

CREATE TABLE Plans (
    plan_id INT IDENTITY(1,1) PRIMARY KEY,
    plan_name NVARCHAR(80) NOT NULL UNIQUE,
    validity_days INT NOT NULL CHECK (validity_days > 0),
    min_recharge DECIMAL(10,2) NOT NULL
);

CREATE TABLE Subscribers (
    subscriber_id INT IDENTITY(1,1) PRIMARY KEY,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    plan_type VARCHAR(10) NOT NULL CHECK (plan_type IN ('PREPAID', 'POSTPAID')),
    plan_id INT NOT NULL FOREIGN KEY REFERENCES Plans(plan_id),
    balance DECIMAL(10,2) NOT NULL DEFAULT 0,
    expiry_date DATE NOT NULL
);

CREATE TABLE RechargeHistory (
    recharge_id INT IDENTITY(1,1) PRIMARY KEY,
    subscriber_id INT NOT NULL FOREIGN KEY REFERENCES Subscribers(subscriber_id),
    plan_id INT NOT NULL FOREIGN KEY REFERENCES Plans(plan_id),
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    recharged_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);

CREATE TABLE LowBalanceNotifications (
    notif_id INT IDENTITY(1,1) PRIMARY KEY,
    subscriber_id INT NOT NULL FOREIGN KEY REFERENCES Subscribers(subscriber_id),
    balance_snapshot DECIMAL(10,2) NOT NULL,
    message NVARCHAR(200) NOT NULL,
    created_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);

INSERT INTO Plans (plan_name, validity_days, min_recharge) VALUES
('Smart 199', 28, 199.00), ('Value 399', 56, 399.00);

INSERT INTO Subscribers (phone_number, plan_type, plan_id, balance, expiry_date) VALUES
('9800001001', 'PREPAID', 1, 25.00, DATEADD(DAY, 5, CAST(GETDATE() AS DATE))),
('9800001002', 'PREPAID', 2, 180.00, DATEADD(DAY, 20, CAST(GETDATE() AS DATE))),
('9800001003', 'PREPAID', 1, 12.50, DATEADD(DAY, 2, CAST(GETDATE() AS DATE))),
('9800001004', 'POSTPAID', 2, 0.00, DATEADD(DAY, 30, CAST(GETDATE() AS DATE)));

INSERT INTO RechargeHistory (subscriber_id, plan_id, amount) VALUES
(1, 1, 199.00), (2, 2, 399.00), (3, 1, 199.00);
GO

SELECT * FROM Subscribers;
