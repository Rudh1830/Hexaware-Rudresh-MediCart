-- Day 6 - Set 3: Telecom Usage and Billing Reporting (SQL Server 2025)

-- 1. Total call minutes per plan
SELECT pl.plan_name, SUM(cr.duration_minutes) AS total_minutes
FROM subscribers s
JOIN plans pl ON s.plan_id = pl.plan_id
JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
GROUP BY pl.plan_name;

-- 2. Subscribers exceeding their data limit
SELECT s.subscriber_id, s.phone_number, SUM(cr.data_mb) AS used_mb, pl.data_limit_mb
FROM subscribers s
JOIN plans pl ON s.plan_id = pl.plan_id
JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
GROUP BY s.subscriber_id, s.phone_number, pl.data_limit_mb
HAVING SUM(cr.data_mb) > pl.data_limit_mb;

-- 3. Month-wise revenue
SELECT FORMAT(invoice_date, 'yyyy-MM') AS bill_month, SUM(amount) AS revenue
FROM invoices
GROUP BY FORMAT(invoice_date, 'yyyy-MM')
ORDER BY bill_month;

-- 4. Invoices overdue by more than 15 days
SELECT CONCAT('INV-', RIGHT('000000' + CAST(invoice_id AS VARCHAR(6)), 6)) AS formatted_invoice,
       DATEDIFF(DAY, due_date, GETDATE()) AS days_overdue,
       CASE WHEN DATEDIFF(DAY, due_date, GETDATE()) > 15 THEN 'CRITICAL' ELSE 'NORMAL' END AS due_status
FROM invoices
WHERE paid_date IS NULL AND DATEDIFF(DAY, due_date, GETDATE()) > 15;

-- 5. Subscribers with no usage
SELECT s.subscriber_id, s.phone_number
FROM subscribers s
LEFT JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
WHERE cr.call_id IS NULL;

-- 6. Average Revenue Per User (ARPU) by circle
SELECT s.circle, ROUND(AVG(i.amount), 2) AS arpu
FROM subscribers s
JOIN invoices i ON s.subscriber_id = i.subscriber_id
GROUP BY s.circle;

-- 7. Plan popularity
SELECT pl.plan_name, COUNT(s.subscriber_id) AS subscriber_count
FROM plans pl
LEFT JOIN subscribers s ON pl.plan_id = s.plan_id
GROUP BY pl.plan_name
ORDER BY subscriber_count DESC;

-- 8. Top-10 data consumers
SELECT TOP 10 subscriber_id, SUM(data_mb) AS total_data_mb
FROM call_records
GROUP BY subscriber_id
ORDER BY total_data_mb DESC;

