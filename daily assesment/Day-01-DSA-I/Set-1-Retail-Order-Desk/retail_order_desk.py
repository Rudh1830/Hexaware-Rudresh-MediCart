"""Day 1 - Set 1: Retail Order Desk
Covers: Linear/Binary Search, O(n^2) vs O(n log n) Sorting, Hash-based Duplicate Detection,
Custom Stack & Queue vs Built-ins, Greedy vs Dynamic Programming Coin Change.
"""

from collections import deque
import csv
from datetime import datetime, timedelta
import os
import random
import time


def generate_or_load_orders(csv_path="orders.csv", n=50000):
    """Load orders.csv if present, otherwise generate a synthetic dataset of n orders."""
    if os.path.exists(csv_path):
        orders = []
        with open(csv_path, newline="", encoding="utf-8") as f:
            reader = csv.DictReader(f)
            for row in reader:
                orders.append({
                    "orderId": int(row["orderId"]),
                    "customerId": row["customerId"],
                    "amount": float(row["amount"]),
                    "createdAt": row["createdAt"],
                })
        return orders

    base = datetime(2026, 10, 14, 9, 0, 0)
    orders = []
    for i in range(1, n + 1):
        orders.append({
            "orderId": i,
            "customerId": random.randint(1, 5000),
            "amount": round(random.uniform(50.0, 5000.0), 2),
            "createdAt": (base + timedelta(seconds=random.randint(0, 3600))).strftime("%Y-%m-%d %H:%M:%S"),
        })
    # Inject duplicates (same customerId, amount, same minute)
    orders.append(orders[10].copy())
    orders.append(orders[25].copy())
    return orders


# 1. Searching
def linear_search(orders, target_id):
    for i, order in enumerate(orders):
        if order["orderId"] == target_id:
            return i
    return -1


def binary_search(orders, target_id):
    low, high = 0, len(orders) - 1
    while low <= high:
        mid = (low + high) // 2
        if orders[mid]["orderId"] == target_id:
            return mid
        elif orders[mid]["orderId"] < target_id:
            low = mid + 1
        else:
            high = mid - 1
    return -1


# 2. Sorting (descending by amount)
def insertion_sort_desc(arr):
    a = list(arr)
    for i in range(1, len(a)):
        key = a[i]
        j = i - 1
        while j >= 0 and a[j]["amount"] < key["amount"]:
            a[j + 1] = a[j]
            j -= 1
        a[j + 1] = key
    return a


def merge_sort_desc(arr):
    if len(arr) <= 1:
        return arr
    mid = len(arr) // 2
    left = merge_sort_desc(arr[:mid])
    right = merge_sort_desc(arr[mid:])
    merged = []
    i = j = 0
    while i < len(left) and j < len(right):
        if left[i]["amount"] >= right[j]["amount"]:
            merged.append(left[i])
            i += 1
        else:
            merged.append(right[j])
            j += 1
    merged.extend(left[i:])
    merged.extend(right[j:])
    return merged


# 3. Duplicate Detection (hash-based)
def detect_duplicates(orders):
    seen = set()
    duplicates = []
    for o in orders:
        minute_bucket = o["createdAt"][:16]  # YYYY-MM-DD HH:MM
        key = (o["customerId"], o["amount"], minute_bucket)
        if key in seen:
            duplicates.append(o)
        else:
            seen.add(key)
    return duplicates


# 4. Custom Stack & Queue
class OrderStack:
    def __init__(self):
        self._items = []

    def push(self, item):
        self._items.append(item)

    def pop(self):
        if not self._items:
            raise IndexError("pop from empty stack")
        return self._items.pop()

    def is_empty(self):
        return len(self._items) == 0


class DispatchQueue:
    def __init__(self):
        self._items = []
        self._head = 0

    def enqueue(self, item):
        self._items.append(item)

    def dequeue(self):
        if self._head >= len(self._items):
            raise IndexError("dequeue from empty queue")
        item = self._items[self._head]
        self._head += 1
        return item

    def is_empty(self):
        return self._head >= len(self._items)


# 5. Coin Change: Greedy vs Dynamic Programming
def greedy_min_coins(amount, coins):
    remaining = amount
    used = []
    for c in sorted(coins, reverse=True):
        while remaining >= c:
            used.append(c)
            remaining -= c
    return used if remaining == 0 else None


def dp_min_coins(amount, coins):
    dp = [float("inf")] * (amount + 1)
    parent = [-1] * (amount + 1)
    dp[0] = 0
    for a in range(1, amount + 1):
        for c in coins:
            if c <= a and dp[a - c] + 1 < dp[a]:
                dp[a] = dp[a - c] + 1
                parent[a] = c
    if dp[amount] == float("inf"):
        return None
    res = []
    cur = amount
    while cur > 0:
        c = parent[cur]
        res.append(c)
        cur -= c
    return res


if __name__ == "__main__":
    orders = generate_or_load_orders(n=50000)
    orders_sorted_id = sorted(orders, key=lambda x: x["orderId"])
    target_id = orders_sorted_id[-1]["orderId"]

    t0 = time.perf_counter()
    lin_idx = linear_search(orders_sorted_id, target_id)
    lin_time = (time.perf_counter() - t0) * 1000

    t0 = time.perf_counter()
    bin_idx = binary_search(orders_sorted_id, target_id)
    bin_time = (time.perf_counter() - t0) * 1000

    print(f"[Task 1] Linear Search: idx={lin_idx}, time={lin_time:.4f} ms")
    print(f"[Task 1] Binary Search: idx={bin_idx}, time={bin_time:.4f} ms")

    sample_10k = orders[:10000]
    sample_500 = orders[:500]  # keep demo fast; insertion sort O(n^2)
    t0 = time.perf_counter()
    _ = insertion_sort_desc(sample_500)
    ins_time = (time.perf_counter() - t0) * 1000

    t0 = time.perf_counter()
    _ = merge_sort_desc(sample_10k)
    mrg_time = (time.perf_counter() - t0) * 1000

    t0 = time.perf_counter()
    _ = sorted(sample_10k, key=lambda x: x["amount"], reverse=True)
    py_time = (time.perf_counter() - t0) * 1000

    print(f"[Task 2] Insertion Sort (500): {ins_time:.2f} ms | Merge Sort (10k): {mrg_time:.2f} ms | Built-in Timsort (10k): {py_time:.2f} ms")

    dups = detect_duplicates(orders)
    print(f"[Task 3] Duplicate orders detected: {len(dups)}")

    # Task 4: Custom vs built-in
    st = OrderStack()
    st.push("Edit-1")
    st.push("Edit-2")
    print(f"[Task 4] Custom Stack undo: {st.pop()}")

    q = DispatchQueue()
    q.enqueue("Order-101")
    q.enqueue("Order-102")
    dq = deque(["Order-101", "Order-102"])
    print(f"[Task 4] Custom Queue dequeue: {q.dequeue()} | deque popleft: {dq.popleft()}")

    # Task 5: Greedy fails on [1, 3, 4] for amount 6
    coins_fail = [1, 3, 4]
    amount = 6
    print(f"[Task 5] Amount={amount}, coins={coins_fail}")
    print(f"  Greedy result: {greedy_min_coins(amount, coins_fail)} (3 coins - suboptimal!)")
    print(f"  DP result:     {dp_min_coins(amount, coins_fail)} (2 coins - optimal!)")
