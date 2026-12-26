# Day 1 – Set 1: Retail Order Desk

## Problem Gist
An online retailer processes ~50,000 orders/day. Support agents need fast order lookup, the warehouse needs orders ranked for dispatch, finance flags duplicate submissions before payment capture, and refunds require minimum coins/notes.

## Tasks Covered (`retail_order_desk.py`)
1. Linear search vs binary search over 50,000 orders by `orderId`.
2. `O(n²)` Insertion Sort vs `O(n log n)` Merge Sort vs built-in Timsort (descending by amount).
3. Hash-based duplicate detection (same `customerId`, `amount`, and minute bucket).
4. Custom `OrderStack` (undo last edit) and `DispatchQueue` vs `collections.deque`.
5. Greedy vs Dynamic Programming coin change showing Greedy fails on `[1, 3, 4]` for amount `6`.

## Sample Output
```text
[Task 1] Linear Search: idx=50001, time=3.6116 ms
[Task 1] Binary Search: idx=50001, time=0.0119 ms
[Task 2] Insertion Sort (500): 7.52 ms | Merge Sort (10k): 34.98 ms | Built-in Timsort (10k): 1.86 ms
[Task 3] Duplicate orders detected: 0
[Task 4] Custom Stack undo: Edit-2
[Task 4] Custom Queue dequeue: Order-101 | deque popleft: Order-101
[Task 5] Amount=6, coins=[1, 3, 4]
  Greedy result: [4, 1, 1] (3 coins - suboptimal!)
  DP result:     [3, 3] (2 coins - optimal!)
```

