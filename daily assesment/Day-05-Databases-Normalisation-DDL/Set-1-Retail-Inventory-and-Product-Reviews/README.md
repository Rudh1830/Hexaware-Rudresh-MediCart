# Day 5 – Set 1: Retail Inventory and Product Reviews

## Problem Gist
A retailer keeps stock in a single flat spreadsheet and stores customer reviews as free text. The goal is to normalize the relational data to **3NF** in SQL Server 2025 and model flexible product reviews in MongoDB 8.0.

## Files & Tasks
- `schema.sql`: Creates `RetailInventoryDB` with `Categories`, `Suppliers`, `Warehouses`, `Products`, and `Inventory` (PK, FK, UNIQUE, CHECK `quantity >= 0`, DEFAULT, cascading rules).
- `seed_data.sql`: Inserts 10 rows per table, demonstrates `UPDATE` / `DELETE` with before/after `SELECT`, and includes 4 commented constraint-violation tests.
- `collections.js`: Creates `product_reviews` collection with `$jsonSchema` validation and runs `insertMany`, `find`, `updateOne`, `deleteOne`.

## Expected Output / Notes
- Valid inserts succeed; duplicate SKU, missing category FK, negative quantity, and `NULL` product name are rejected by SQL Server constraints.
- MongoDB validator rejects review documents missing required fields or with `rating` outside `1..5`.
