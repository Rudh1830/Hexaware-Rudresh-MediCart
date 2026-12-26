# Day 8 – Set 3: Retail Inventory Reservation

## Problem Gist
An online retailer reserves stock when an order is placed and rolls back if stock is insufficient, while also reporting category leaders and month-on-month sales changes.

## Files & Tasks
- `reservation.sql`: Atomic transaction decrementing stock (`WHERE stock_qty >= @Qty`), inserting the order, and inserting order lines; rolls back if `@@ROWCOUNT = 0`.
- `rank_report.sql`: Correlated subquery for below-average stock, CTE with `ROW_NUMBER()` for top-3 products per category, and `LAG()` for month-on-month sales change.
- `stock_update.js`: Single-document atomic stock decrement using MongoDB `$inc`.

## Expected Output / Notes
- Single-document updates with `$inc` are already atomic in MongoDB without multi-document transaction overhead.
