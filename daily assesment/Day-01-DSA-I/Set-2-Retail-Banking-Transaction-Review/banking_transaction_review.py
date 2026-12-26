"""Day 1 - Set 2: Retail Banking Transaction Review
Covers: Binary vs Linear Search comparisons, Stable Sorting (Insertion vs Merge),
Duplicate Postings (Hash Map), Custom Queue & Stack, Divide-and-Conquer Min/Max.
"""

from datetime import datetime, timedelta
import random
import time


def generate_transactions(n=100000):
    base = datetime(2026, 10, 14, 8, 0, 0)
    txns = []
    for i in range(1, n + 1):
        txns.append({
            "txnId": i,
            "account": f"ACC{random.randint(1000, 9999)}",
            "merchant": random.choice(["AMAZON", "SWIGGY", "MEDICART", "SHELL", "UBER"]),
            "amount": round(random.uniform(10.0, 25000.0), 2),
            "postedAt": (base + timedelta(seconds=random.randint(0, 7200))).strftime("%Y-%m-%d %H:%M:%S"),
        })
    # Add duplicate within 60 seconds
    dup = txns[50].copy()
    dup["txnId"] = n + 1
    txns.append(dup)
    return txns


def binary_search_with_count(arr, target):
    low, high, comps = 0, len(arr) - 1, 0
    while low <= high:
        mid = (low + high) // 2
        comps += 1
        if arr[mid]["txnId"] == target:
            return mid, comps
        elif arr[mid]["txnId"] < target:
            low = mid + 1
        else:
            high = mid - 1
    return -1, comps


def linear_search_with_count(arr, target):
    comps = 0
    for i, item in enumerate(arr):
        comps += 1
        if item["txnId"] == target:
            return i, comps
    return -1, comps


def insertion_sort_by_date(arr):
    a = list(arr)
    for i in range(1, len(a)):
        key = a[i]
        j = i - 1
        while j >= 0 and a[j]["postedAt"] > key["postedAt"]:
            a[j + 1] = a[j]
            j -= 1
        a[j + 1] = key
    return a


def merge_sort_by_date(arr):
    if len(arr) <= 1:
        return arr
    mid = len(arr) // 2
    left = merge_sort_by_date(arr[:mid])
    right = merge_sort_by_date(arr[mid:])
    res, i, j = [], 0, 0
    while i < len(left) and j < len(right):
        if left[i]["postedAt"] <= right[j]["postedAt"]:  # <= preserves stability
            res.append(left[i])
            i += 1
        else:
            res.append(right[j])
            j += 1
    res.extend(left[i:])
    res.extend(right[j:])
    return res


def detect_duplicate_postings(txns):
    last_seen = {}
    duplicates = []
    for t in txns:
        key = (t["account"], t["amount"], t["merchant"])
        ts = datetime.strptime(t["postedAt"], "%Y-%m-%d %H:%M:%S")
        if key in last_seen and abs((ts - last_seen[key]).total_seconds()) <= 60:
            duplicates.append(t)
        last_seen[key] = ts
    return duplicates


class ReviewQueue:
    def __init__(self):
        self.data = []
        self.front = 0

    def enqueue(self, item):
        self.data.append(item)

    def dequeue(self):
        if self.front >= len(self.data):
            raise IndexError("empty queue")
        val = self.data[self.front]
        self.front += 1
        return val


class AdjustmentStack:
    def __init__(self):
        self.data = []

    def push(self, item):
        self.data.append(item)

    def pop(self):
        if not self.data:
            raise IndexError("empty stack")
        return self.data.pop()


def divide_and_conquer_minmax(values, low, high):
    if low == high:
        return values[low], values[low]
    if high == low + 1:
        return (values[low], values[high]) if values[low] < values[high] else (values[high], values[low])
    mid = (low + high) // 2
    min1, max1 = divide_and_conquer_minmax(values, low, mid)
    min2, max2 = divide_and_conquer_minmax(values, mid + 1, high)
    return min(min1, min2), max(max1, max2)


if __name__ == "__main__":
    txns = generate_transactions(100000)
    sorted_txns = sorted(txns, key=lambda x: x["txnId"])

    _, best_bin = binary_search_with_count(sorted_txns, sorted_txns[len(sorted_txns) // 2]["txnId"])
    _, worst_bin = binary_search_with_count(sorted_txns, -1)
    _, worst_lin = linear_search_with_count(sorted_txns, -1)
    print(f"[Task 1] Binary comparisons: best={best_bin}, worst={worst_bin} | Linear worst={worst_lin}")

    sample = txns[:500]
    ins_sorted = insertion_sort_by_date(sample)
    mrg_sorted = merge_sort_by_date(sample)
    print(f"[Task 2] Stability verified (Insertion == Merge): {ins_sorted == mrg_sorted}")

    dups = detect_duplicate_postings(txns)
    print(f"[Task 3] Duplicate postings within 60s: {len(dups)}")

    rq = ReviewQueue()
    rq.enqueue("TXN-1")
    rq.enqueue("TXN-2")
    st = AdjustmentStack()
    st.push("ADJ-1")
    print(f"[Task 4] Dequeued: {rq.dequeue()} | Reversed adjustment: {st.pop()}")

    amounts = [t["amount"] for t in txns[:10000]]
    t0 = time.perf_counter()
    dc_min, dc_max = divide_and_conquer_minmax(amounts, 0, len(amounts) - 1)
    t_dc = (time.perf_counter() - t0) * 1000

    t0 = time.perf_counter()
    bf_min, bf_max = min(amounts), max(amounts)
    t_bf = (time.perf_counter() - t0) * 1000
    print(f"[Task 5] D&C min={dc_min}, max={dc_max} ({t_dc:.2f} ms) | Brute-force ({t_bf:.2f} ms)")

