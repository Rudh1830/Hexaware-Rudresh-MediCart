-- Day 7 - Set 3: Retail Returns and Refunds (SQL Server 2025)

-- 1. Products with return rate > 10%
SELECT p.product_id, p.product_name,
       ROUND(COUNT(r.return_id) * 100.0 / NULLIF(COUNT(DISTINCT oi.order_item_id), 0), 2) AS return_rate_pct
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN returns r ON oi.order_item_id = r.order_item_id
GROUP BY p.product_id, p.product_name
HAVING COUNT(r.return_id) * 100.0 / NULLIF(COUNT(DISTINCT oi.order_item_id), 0) > 10;

-- 2. Customers with returns but no refund (NOT EXISTS)
SELECT DISTINCT r.customer_id
FROM returns r
WHERE NOT EXISTS (
    SELECT 1 FROM refunds rf WHERE rf.return_id = r.return_id
);

-- 3. Employees and their managers (SELF JOIN)
SELECT e.employee_name, m.employee_name AS manager_name
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.employee_id;

-- 4. Demonstrating the NULL pitfall in NOT IN vs NOT EXISTS
-- Pitfall: returns 0 rows if refunded_return_id contains any NULL
SELECT return_id FROM returns WHERE return_id NOT IN (SELECT return_id FROM refunds);
-- Safe fix using NOT EXISTS:
SELECT r.return_id FROM returns r
WHERE NOT EXISTS (SELECT 1 FROM refunds rf WHERE rf.return_id = r.return_id);

-- 5. Store refunds > ALL other stores in the same region
SELECT s.store_id, s.region, SUM(rf.refund_amount) AS store_refunds
FROM stores s
JOIN refunds rf ON s.store_id = rf.store_id
GROUP BY s.store_id, s.region
HAVING SUM(rf.refund_amount) >= ALL (
    SELECT SUM(rf2.refund_amount)
    FROM stores s2
    JOIN refunds rf2 ON s2.store_id = rf2.store_id
    WHERE s2.region = s.region
    GROUP BY s2.store_id
);

