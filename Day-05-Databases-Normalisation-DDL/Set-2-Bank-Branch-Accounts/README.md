# Day 5 – Set 2: Bank Branch Accounts and Customer Activity

## Problem Gist
A bank branch tracks accounts in a de-normalized sheet. Normalizing to 3NF/BCNF eliminates update/insert/delete anomalies while customer activity logs fit naturally in a MongoDB capped collection.

## Files & Tasks
- `schema.sql`: Creates `BankBranchDB` with `Branches`, `Customers`, and `Accounts` (`IDENTITY`, `UNIQUE`, `CHECK` for savings balance `>= 0`).
- `seed_data.sql`: Seeds sample records and queries recent high-value accounts using `AND`, `OR`, `IN`, and `BETWEEN`.
- `collections.js`: Creates capped collection `customer_activity_logs`, inserts 20 events, and queries the last 5 `LOGIN` events for `CUST-01`.

## Expected Output / Notes
- SQL retrieval returns qualifying accounts opened in the last 90 days.
- Capped collection automatically retains only the newest logs within the 1 MB / 1,000-doc limit—ideal for append-heavy audit trails.
