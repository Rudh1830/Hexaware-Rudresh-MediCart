# Day 4 – Set 1: Day 3 Stand-up & Mid-Sprint Change Log

## 1. Daily Stand-up Update (Day 3)

| Developer | Yesterday | Today | Impediment |
|---|---|---|---|
| **Dev A (Backend)** | Completed `WAL-1` top-up API & unit tests. | Starting `WAL-3` atomic balance transaction & ledger rows. | None. |
| **Dev B (Frontend)** | Finished `WAL-1` UI and connected it to staging API. | Building `WAL-2` recipient lookup & transfer form. | Waiting on final error-code list for invalid phone numbers. |
| **Dev C (QA / Automation)** | Verified `WAL-1` happy & negative flows. | Writing concurrency test script for `WAL-3`. | Staging DB seed data missing 2 test accounts (flagged to SM). |

---

## 2. Mid-Sprint Change Request (Day 4): Refund-to-Wallet (`WAL-7`)

- **Business Request:** Add a **Refund-to-Wallet** feature (`WAL-7`, estimated at **5 Story Points**) for cancelled merchant orders.
- **Decision Owner:** **Product Owner** (owns backlog priority) in consultation with the **Developers** (confirm capacity impact and protect the Sprint Goal).

### Re-Prioritisation Summary
- **Added:** `WAL-7` – Refund-to-wallet (**+5 pts**, Must)
- **Removed / Deferred to Next Sprint:**
  - `WAL-5` – Filter transaction history by date range (**−3 pts**, Should)
  - `WAL-6` – Custom wallet nickname/avatar (**−3 pts**, Could)
- **Arithmetic Check:** `22 (initial) - 3 - 3 + 5 = 21 Story Points` (still within average velocity of `22.67` pts!).
- **Sprint Goal Impact:** Core transfer, atomic balance update (`WAL-2`, `WAL-3`), and receipt (`WAL-4`) remain untouched, keeping the Sprint Goal **fully protected**.
