# Day 6 – Set 1: Retail Sales Reporting

## Problem Gist
The retail sales team needs daily and monthly management reports from `orders`, `order_items`, `customers`, and `products` in both SQL Server 2025 and MongoDB 8.0.

## Files & Tasks
- `reports.sql`: 8 analytical queries covering top-5 products, month-wise sales, repeat customers (`HAVING > 3`), average basket per city, unpaid orders (`LEFT JOIN`), inactive customers, category revenue share, and peak sales day.
- `reports.js`: 3 MongoDB aggregation pipelines (`$match`, `$group`, `$sort`, `$limit`) mirroring month-wise sales, top products, and average basket value per city.

## Expected Output / Notes
- Uses `UPPER`, `CONCAT`, `DATEDIFF`, `FORMAT`, and `ROUND` for readable reporting.
- `COUNT(*)` counts all rows including `NULL`s; `COUNT(col)` and `AVG(col)` ignore `NULL`s.
