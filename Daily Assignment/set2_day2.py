import math
import random
from collections import defaultdict


# Task 1: Binary vs Linear Search with Comparison Counts
def binary_search_count(arr, target):
    lo, hi = 0, len(arr) - 1
    comps = 0
    while lo <= hi:
        mid = (lo + hi) // 2
        comps += 1
        if arr[mid] == target:
            return mid, comps
        elif arr[mid] < target:
            lo = mid + 1
        else:
            hi = mid - 1
    return -1, comps


def linear_search_count(arr, target):
    comps = 0
    for i, val in enumerate(arr):
        comps += 1
        if val == target:
            return i, comps
    return -1, comps


# Task 2: Insertion Sort & Merge Sort (Stable)
def insertion_sort_statement(txns):
    arr = list(txns)
    for i in range(1, len(arr)):
        key = arr[i]
        j = i - 1
        while j >= 0 and arr[j]["posted_at"] > key["posted_at"]:
            arr[j + 1] = arr[j]
            j -= 1
        arr[j + 1] = key
    return arr


def merge_sort_statement(txns):
    if len(txns) <= 1:
        return list(txns)
    mid = len(txns) // 2
    left = merge_sort_statement(txns[:mid])
    right = merge_sort_statement(txns[mid:])
    merged = []
    i = j = 0
    while i < len(left) and j < len(right):
        if left[i]["posted_at"] <= right[j]["posted_at"]:
            merged.append(left[i])
            i += 1
        else:
            merged.append(right[j])
            j += 1
    merged.extend(left[i:])
    merged.extend(right[j:])
    return merged


# Task 3: Duplicate Postings (same account, amount, merchant within 60s)
def detect_duplicate_postings(txns):
    by_key = defaultdict(list)
    flagged = []
    for tx in txns:
        key = (tx["account"], tx["amount"], tx["merchant"])
        for prev in by_key[key]:
            if abs(tx["posted_at"] - prev["posted_at"]) <= 60:
                flagged.append((prev["txn_id"], tx["txn_id"], key))
        by_key[key].append(tx)
    return flagged


# Task 4: Queue & Stack from scratch (no collections module)
class ReviewQueue:
    def __init__(self):
        self.items = []
        self.head = 0

    def enqueue(self, item):
        self.items.append(item)

    def dequeue(self):
        if self.head >= len(self.items):
            return None
        val = self.items[self.head]
        self.head += 1
        return val


class AdjustmentStack:
    def __init__(self):
        self.items = []

    def push(self, item):
        self.items.append(item)

    def pop(self):
        return self.items.pop() if self.items else None


# Task 5: Divide-and-Conquer vs Brute-Force Min/Max
def minmax_dnc(amounts, lo, hi):
    if lo == hi:
        return amounts[lo], amounts[lo], 0
    if hi == lo + 1:
        if amounts[lo] < amounts[hi]:
            return amounts[lo], amounts[hi], 1
        return amounts[hi], amounts[lo], 1
    mid = (lo + hi) // 2
    l_min, l_max, c1 = minmax_dnc(amounts, lo, mid)
    r_min, r_max, c2 = minmax_dnc(amounts, mid + 1, hi)
    return min(l_min, r_min), max(l_max, r_max), c1 + c2 + 2


def minmax_bruteforce(amounts):
    mn = mx = amounts[0]
    comps = 0
    for v in amounts[1:]:
        comps += 1
        if v < mn:
            mn = v
        else:
            comps += 1
            if v > mx:
                mx = v
    return mn, mx, comps


def main():
    random.seed(7)
    # Task 1
    txn_ids = list(range(1, 100001))
    _, best_c = binary_search_count(txn_ids, txn_ids[50000])
    _, worst_c = binary_search_count(txn_ids, 99999999)
    avg_c = sum(binary_search_count(txn_ids, random.choice(txn_ids))[1] for _ in range(1000)) / 1000
    _, lin_worst = linear_search_count(txn_ids, 99999999)
    print(f"[Task 1] Binary comps -> best={best_c}, avg={avg_c:.2f}, worst={worst_c} | Linear worst={lin_worst}")

    # Task 2
    statement = [
        {"txn_id": "T1", "posted_at": 100, "desc": "Coffee"},
        {"txn_id": "T2", "posted_at": 100, "desc": "Fee"},
        {"txn_id": "T3", "posted_at": 50, "desc": "Grocery"},
        {"txn_id": "T4", "posted_at": 100, "desc": "Refund"},
    ]
    ins_sorted = insertion_sort_statement(statement)
    mrg_sorted = merge_sort_statement(statement)
    print("[Task 2] Insertion stable order:", [(x["txn_id"], x["posted_at"]) for x in ins_sorted])
    print("[Task 2] Merge stable order:    ", [(x["txn_id"], x["posted_at"]) for x in mrg_sorted])

    # Task 3
    postings = [
        {"txn_id": "TX10", "account": "ACC1", "amount": 50.0, "merchant": "M1", "posted_at": 1000},
        {"txn_id": "TX11", "account": "ACC1", "amount": 50.0, "merchant": "M1", "posted_at": 1045},
        {"txn_id": "TX12", "account": "ACC2", "amount": 75.0, "merchant": "M2", "posted_at": 1200},
    ]
    print("[Task 3] Duplicate postings:", detect_duplicate_postings(postings))

    # Task 4
    q = ReviewQueue()
    q.enqueue("TX10")
    q.enqueue("TX11")
    s = AdjustmentStack()
    s.push("ADJ_1")
    s.push("ADJ_2")
    print(f"[Task 4] Queue dequeue={q.dequeue()} | Stack pop={s.pop()}")

    # Task 5
    amounts = [round(random.uniform(1.0, 5000.0), 2) for _ in range(10000)]
    dnc_min, dnc_max, dnc_c = minmax_dnc(amounts, 0, len(amounts) - 1)
    bf_min, bf_max, bf_c = minmax_bruteforce(amounts)
    print(f"[Task 5] DnC=({dnc_min}, {dnc_max}, comps={dnc_c}) | Brute=({bf_min}, {bf_max}, comps={bf_c})")


if __name__ == "__main__":
    main()