import bisect
import csv
import os
import random
import time
from collections import defaultdict, deque


def generate_orders_csv(filename="orders.csv", count=50000):
    customers = [f"CUST{i:05d}" for i in range(1, 5001)]
    base_ts = 1767225600  # epoch seconds
    with open(filename, "w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(["orderId", "customerId", "amount", "createdAt"])
        for i in range(1, count + 1):
            order_id = 1000000 + i
            cust_id = random.choice(customers)
            amount = round(random.uniform(10.0, 500.0), 2)
            created_at = base_ts + random.randint(0, 86400)
            writer.writerow([order_id, cust_id, amount, created_at])

        # Inject a few intentional duplicates within the same minute
        writer.writerow([9000001, "CUST00042", 199.99, base_ts + 120])
        writer.writerow([9000002, "CUST00042", 199.99, base_ts + 145])


def load_orders(filename="orders.csv"):
    if not os.path.exists(filename):
        generate_orders_csv(filename, count=50000)
    orders = []
    with open(filename, "r", newline="", encoding="utf-8") as f:
        reader = csv.DictReader(f)
        for row in reader:
            orders.append({
                "orderId": int(row["orderId"]),
                "customerId": row["customerId"],
                "amount": float(row["amount"]),
                "createdAt": int(row["createdAt"]),
            })
    return orders


# Task 1: Linear & Binary Search
def linear_search(orders, target_id):
    for order in orders:
        if order["orderId"] == target_id:
            return order
    return None


def binary_search(sorted_orders, target_id):
    lo, hi = 0, len(sorted_orders) - 1
    while lo <= hi:
        mid = (lo + hi) // 2
        mid_id = sorted_orders[mid]["orderId"]
        if mid_id == target_id:
            return sorted_orders[mid]
        elif mid_id < target_id:
            lo = mid + 1
        else:
            hi = mid - 1
    return None


# Task 2: O(n^2) and O(n log n) Sorting (descending by amount)
def insertion_sort_desc(items, trace_passes=0):
    arr = [dict(x) for x in items]
    for i in range(1, len(arr)):
        key = arr[i]
        j = i - 1
        while j >= 0 and arr[j]["amount"] < key["amount"]:
            arr[j + 1] = arr[j]
            j -= 1
        arr[j + 1] = key
        if i <= trace_passes:
            print(f"  [Insertion Pass {i}] top 5 amounts: {[x['amount'] for x in arr[:5]]}")
    return arr


def merge_sort_desc(items):
    if len(items) <= 1:
        return list(items)
    mid = len(items) // 2
    left = merge_sort_desc(items[:mid])
    right = merge_sort_desc(items[mid:])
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


# Task 3: Duplicate Order Detection (same customerId, amount, same minute)
def detect_duplicate_orders(orders):
    buckets = defaultdict(list)
    duplicates = []
    for order in orders:
        minute_bucket = order["createdAt"] // 60
        key = (order["customerId"], order["amount"], minute_bucket)
        if buckets[key]:
            duplicates.append((buckets[key][0]["orderId"], order["orderId"], key))
        buckets[key].append(order)
    return duplicates


# Task 4: Custom Stack & Queue vs Built-in
class Stack:
    def __init__(self):
        self._data = []

    def push(self, item):
        self._data.append(item)

    def pop(self):
        return self._data.pop() if self._data else None

    def peek(self):
        return self._data[-1] if self._data else None

    def __len__(self):
        return len(self._data)


class Queue:
    def __init__(self):
        self._data = []
        self._head = 0

    def enqueue(self, item):
        self._data.append(item)

    def dequeue(self):
        if self._head >= len(self._data):
            return None
        item = self._data[self._head]
        self._head += 1
        if self._head > 64 and self._head * 2 > len(self._data):
            self._data = self._data[self._head:]
            self._head = 0
        return item

    def __len__(self):
        return len(self._data) - self._head


# Task 5: Refund Coins (Greedy, Counterexample, DP)
def greedy_coins(amount, coins):
    coins_sorted = sorted(coins, reverse=True)
    result = []
    rem = amount
    for c in coins_sorted:
        count = rem // c
        result.extend([c] * count)
        rem %= c
    return result if rem == 0 else None


def dp_min_coins(amount, coins):
    inf = amount + 1
    dp = [inf] * (amount + 1)
    parent = [-1] * (amount + 1)
    dp[0] = 0
    for amt in range(1, amount + 1):
        for c in coins:
            if c <= amt and dp[amt - c] + 1 < dp[amt]:
                dp[amt] = dp[amt - c] + 1
                parent[amt] = c
    if dp[amount] == inf:
        return None
    used = []
    cur = amount
    while cur > 0:
        used.append(parent[cur])
        cur -= parent[cur]
    return used


def main():
    random.seed(42)
    orders = load_orders("orders.csv")
    print(f"Loaded {len(orders)} orders.")

    # Task 1
    target_id = orders[len(orders) // 2]["orderId"]
    t0 = time.perf_counter()
    res_lin = linear_search(orders, target_id)
    t_lin = (time.perf_counter() - t0) * 1000

    sorted_by_id = sorted(orders, key=lambda x: x["orderId"])
    t0 = time.perf_counter()
    res_bin = binary_search(sorted_by_id, target_id)
    t_bin = (time.perf_counter() - t0) * 1000
    print(f"[Task 1] Linear: {t_lin:.3f} ms (found={res_lin is not None}) | Binary: {t_bin:.3f} ms (found={res_bin is not None})")

    # Task 2
    sample_10k = orders[:10000]
    sample_small = orders[:20]
    print("[Task 2] First 3 passes of Insertion Sort (sample of 20):")
    insertion_sort_desc(sample_small, trace_passes=3)

    t0 = time.perf_counter()
    insertion_sort_desc(sample_10k[:2000])  # subset shown for fast run; full 10k benchmarked below if desired
    t_ins_2k = (time.perf_counter() - t0) * 1000

    t0 = time.perf_counter()
    merge_sort_desc(sample_10k)
    t_merge = (time.perf_counter() - t0) * 1000

    t0 = time.perf_counter()
    sorted(sample_10k, key=lambda x: x["amount"], reverse=True)
    t_builtin = (time.perf_counter() - t0) * 1000
    print(f"[Task 2] Insertion(2k): {t_ins_2k:.2f} ms | Merge(10k): {t_merge:.2f} ms | Built-in(10k): {t_builtin:.2f} ms")

    # Task 3
    dups = detect_duplicate_orders(orders)
    print(f"[Task 3] Duplicate orders detected: {len(dups)} -> {dups[:5]}")

    # Task 4
    undo_stack = Stack()
    undo_stack.push(("order_1001", "amount", 120.0))
    undo_stack.push(("order_1001", "amount", 150.0))
    dispatch_queue = Queue()
    for oid in [1001, 1002, 1003]:
        dispatch_queue.enqueue(oid)

    py_stack = [("order_1001", "amount", 120.0), ("order_1001", "amount", 150.0)]
    py_queue = deque([1001, 1002, 1003])
    print(f"[Task 4] Custom Stack pop={undo_stack.pop()} vs list pop={py_stack.pop()} | Custom Queue pop={dispatch_queue.dequeue()} vs deque popleft={py_queue.popleft()}")

    # Task 5
    greedy_res = greedy_coins(63, [1, 5, 10, 25])
    denom_fail = [1, 3, 4]
    greedy_fail = greedy_coins(6, denom_fail)
    dp_fix = dp_min_coins(6, denom_fail)
    print(f"[Task 5] Greedy(63, [1,5,10,25])={greedy_res} | Greedy(6, [1,3,4])={greedy_fail} | DP(6, [1,3,4])={dp_fix}")


if __name__ == "__main__":
    main()