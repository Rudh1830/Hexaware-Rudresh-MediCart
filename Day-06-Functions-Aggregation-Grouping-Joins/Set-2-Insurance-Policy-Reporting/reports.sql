-- Day 6 - Set 2: Insurance Policy Reporting (SQL Server 2025)

-- 1. Policies expiring in the next 30 days
SELECT policy_id, CONCAT('POL-****-', RIGHT(policy_number, 4)) AS masked_policy, end_date
FROM policies
WHERE end_date BETWEEN CAST(GETDATE() AS DATE) AND DATEADD(DAY, 30, CAST(GETDATE() AS DATE));

-- 2. Premium collected per product
SELECT product_name, SUM(pr.amount) AS total_premium
FROM policies p
JOIN premiums pr ON p.policy_id = pr.policy_id
GROUP BY product_name;

-- 3. Customers with more than one active policy
SELECT customer_id, COUNT(*) AS active_policies
FROM policies
WHERE status = 'ACTIVE'
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- 4. Claim ratio per product
SELECT p.product_name,
       ROUND(COUNT(c.claim_id) * 1.0 / NULLIF(COUNT(DISTINCT p.policy_id), 0), 2) AS claim_ratio
FROM policies p
LEFT JOIN claims c ON p.policy_id = c.policy_id
GROUP BY p.product_name;

-- 5. Policies without claims
SELECT p.policy_id, p.policy_number
FROM policies p
LEFT JOIN claims c ON p.policy_id = c.policy_id
WHERE c.claim_id IS NULL;

-- 6. Average premium by policy age band
SELECT CASE
         WHEN DATEDIFF(YEAR, p.start_date, GETDATE()) < 1 THEN '0-1 yr'
         WHEN DATEDIFF(YEAR, p.start_date, GETDATE()) <= 3 THEN '1-3 yrs'
         ELSE '3+ yrs'
       END AS age_band,
       AVG(pr.amount) AS avg_premium
FROM policies p
JOIN premiums pr ON p.policy_id = pr.policy_id
GROUP BY CASE
         WHEN DATEDIFF(YEAR, p.start_date, GETDATE()) < 1 THEN '0-1 yr'
         WHEN DATEDIFF(YEAR, p.start_date, GETDATE()) <= 3 THEN '1-3 yrs'
         ELSE '3+ yrs'
       END;

-- 7. Monthly new policies
SELECT FORMAT(start_date, 'yyyy-MM') AS month, COUNT(*) AS new_policies
FROM policies
GROUP BY FORMAT(start_date, 'yyyy-MM')
ORDER BY month;

-- 8. Top-5 agents by premium
SELECT TOP 5 agent_id, SUM(pr.amount) AS total_premium
FROM policies p
JOIN premiums pr ON p.policy_id = pr.policy_id
GROUP BY agent_id
ORDER BY total_premium DESC;

