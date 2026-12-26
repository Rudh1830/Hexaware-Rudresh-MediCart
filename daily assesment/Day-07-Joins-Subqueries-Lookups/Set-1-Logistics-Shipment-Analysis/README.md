# Day 7 – Set 1: Logistics Shipment Analysis

## Problem Gist
A logistics company analyzes shipments across hubs, carriers, customers, and delivery events using joins, subqueries, and MongoDB `$lookup`.

## Files & Tasks
- `advanced_reports.sql`: `INNER`, `LEFT`, and self joins (delayed shipments, idle hubs, employee-supervisor), `NOT EXISTS` relational division (customers shipping to every hub), subquery comparing carrier delay vs overall average, and nested subquery for second-highest shipping cost per hub.
- `reports.js`: 3 MongoDB `$lookup` pipelines joining shipments with delivery events, customers with shipments, and carriers with delay statistics.

## Expected Output / Notes
- Embedding is preferred over `$lookup` for bounded, frequently co-read child arrays (e.g., last few delivery events); `$lookup` is better for unbounded or shared reference collections.
