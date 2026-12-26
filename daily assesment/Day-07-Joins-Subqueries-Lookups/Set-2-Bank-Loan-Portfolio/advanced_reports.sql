-- Day 7 - Set 2: Bank Loan Portfolio (SQL Server 2025)

-- 1. Loans overdue by more than 3 instalments
SELECT l.loan_id, c.customer_name, l.overdue_instalments
FROM loans l
JOIN customers c ON l.customer_id = c.customer_id
WHERE l.overdue_instalments > 3;

-- 2. Customers with loans in more than one branch
SELECT customer_id, COUNT(DISTINCT branch_id) AS branch_count
FROM loans
GROUP BY customer_id
HAVING COUNT(DISTINCT branch_id) > 1;

-- 3. Guarantors who are also borrowers (SELF JOIN)
SELECT DISTINCT g.guarantor_id AS person_id
FROM loans g
INNER JOIN loans b ON g.guarantor_id = b.customer_id;

-- 4. Branches with no loans (LEFT JOIN)
SELECT b.branch_id, b.branch_name
FROM branches b
LEFT JOIN loans l ON b.branch_id = l.branch_id
WHERE l.loan_id IS NULL;

-- 5. Customers whose total loan exposure exceeds their branch average (correlated subquery)
SELECT l.customer_id, SUM(l.principal_amount) AS exposure
FROM loans l
GROUP BY l.customer_id, l.branch_id
HAVING SUM(l.principal_amount) > (
    SELECT AVG(l2.principal_amount) FROM loans l2 WHERE l2.branch_id = l.branch_id
);

-- 6. Customers with a loan but no repayment in last 60 days (NOT EXISTS)
SELECT DISTINCT l.customer_id
FROM loans l
WHERE NOT EXISTS (
    SELECT 1 FROM repayments r
    WHERE r.loan_id = l.loan_id AND r.repayment_date >= DATEADD(DAY, -60, GETDATE())
);

-- 7. Branches whose highest loan > bank-wide average of branch maximums (nested subquery)
SELECT branch_id, MAX(principal_amount) AS max_loan
FROM loans
GROUP BY branch_id
HAVING MAX(principal_amount) > (
    SELECT AVG(branch_max) FROM (
        SELECT MAX(principal_amount) AS branch_max FROM loans GROUP BY branch_id
    ) t
);

