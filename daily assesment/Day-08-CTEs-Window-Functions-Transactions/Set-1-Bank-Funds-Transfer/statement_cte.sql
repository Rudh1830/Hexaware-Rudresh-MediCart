-- Day 8 - Set 1: Monthly Statement CTE with ROW_NUMBER and LAG
WITH MonthlyStatement AS (
    SELECT
        account_id,
        txn_id,
        txn_date,
        amount,
        balance_after,
        ROW_NUMBER() OVER (PARTITION BY account_id ORDER BY txn_date, txn_id) AS row_num,
        LAG(balance_after) OVER (PARTITION BY account_id ORDER BY txn_date, txn_id) AS prev_balance
    FROM transactions
    WHERE txn_date >= DATEADD(MONTH, -1, GETDATE())
)
SELECT account_id, row_num, txn_id, txn_date, amount, prev_balance, balance_after
FROM MonthlyStatement
ORDER BY account_id, row_num;

