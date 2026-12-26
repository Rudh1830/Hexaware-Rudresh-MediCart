# Day 1 – Set 2: Retail Banking Transaction Review

## Problem Gist
A retail bank's operations team audits daily card transactions: quick lookups by transaction ID, stable chronological statements, early warnings on duplicate postings, manual-review queues/stacks, and min/max amount discovery.

## Tasks Covered (`banking_transaction_review.py`)
1. Binary search vs linear search comparison counts on 100,000 sorted transaction IDs.
2. Insertion Sort vs Merge Sort by posting date, preserving stability for equal timestamps.
3. Hash-map duplicate detection (same account, amount, merchant within 60 seconds).
4. Custom `ReviewQueue` (FIFO) and `AdjustmentStack` (LIFO) without library collections.
5. Divide-and-conquer min/max transaction amount vs brute-force scan.

## Sample Output
```text
[Task 1] Binary comparisons: best=1, worst=16 | Linear worst=100001
[Task 2] Stability verified (Insertion == Merge): True
[Task 3] Duplicate postings within 60s: 1
[Task 4] Dequeued: TXN-1 | Reversed adjustment: ADJ-1
[Task 5] D&C min=10.16, max=24998.79 (1.95 ms) | Brute-force (0.17 ms)
```

