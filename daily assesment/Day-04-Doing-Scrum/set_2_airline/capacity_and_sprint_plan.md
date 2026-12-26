# Day 4 – Set 2: Airline Web Check-in – Capacity & Sprint Plan

## 1. Team Capacity Calculation
- Team size: **6 Developers**
- Working days in Sprint: **8 Days**
- Focus factor: **0.70 (70%)** (accounts for ceremonies, reviews, support, and context switching)
- **Arithmetic:**
  $$\text{Available Capacity} = 6 \times 8 \times 0.70 = 33.6 \text{ ideal dev-days}$$
  - In hours (8 hrs/day): `33.6 × 8 = 268.8 ideal hours`
- **Historical conversion:** `~1.4 ideal dev-days per Story Point` → `33.6 / 1.4 = 24 Story Points`
- **Committed Sprint Backlog:** **24 Story Points**

## 2. Sprint Goal
> Enable passengers to check in online, choose standard seats, pay for seat upgrades, and download mobile boarding passes with zero duplicate seat assignments.

## 3. Selected Backlog & DoR Check

| Key | Story Summary | Pts | DoR Passed? | Notes |
|---|---|---|---|---|
| `AIR-1` | Lookup booking by PNR & last name | 3 | ✅ Yes | API contract & AC ready. |
| `AIR-2` | Display live seat map with availability | 5 | ✅ Yes | Wireframes & mock data ready. |
| `AIR-3` | Select & confirm free standard seat | 5 | ✅ Yes | Concurrency AC defined. |
| `AIR-4` | Generate mobile boarding pass (QR/PDF) | 3 | ✅ Yes | QR library selected. |
| `AIR-5` | Purchase paid seat upgrade via gateway | 5 | ⚠️ Conditional | Sandbox dependency flagged. |
| `AIR-6` | Send boarding pass via email | 3 | ✅ Yes | Email template approved. |
| **Total** | | **24** | | |
