"""Day 1 - Set 3: Hospital Appointment Desk
Covers: Linear/Binary Search on 20k patients (1,000 lookups), Selection vs Quick Sort
with swap counts, Double-booked slot detection, Custom Queue & Stack, DP vs Greedy scheduling.
"""

from bisect import bisect_right
import random
import time


def generate_patients(n=20000):
    return [{"patientId": i, "name": f"Patient_{i}"} for i in range(1, n + 1)]


def linear_search(arr, target_id):
    for i, p in enumerate(arr):
        if p["patientId"] == target_id:
            return i
    return -1


def binary_search(arr, target_id):
    lo, hi = 0, len(arr) - 1
    while lo <= hi:
        mid = (lo + hi) // 2
        if arr[mid]["patientId"] == target_id:
            return mid
        elif arr[mid]["patientId"] < target_id:
            lo = mid + 1
        else:
            hi = mid - 1
    return -1


def selection_sort_appointments(appts):
    a = list(appts)
    swaps = 0
    for i in range(len(a)):
        min_idx = i
        for j in range(i + 1, len(a)):
            if (a[j]["urgency"], a[j]["arrival"]) < (a[min_idx]["urgency"], a[min_idx]["arrival"]):
                min_idx = j
        if min_idx != i:
            a[i], a[min_idx] = a[min_idx], a[i]
            swaps += 1
    return a, swaps


def quick_sort_appointments(appts):
    swaps = [0]

    def _qs(a):
        if len(a) <= 1:
            return a
        pivot = (a[len(a) // 2]["urgency"], a[len(a) // 2]["arrival"])
        left, mid, right = [], [], []
        for x in a:
            key = (x["urgency"], x["arrival"])
            if key < pivot:
                left.append(x)
                swaps[0] += 1
            elif key > pivot:
                right.append(x)
                swaps[0] += 1
            else:
                mid.append(x)
        return _qs(left) + mid + _qs(right)

    return _qs(appts), swaps[0]


def detect_double_bookings(bookings):
    seen = set()
    conflicts = []
    for b in bookings:
        key = (b["patientId"], b["slot"])
        if key in seen:
            conflicts.append(b)
        else:
            seen.add(key)
    return conflicts


class TokenQueue:
    def __init__(self):
        self.items = []
        self.head = 0

    def enqueue(self, token):
        self.items.append(token)

    def dequeue(self):
        if self.head >= len(self.items):
            return None
        val = self.items[self.head]
        self.head += 1
        return val


class RecentPatientsStack:
    def __init__(self):
        self.items = []

    def push(self, patient):
        self.items.append(patient)

    def pop(self):
        return self.items.pop() if self.items else None


def max_appointments_dp(intervals):
    """intervals: list of (start, end). Returns max non-overlapping count using DP."""
    sorted_iv = sorted(intervals, key=lambda x: x[1])
    ends = [e for _, e in sorted_iv]
    n = len(sorted_iv)
    dp = [0] * (n + 1)
    for i in range(1, n + 1):
        s, _ = sorted_iv[i - 1]
        j = bisect_right(ends, s, 0, i - 1)
        dp[i] = max(dp[i - 1], 1 + dp[j])
    return dp[n]


def max_appointments_greedy(intervals):
    sorted_iv = sorted(intervals, key=lambda x: x[1])
    count, last_end = 0, -1
    for s, e in sorted_iv:
        if s >= last_end:
            count += 1
            last_end = e
    return count


if __name__ == "__main__":
    patients = generate_patients(20000)
    targets = [random.randint(1, 20000) for _ in range(1000)]

    t0 = time.perf_counter()
    for tid in targets:
        linear_search(patients, tid)
    lin_ms = (time.perf_counter() - t0) * 1000

    t0 = time.perf_counter()
    for tid in targets:
        binary_search(patients, tid)
    bin_ms = (time.perf_counter() - t0) * 1000
    print(f"[Task 1] 1,000 lookups on 20k patients: Linear={lin_ms:.2f} ms | Binary={bin_ms:.2f} ms")

    appts = [{"urgency": random.randint(1, 5), "arrival": random.randint(1, 500)} for _ in range(300)]
    _, sel_swaps = selection_sort_appointments(appts)
    _, qs_swaps = quick_sort_appointments(appts)
    print(f"[Task 2] Swaps/moves (300 appts): Selection={sel_swaps} | Quick={qs_swaps}")

    bookings = [
        {"patientId": 101, "slot": "09:00"},
        {"patientId": 102, "slot": "09:30"},
        {"patientId": 101, "slot": "09:00"},
    ]
    print(f"[Task 3] Double-booked slots found: {len(detect_double_bookings(bookings))}")

    tq = TokenQueue()
    tq.enqueue("T-01")
    tq.enqueue("T-02")
    rp = RecentPatientsStack()
    rp.push("Patient_101")
    print(f"[Task 4] Next token: {tq.dequeue()} | Last viewed: {rp.pop()}")

    intervals = [(9, 10), (9, 12), (10, 11), (11, 13), (12, 14), (13, 15)]
    print(f"[Task 5] Max appointments -> DP: {max_appointments_dp(intervals)}, Greedy: {max_appointments_greedy(intervals)}")

