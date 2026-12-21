# Day 6 – Set 3: Telecom Usage and Billing Reporting

## Problem Gist
A telecom operator needs usage and billing summaries across `subscribers`, `plans`, `call_records`, and `invoices` in SQL Server 2025, plus event aggregations in MongoDB 8.0.

## Files & Tasks
- `reports.sql`: 8 queries covering call minutes per plan, subscribers exceeding data limits, month-wise revenue, overdue invoices (> 15 days), zero-usage subscribers, ARPU by circle, plan popularity, and top-10 data consumers.
- `reports.js`: 3 MongoDB pipelines over `usage_events` for hourly usage, average session length, and busiest cell tower.

## Expected Output / Notes
- `CONCAT`/`RIGHT`/`CASE` format invoice IDs (`INV-000123`) and overdue status (`CRITICAL` vs `NORMAL`).
