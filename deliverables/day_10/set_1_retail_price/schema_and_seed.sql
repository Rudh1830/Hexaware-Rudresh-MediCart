-- Day 10 - Set 1: Retail Price Change Audit (Schema & Seed Data)
CREATE DATABASE PriceAuditDB;
GO
USE PriceAuditDB;
GO

CREATE TABLE dbo.product_price (
    product_id INT IDENTITY(1,1) PRIMARY KEY,
    sku VARCHAR(30) NOT NULL UNIQUE,
    cost_price DECIMAL(10,2) NOT NULL CHECK (cost_price >= 0),
    selling_price DECIMAL(10,2) NOT NULL CHECK (selling_price >= 0)
);

CREATE TABLE dbo.price_audit (
    audit_id INT IDENTITY(1,1) PRIMARY KEY,
    product_id INT NOT NULL,
    old_price DECIMAL(10,2) NOT NULL,
    new_price DECIMAL(10,2) NOT NULL,
    changed_by NVARCHAR(128) NOT NULL DEFAULT SUSER_SNAME(),
    changed_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);

CREATE TABLE dbo.price_reject_log (
    reject_id INT IDENTITY(1,1) PRIMARY KEY,
    product_id INT NOT NULL,
    attempted_price DECIMAL(10,2) NOT NULL,
    cost_price DECIMAL(10,2) NOT NULL,
    attempted_by NVARCHAR(128) NOT NULL DEFAULT SUSER_SNAME(),
    attempted_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);

INSERT INTO dbo.product_price (sku, cost_price, selling_price) VALUES
('MED-101', 50.00, 80.00),
('MED-102', 120.00, 180.00),
('MED-103', 200.00, 260.00);
GO
