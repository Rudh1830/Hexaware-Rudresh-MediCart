# Day 2 – Set 2: Insurance Claims Processing

## Problem Gist
An insurer must index claim IDs, detect duplicate or near-duplicate claim submissions, route claims through approval stages without loops, spot claim spikes after regional events, and merge regional claim lists.

## Tasks Covered (`insurance_claims.py`)
1. BST of claim IDs with insert and sorted inorder traversal.
2. Hashing after case/whitespace normalization to flag near-duplicate claims.
3. Directed approval graph: BFS shortest path and DFS cycle detection.
4. Sliding window for longest consecutive run of days with claims > 100.
5. Two-pointer merge of two sorted claim lists.

## Sample Output
```text
[Task 1] Claim BST inorder (sorted): [110, 201, 340, 502, 620, 750]
[Task 2] Duplicate/near-duplicate claims: [('C1', 'C2')]
[Task 3] Shortest path: ['registration', 'assessment', 'surveyor', 'settlement'] | Has loop: False
[Task 4] Longest consecutive days > 100 claims: 4
[Task 5] Merged claims: [101, 102, 105, 105, 115, 120, 130]
```
