# Day 1 – Set 3: Hospital Appointment Desk

## Problem Gist
A multi-speciality hospital manages a shared roster: fast patient lookups, sorting appointments by urgency and arrival time, preventing double-booked slots, tracking walk-in tokens/recent views, and maximizing non-overlapping appointments in a shift.

## Tasks Covered (`hospital_appointment_desk.py`)
1. Linear vs binary search over 20,000 patient records (1,000 lookups timed).
2. Selection Sort vs Quick Sort by `(urgency, arrival)` with swap/move counts.
3. Hash-set double-booking detection on `(patientId, slot)`.
4. Custom `TokenQueue` and `RecentPatientsStack` from scratch.
5. Dynamic programming vs greedy interval scheduling.

## Sample Output
```text
[Task 1] 1,000 lookups on 20k patients: Linear=664.47 ms | Binary=3.10 ms
[Task 2] Swaps/moves (300 appts): Selection=293 | Quick=2327
[Task 3] Double-booked slots found: 1
[Task 4] Next token: T-01 | Last viewed: Patient_101
[Task 5] Max appointments -> DP: 4, Greedy: 4
```

