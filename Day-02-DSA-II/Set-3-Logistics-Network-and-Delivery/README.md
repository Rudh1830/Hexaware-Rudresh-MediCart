# Day 2 – Set 3: Logistics Network and Delivery Windows

## Problem Gist
A courier company optimizes hub-to-hub routing and delivery-window planning across a 10-hub national network while detecting duplicate parcel scans and palindromic routes.

## Tasks Covered (`logistics_network.py`)
1. BST of hub codes with height calculation.
2. Hash-set detection of parcels scanned twice at the same hub.
3. 10-hub adjacency list: BFS fewest-hops path and DFS reachability from `DEL`.
4. Sliding window for the 4-hour window with the highest average parcel count.
5. Two-pointer palindrome check ignoring case and separators.

## Sample Output
```text
[Task 1] Hub BST height (balanced order): 4
[Task 2] Duplicate parcel scans: [('P1', 'DEL')]
[Task 3] Fewest hops DEL->COK: ['DEL', 'AMD', 'BOM', 'BLR', 'COK']
[Task 3] Reachable from DEL (DFS): ['AMD', 'BLR', 'BOM', 'CCU', 'COK', 'DEL', 'HYD', 'JAI', 'MAA', 'PNQ']
[Task 4] Highest 4-hr window starts at hour 3, avg=135.00
[Task 5] Is 'DEL - BOM - BLR - BOM - DEL' palindrome? False
```
