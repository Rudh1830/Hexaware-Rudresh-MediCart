# Day 7 – Set 2: Bank Loan Portfolio

## Problem Gist
A bank's credit team analyzes loans, customers, branches, repayments, and guarantors using SQL Server joins/subqueries and MongoDB `$lookup`.

## Files & Tasks
- `advanced_reports.sql`: Overdue loans (> 3 instalments), multi-branch borrowers, guarantors who are also borrowers (self join), branches with no loans (`LEFT JOIN`), correlated subquery for exposure above branch average, `NOT EXISTS` for loans without recent repayments, and nested subquery for top branch maximums.
- `reports.js`: 3 MongoDB `$lookup` pipelines combining loans with customers, all repayments, and only the latest repayment (`$sort` + `$limit: 1`).

## Expected Output / Notes
- Correlated `NOT EXISTS` avoids scanning unmatched repayment history and handles `NULL` safely.
