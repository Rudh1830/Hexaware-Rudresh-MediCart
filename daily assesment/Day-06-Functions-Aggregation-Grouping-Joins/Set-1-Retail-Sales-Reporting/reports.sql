-- Day 6 - Set 1: Retail Sales Reporting (SQL Server 2025)

-- 1. Top-5 products by revenue
SELECT TOP 5 p.product_name, SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC;

-- 2. Month-wise sales
SELECT FORMAT(order_date, 'yyyy-MM') AS sales_month, ROUND(SUM(total_amount), 2) AS monthly_sales
FROM orders
GROUP BY FORMAT(order_date, 'yyyy-MM')
ORDER BY sales_month;

-- 3. Customers with more than three orders
SELECT c.customer_name, COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 3;

-- 4. Average basket value per city
SELECT c.city, ROUND(AVG(o.total_amount), 2) AS avg_basket_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city;

-- 5. Orders without payment (LEFT JOIN)
SELECT o.order_id, o.order_date, o.total_amount
FROM orders o
LEFT JOIN payments py ON o.order_id = py.order_id
WHERE py.payment_id IS NULL;

-- 6. Customers with no orders
SELECT c.customer_id, UPPER(CONCAT(c.first_name, ' ', c.last_name)) AS full_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- 7. Product-category revenue share
SELECT p.category,
       ROUND(SUM(oi.quantity * oi.unit_price) * 100.0 /
             SUM(SUM(oi.quantity * oi.unit_price)) OVER (), 2) AS revenue_share_pct
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category;

-- 8. Day with the highest sales + DATEDIFF example
SELECT TOP 1 order_date, SUM(total_amount) AS daily_sales,
       DATEDIFF(DAY, order_date, GETDATE()) AS days_ago
FROM orders
GROUP BY order_date
ORDER BY daily_sales DESC;

