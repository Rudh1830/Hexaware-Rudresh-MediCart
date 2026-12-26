# Day 6 – Set 2: Insurance Policy Reporting

## Problem Gist
An insurer's policy-administration team needs operational reports from `policies`, `customers`, `premiums`, and `claims`, plus aggregation insights on `claims_notes` in MongoDB 8.0.

## Files & Tasks
- `reports.sql`: 8 queries covering expiring policies (next 30 days with masked policy numbers), premium per product, multi-policy customers, claim ratio, policies without claims, age-band averages (`CASE`), monthly new policies, and top-5 agents.
- `reports.js`: 3 MongoDB pipelines for claims per status, average settlement days, and top-3 damage categories.

## Expected Output / Notes
- `WHERE` filters individual rows before grouping; `HAVING` filters aggregated groups after `GROUP BY`.
