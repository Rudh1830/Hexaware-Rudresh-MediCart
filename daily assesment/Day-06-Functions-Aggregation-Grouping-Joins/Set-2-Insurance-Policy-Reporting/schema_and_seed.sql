-- Day 6 - Set 2: Insurance Policy Reporting — Schema & Seed Data (SQL Server 2025)

DROP TABLE IF EXISTS claims;
DROP TABLE IF EXISTS premiums;
DROP TABLE IF EXISTS policies;

CREATE TABLE policies (
    policy_id     INT PRIMARY KEY,
    policy_number VARCHAR(30) NOT NULL UNIQUE,
    customer_id   INT NOT NULL,
    agent_id      INT NOT NULL,
    product_name  VARCHAR(60) NOT NULL,
    status        VARCHAR(20) NOT NULL,
    start_date    DATE NOT NULL,
    end_date      DATE NOT NULL
);

CREATE TABLE premiums (
    premium_id INT PRIMARY KEY,
    policy_id  INT NOT NULL FOREIGN KEY REFERENCES policies(policy_id),
    amount     DECIMAL(12,2) NOT NULL,
    paid_date  DATE NOT NULL
);

CREATE TABLE claims (
    claim_id   INT PRIMARY KEY,
    policy_id  INT NOT NULL FOREIGN KEY REFERENCES policies(policy_id),
    claim_date DATE NOT NULL,
    amount     DECIMAL(12,2) NOT NULL
);

INSERT INTO policies VALUES
    (1, 'POL20260001', 101, 10, 'Health Plus', 'ACTIVE', DATEADD(YEAR, -2, CAST(GETDATE() AS DATE)), DATEADD(DAY, 15, CAST(GETDATE() AS DATE))),
    (2, 'POL20260002', 101, 10, 'Auto Shield', 'ACTIVE', DATEADD(MONTH, -6, CAST(GETDATE() AS DATE)), DATEADD(DAY, 180, CAST(GETDATE() AS DATE))),
    (3, 'POL20260003', 102, 11, 'Term Life',   'ACTIVE', DATEADD(YEAR, -4, CAST(GETDATE() AS DATE)), DATEADD(DAY, 25, CAST(GETDATE() AS DATE))),
    (4, 'POL20260004', 103, 12, 'Health Plus', 'ACTIVE', DATEADD(YEAR, -1, CAST(GETDATE() AS DATE)), DATEADD(DAY, 90, CAST(GETDATE() AS DATE)));

INSERT INTO premiums VALUES
    (201, 1, 18000.00, '2026-01-10'),
    (202, 2, 12500.00, '2026-06-15'),
    (203, 3, 25000.00, '2026-03-01'),
    (204, 4, 16000.00, '2026-05-20');

INSERT INTO claims VALUES
    (301, 1, '2026-08-05', 45000.00),
    (302, 3, '2026-09-12', 10000.00);
