# Day 4 — Definition of Ready (DoR) & Definition of Done (DoD)

Applies to all three Jira Scrum projects on `kce-team-hexa.atlassian.net`:
- **Set 1:** Digital Wallet Application (`D4S1` — [Board 6](https://kce-team-hexa.atlassian.net/jira/software/projects/D4S1/boards/6))
- **Set 2:** Airline Web Check-in (`D4S2` — [Board 7](https://kce-team-hexa.atlassian.net/jira/software/projects/D4S2/boards/7))
- **Set 3:** E-Learning Platform (`D4S3` — [Board 8](https://kce-team-hexa.atlassian.net/jira/software/projects/D4S3/boards/8))

---

## Set 1 — Digital Wallet Application (`D4S1`)

**Sprint Velocity Baseline:** `(21 + 24 + 23) / 3 = 22.67 → 23 pts`

### Definition of Ready (DoR)
- [ ] Story aligns with the measurable Sprint Goal (≥ 99% ledger accuracy for P2P transfers).
- [ ] OpenAPI / ledger contract is agreed before Sprint Day 2.
- [ ] Story is broken down into hour-estimated Subtasks (`D4S1-9`–`D4S1-15`) where applicable.
- [ ] Any mid-sprint change (e.g., Day 4 *refund-to-wallet*) has an approved equal-effort swap-out decision by the Product Owner and Developers.
- [ ] Acceptance criteria and test data are clearly defined.
- [ ] Sized in Fibonacci story points within the 23-point team capacity.

### Definition of Done (DoD) — Mapped to Build Pipeline
| Pipeline Stage | Quality Gate |
| :--- | :--- |
| **1. Build** | Clean compilation / packaging with zero build errors and dependencies locked. |
| **2. Test** | Unit and integration tests pass with **≥ 80% coverage**; ledger debit/credit invariants verified. |
| **3. Review** | Peer PR approval completed; linting, formatting, and static security scans pass. |
| **4. Merge** | Merged to `main` branch with green CI status; deployed to staging and ready for Sprint Review. |

---

## Set 2 — Airline Web Check-in (`D4S2`)

**Team Capacity:** `6 members × 8 working days × 70% focus factor = 33.6 ideal dev-days (~24 pts committed)`

### Definition of Ready (DoR)
- [ ] Clear `As a / I want / so that` statement linked to the check-in Sprint Goal.
- [ ] Acceptance criteria defined and testable in staging.
- [ ] External dependencies (e.g., payment-gateway sandbox) checked and confirmed available before commitment.
- [ ] Oversized stories (e.g., 13-pt *baggage & insurance*) split into smaller deliverable slices (5 pts each).
- [ ] No active unresolved blocker assigned to the story.
- [ ] Estimated and prioritised in Backlog Refinement.

### Definition of Done (DoD)
- [ ] Code peer-reviewed and merged cleanly to `main`.
- [ ] Unit, integration, and mock-gateway contract tests pass (used while sandbox is unavailable).
- [ ] All acceptance criteria verified for Sprint Review demo script.
- [ ] Any blocked dependency is logged in the Impediment Log with owner, impact, and escalation path.
- [ ] Deployed to staging and confirmed working end-to-end.
- [ ] Stakeholder feedback from Sprint Review captured on the backlog.

---

## Set 3 — E-Learning Platform (`D4S3`)

**Sprint Velocity:** Committed `30 pts` | Partially done `8 pts` (80% complete) = **0 pts counted** | Actual velocity = **`22 pts`**

### Definition of Ready (DoR)
- [ ] Signed API contract available before Sprint Planning (prevents mid-sprint blockers like the missing LMS contract).
- [ ] Story fits inside a single 10-day sprint and supports the Sprint Goal.
- [ ] Acceptance criteria are explicit and verifiable.
- [ ] Any mid-sprint scope addition (e.g., Day 6 *certificate download*) includes an explicit swap-out analysis (`Bookmark favorite courses`, 5 pts).
- [ ] Dependencies and technical risks are documented.
- [ ] Estimated with Fibonacci story points.

### Definition of Done (DoD)
- [ ] **100% complete** — partially finished work (e.g., 80% done dashboard) is **not** marked Done and counts as **0 velocity points**.
- [ ] Automated **unit tests** pass in CI.
- [ ] Automated **linting** and formatting checks pass with zero errors.
- [ ] CI/CD **pipeline** passes end-to-end before merge.
- [ ] Peer code review approved and merged to `main`.
- [ ] Acceptance criteria verified by QA and deployed to staging for demo.
