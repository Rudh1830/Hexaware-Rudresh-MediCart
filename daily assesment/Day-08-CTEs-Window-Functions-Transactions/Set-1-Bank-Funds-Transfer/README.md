# Day 8 – Set 1: Bank Funds Transfer

## Problem Gist
A bank's core system must transfer funds atomically so either both debit and credit succeed or neither does, with partial rollback support for fees.

## Files & Tasks
- `transfer.sql`: `BEGIN TRAN` / `COMMIT` / `ROLLBACK` with `TRY...CATCH`, `THROW`, balance/status validation, and `SAVE TRAN BeforeFee` savepoint.
- `statement_cte.sql`: Monthly statement CTE using `ROW_NUMBER()` and `LAG()` to show each transaction alongside the previous balance.
- `transaction.js`: MongoDB multi-document session transaction (`startTransaction`, `commitTransaction`, `abortTransaction`).

## Expected Output / Notes
- `READ COMMITTED` prevents dirty reads; `SNAPSHOT` isolation uses row versioning to prevent readers from blocking writers.
