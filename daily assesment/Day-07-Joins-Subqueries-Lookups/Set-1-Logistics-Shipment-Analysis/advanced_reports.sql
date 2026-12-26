-- Day 7 - Set 1: Logistics Shipment Analysis (SQL Server 2025)

-- 1. Shipments delayed > 2 days with carrier names (INNER JOIN)
SELECT s.shipment_id, c.carrier_name, DATEDIFF(DAY, s.promised_date, s.delivered_date) AS delay_days
FROM shipments s
INNER JOIN carriers c ON s.carrier_id = c.carrier_id
WHERE DATEDIFF(DAY, s.promised_date, s.delivered_date) > 2;

-- 2. Hubs with no outbound shipments (LEFT JOIN)
SELECT h.hub_id, h.hub_name
FROM hubs h
LEFT JOIN shipments s ON h.hub_id = s.origin_hub_id
WHERE s.shipment_id IS NULL;

-- 3. Employees with their supervisors (SELF JOIN)
SELECT e.emp_name AS employee, m.emp_name AS supervisor
FROM employees e
LEFT JOIN employees m ON e.supervisor_id = m.emp_id;

-- 4. Customers who shipped to every hub (NOT EXISTS)
SELECT c.customer_id, c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1 FROM hubs h
    WHERE NOT EXISTS (
        SELECT 1 FROM shipments s
        WHERE s.customer_id = c.customer_id AND s.dest_hub_id = h.hub_id
    )
);

-- 5. Carriers whose average delay is above the overall average (ALL / Subquery)
SELECT c.carrier_name, AVG(DATEDIFF(DAY, s.promised_date, s.delivered_date) * 1.0) AS avg_delay
FROM carriers c
JOIN shipments s ON c.carrier_id = s.carrier_id
GROUP BY c.carrier_name
HAVING AVG(DATEDIFF(DAY, s.promised_date, s.delivered_date) * 1.0) >
       (SELECT AVG(DATEDIFF(DAY, promised_date, delivered_date) * 1.0) FROM shipments);

-- 6. Nested subquery: second-highest shipping cost per hub
SELECT s1.origin_hub_id, MAX(s1.shipping_cost) AS second_highest_cost
FROM shipments s1
WHERE s1.shipping_cost < (
    SELECT MAX(s2.shipping_cost)
    FROM shipments s2
    WHERE s2.origin_hub_id = s1.origin_hub_id
)
GROUP BY s1.origin_hub_id;

