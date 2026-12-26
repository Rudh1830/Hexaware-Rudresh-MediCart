# Day 4 – Set 1: 10-Day Sprint Burndown Chart & Interpretation

## Visual Chart (Mermaid XY Chart)
```mermaid
xychart-beta
    title "Sprint 4 Burndown (Story Points Remaining)"
    x-axis ["D0", "D1", "D2", "D3", "D4", "D5", "D6", "D7", "D8", "D9", "D10"]
    y-axis "Points Remaining" 0 --> 24
    line "Ideal" [22, 19.8, 17.6, 15.4, 13.2, 11.0, 8.8, 6.6, 4.4, 2.2, 0]
    line "Actual" [22, 22, 22, 19, 18, 13, 13, 8, 5, 5, 0]
```

## ASCII Fallback Chart
```text
Pts
22 | * (Ideal) # (Actual)
20 |   *   #
18 |     *   #
16 |       *   #
14 |         *   #
12 |           *   #
10 |             *
 8 |               *   #
 6 |                 *   #
 4 |                   *
 2 |                     *
 0 +-----------------------*#
    D0 D1 D2 D3 D4 D5 D6 D7 D8 D9 D10
```

## Trend Interpretation
- **Days 0–2 (Flat):** Normal ramp-up while `WAL-1` and `WAL-2` were in progress; no stories completed yet.
- **Day 3:** `WAL-1` (3 pts) moved to Done → remaining dropped from `22` to `19`.
- **Day 4 (Scope Swap):** Removing `WAL-5` (3) & `WAL-6` (3) and adding `WAL-7` (5) adjusted remaining points from `19` to `18` (`19 - 6 + 5 = 18`).
- **Days 5–10 (Strong Recovery):** Team completed `WAL-2` (5), `WAL-3` (5), `WAL-4` (3), and `WAL-7` (5), reaching **0 remaining points** on Day 10 (`3+5+5+3+5 = 21 pts` total delivered).
