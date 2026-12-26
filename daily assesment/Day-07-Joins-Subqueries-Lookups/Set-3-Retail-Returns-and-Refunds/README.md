# Day 7 – Set 3: Retail Returns and Refunds

## Problem Gist
A retailer investigates returns, refunds, products, and stores—including the classic `NULL` pitfall in `NOT IN`—using SQL Server 2025 and MongoDB 8.0.

## Files & Tasks
- `advanced_reports.sql`: Products with > 10% return rate, customers with returns but no refund, employee-manager self join, `NOT IN` `NULL` pitfall demonstration and fix with `NOT EXISTS`, and `ALL` comparison of store refunds within each region.
- `reports.js`: 3 MongoDB `$lookup` and aggregation pipelines on `returns`, `stores`, and `returns_feedback`.

## Expected Output / Notes
- When a subquery in `NOT IN` returns any `NULL`, SQL Server returns 0 rows; always prefer `NOT EXISTS` for anti-joins.
