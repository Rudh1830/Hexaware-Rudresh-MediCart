# Day 4 – Set 3: Start-Stop-Continue Retro & Automation for DoD

## 1. Start – Stop – Continue Retrospective
- **Start:** Sharing OpenAPI contracts before Sprint Planning starts.
- **Stop:** Accepting mid-sprint scope additions without explicitly swapping out equal points.
- **Continue:** Protecting the Sprint Goal and counting only fully *Done* stories in velocity.

## 2. Three SMART Action Items
1. **Specific / Measurable / Achievable / Relevant / Time-bound:** Attach finalized OpenAPI schemas to **100% of API-dependent stories** before Sprint 5 Planning (Owner: Backend Lead).
2. Add an automated **contract-test check** in CI for `/api/grades/*` endpoints, targeting **zero integration blockers** in Sprint 5 (Owner: QA Engineer).
3. Enforce a **5-minute DoR gate** during backlog refinement for every story entering the top 30 points (Owner: Scrum Master).

---

## 3. How Automation Supports the Definition of Done (DoD)
- **Unit Tests:** Verify business logic (e.g., quiz grading & certificate fields) automatically on every commit, catching regressions in seconds.
- **Linting & Formatting:** Enforce consistent code style and flag common bugs before a human spends time reviewing the PR.
- **CI/CD Pipeline:** Runs build → lint → unit/integration tests → staging deploy on every pull request so *Done* means objectively verified and continuously releasable, never a subjective checklist.
