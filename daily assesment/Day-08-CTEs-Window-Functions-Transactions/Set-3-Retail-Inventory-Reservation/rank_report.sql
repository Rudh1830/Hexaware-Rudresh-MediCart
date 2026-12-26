-- Day 8 - Set 3: Correlated Subquery, Top-3 per Category CTE & LEAD/LAG MoM Change

-- 1. Products whose stock is below the average for their category
SELECT p.product_id, p.category, p.stock_qty
FROM products p
WHERE p.stock_qty < (
    SELECT AVG(p2.stock_qty * 1.0)
    FROM products p2
    WHERE p2.category = p.category
);

-- 2. Top-3 products by sales within each category
WITH RankedProducts AS (
    SELECT category, product_id, total_sales,
           ROW_NUMBER() OVER (PARTITION BY category ORDER BY total_sales DESC) AS rn
    FROM product_sales_summary
)
SELECT category, product_id, total_sales, rn
FROM RankedProducts
WHERE rn <= 3;

-- 3. Month-on-month change in sales using LAG/LEAD
SELECT product_id, sales_month, monthly_sales,
       LAG(monthly_sales) OVER (PARTITION BY product_id ORDER BY sales_month) AS prev_month_sales,
       monthly_sales - LAG(monthly_sales) OVER (PARTITION BY product_id ORDER BY sales_month) AS mom_change
FROM monthly_product_sales;

