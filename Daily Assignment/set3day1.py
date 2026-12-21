import random
import time


# Task 1: Linear vs Binary Search over 20,000 patient records
def linear_search_patients(records, target_id):
    for rec in records:
        if rec["patient_id"] == target_id:
            return rec
    return None


def binary_search_patients(sorted_records, target_id):
    lo, hi = 0, len(sorted_records) - 1
    while lo <= hi:
        mid = (lo + hi) // 2
        val = sorted_records[mid]["patient_id"]
        if val == target_id:
            return sorted_records[mid]
        elif val < target_id:
            lo = mid + 1
        else:
            hi = mid - 1
    return None


# Task 2: Selection Sort & Quick Sort by (urgency, arrival_time)
def selection_sort_appointments(appts):
    arr = [dict(x) for x in appts]
    swaps = 0
    n = len(arr)
    for i in range(n):
        min_idx = i
        for j in range(i + 1, n):
            key_j = (arr[j]["urgency"], arr[j]["arrival"])
            key_m = (arr[min_idx]["urgency"], arr[min_idx]["arrival"])
            if key_j < key_m:
                min_idx = j
        if min_idx != i:
            arr[i], arr[min_idx] = arr[min_idx], arr[i]
            swaps += 1
    return arr, swaps


def quick_sort_appointments(appts):
    arr = [dict(x) for x in appts]
    swaps = [0]

    def _qs(low, high):
        if low >= high:
            return
        pivot = (arr[high]["urgency"], arr[high]["arrival"])
        i = low
        for j in range(low, high):
            if (arr[j]["urgency"], arr[j]["arrival"]) <= pivot:
                if i != j:
                    arr[i], arr[j] = arr[j], arr[i]
                    swaps[0] += 1
                i += 1
        if i != high:
            arr[i], arr[high] = arr[high], arr[i]
            swaps[0] += 1
        _qs(low, i - 1)
        _qs(i + 1, high)

    _qs(0, len(arr) - 1)
    return arr, swaps[0]


# Task 3: Double-booked slot detection
class BookingTracker:
    def __init__(self):
        self.booked = set()

    def book(self, patient_id, slot):
        key = (patient_id, slot)
        if key in self.booked:
            return False
        self.booked.add(key)
        return True


# Task 4: Custom Queue & Stack from scratch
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


class HistoryStack:
    def __init__(self):
        self.items = []

    def push(self, patient_id):
        self.items.append(patient_id)

    def pop(self):
        return self.items.pop() if self.items else None


# Task 5: Dynamic Programming for max attendable overlapping appointments
def dp_max_appointments(slots):
    # slots: list of (start, end, label)
    slots_sorted = sorted(slots, key=lambda x: x[1])
    n = len(slots_sorted)
    dp = [0] * n
    choice = [[] for _ in range(n)]

    for i in range(n):
        start_i, end_i, label_i = slots_sorted[i]
        # Latest non-overlapping slot before i
        prev = -1
        for j in range(i - 1, -1, -1):
            if slots_sorted[j][1] <= start_i:
                prev = j
                break
        take_val = 1 + (dp[prev] if prev != -1 else 0)
        skip_val = dp[i - 1] if i > 0 else 0

        if take_val >= skip_val:
            dp[i] = take_val
            choice[i] = (choice[prev] if prev != -1 else []) + [label_i]
        else:
            dp[i] = skip_val
            choice[i] = list(choice[i - 1])

    return dp[-1] if n else 0, choice[-1] if n else []


def greedy_max_appointments(slots):
    # Earliest finish time heuristic (optimal for unweighted intervals)
    slots_sorted = sorted(slots, key=lambda x: x[1])
    picked = []
    last_end = -1
    for s, e, lbl in slots_sorted:
        if s >= last_end:
            picked.append(lbl)
            last_end = e
    return len(picked), picked


def main():
    random.seed(11)

    # Task 1
    patients = [{"patient_id": i, "name": f"Patient_{i}"} for i in range(1, 20001)]
    queries = [random.randint(1, 20000) for _ in range(1000)]

    t0 = time.perf_counter()
    for q in queries:
        linear_search_patients(patients, q)
    t_lin = (time.perf_counter() - t0) * 1000

    t0 = time.perf_counter()
    for q in queries:
        binary_search_patients(patients, q)
    t_bin = (time.perf_counter() - t0) * 1000
    print(f"[Task 1] 1,000 lookups -> Linear: {t_lin:.2f} ms | Binary: {t_bin:.3f} ms")

    # Task 2
    appts = [
        {"id": f"A{i}", "urgency": random.randint(1, 3), "arrival": random.randint(480, 1020)}
        for i in range(400)
    ]
    t0 = time.perf_counter()
    _, sel_swaps = selection_sort_appointments(appts)
    t_sel = (time.perf_counter() - t0) * 1000

    t0 = time.perf_counter()
    _, qs_swaps = quick_sort_appointments(appts)
    t_qs = (time.perf_counter() - t0) * 1000
    print(f"[Task 2] Selection: {t_sel:.2f} ms (swaps={sel_swaps}) | Quick: {t_qs:.2f} ms (swaps={qs_swaps})")

    # Task 3
    tracker = BookingTracker()
    b1 = tracker.book("P101", "09:00-09:30")
    b2 = tracker.book("P101", "09:00-09:30")
    print(f"[Task 3] First booking={b1}, Double booking={b2}")

    # Task 4
    tokens = TokenQueue()
    tokens.enqueue("TK-01")
    tokens.enqueue("TK-02")
    history = HistoryStack()
    history.push("P101")
    history.push("P205")
    print(f"[Task 4] Token dequeue={tokens.dequeue()} | Last viewed={history.pop()}")

    # Task 5
    slots = [
        (9, 12, "Long_Consult"),
        (9, 10, "Checkup_1"),
        (10, 11, "Checkup_2"),
        (11, 12, "Followup"),
        (10, 13, "Procedure"),
    ]
    dp_cnt, dp_list = dp_max_appointments(slots)
    gr_cnt, gr_list = greedy_max_appointments(slots)
    print(f"[Task 5] DP max={dp_cnt} {dp_list} | Greedy max={gr_cnt} {gr_list}")


if __name__ == "__main__":
    main()