# Day 2 – Set 1: E-Commerce Catalogue and Traffic Analysis

## Problem Gist
An e-commerce platform needs faster category browsing, instant SKU lookups, safe microservice deployment ordering, peak 3-hour traffic detection, and gift-card pair matching.

## Tasks Covered (`ecommerce_catalogue.py`)
1. Binary Search Tree of 15 product categories with insert, search, and traversals.
2. Chained hash table demonstrating a collision vs built-in `dict` lookup on 100,000 SKUs.
3. Directed graph deployment ordering (Kahn's BFS) with cycle detection.
4. Sliding window for the busiest continuous 3-hour window across 24 hours.
5. Two pointers on sorted prices to find all pairs summing to a gift-card value.

## Sample Output
```text
[Task 1] BST search 'Devices': True | Inorder sample: ['Ayurveda', 'BabyCare', 'Dental', 'Devices', 'Diabetes']
[Task 2] Chaining buckets: SKU10->4, SKU01->4 | bucket[4]=[('SKU10', 'Paracetamol'), ('SKU01', 'Vitamin C')]
[Task 2] Built-in dict lookup in 100k SKUs: 4.60 us
[Task 3] Has cycle: False | Deploy order: ['inventory', 'pricing', 'cart', 'checkout', 'payment']
[Task 4] Busiest 3-hour window: hours 15-17 (total=1490)
[Task 5] Pairs summing to 1000: [(250, 750), (400, 600)]
```
