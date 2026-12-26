# Day 4 – Set 3: Stand-up Blocker & Sprint Velocity Calculation

## 1. Blocked Developer Stand-up & SM Follow-up
- **Dev Statement:**
  - *Yesterday:* Built the quiz-submission UI for `ELR-2`.
  - *Today:* Ready to integrate score persistence for `ELR-4`.
  - *Blocker:* **Missing API contract** for the `/api/grades/history` endpoint from the Platform team.
- **Scrum Master Action:**
  - Immediately paired Dev with the Platform API lead for a 15-minute contract alignment call, posted the finalized JSON schema in the ticket, and flagged it as a DoR improvement for future refinement sessions.

---

## 2. Sprint Velocity Calculation (80%-Done Rule)

| Key | Story | Points | End-of-Sprint Status | Counted Toward Velocity |
|---|---|---|---|---|
| `ELR-1` | Track video lesson completion | 5 | Done | **5** |
| `ELR-2` | Submit module quiz & auto-grade | 5 | Done | **5** |
| `ELR-3` | Completion summary dashboard | 8 | **80% Done (Not Done)** | **0** |
| `ELR-4` | Save quiz attempts & score history | 5 | Done | **5** |
| `ELR-7` | Certificate download (swapped in) | 5 | Done | **5** |
| `ELR-6` | Dark-mode toggle | 2 | Done | **2** |
| **Total** | | **30** | | **22** |

### Why Partially Done Work Counts as 0 Points
- Under Scrum, **only Done (DoD-compliant, shippable) stories count toward velocity**.
- `ELR-3` (8 pts at 80% done) carries **0 points** in this Sprint and returns to the Product Backlog to be finished and counted in the Sprint where it reaches *Done* — preventing inflated, inaccurate velocity forecasts.
