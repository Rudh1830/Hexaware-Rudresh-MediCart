# Day 4 – Set 1: Sprint Retrospective & DoD-to-Pipeline Mapping

## 1. Sprint Retrospective
- **What Went Well:**
  - Quick, collaborative handling of the Day 4 `WAL-7` scope swap without losing the Sprint Goal.
  - Concurrency tests caught a subtle double-spend race condition before staging.
- **What to Improve:**
  - Staging DB test accounts were missing on Day 3, slowing QA start time.
  - Error-code contracts were finalized slightly after frontend started coding.
- **Action Items (with Owners):**
  1. **Owner: Dev C (QA)** — Automate staging seed-data script before Day 1 of Sprint 5.
  2. **Owner: Dev A (Backend)** — Publish OpenAPI error-code table during Backlog Refinement.

---

## 2. Definition of Done (DoD) → CI/CD Build Pipeline Mapping

Every DoD requirement maps directly to an automated or gated stage in our delivery pipeline:

| Pipeline Stage | DoD Requirement Verified | Gate / Check |
|---|---|---|
| **1. Build** | Code compiles cleanly with dependencies resolved. | `python -m compileall` / Docker build succeeds. |
| **2. Test** | Unit, integration, and concurrency tests pass; no regressions. | `pytest` with ≥ 80% coverage threshold. |
| **3. Review** | Code quality, security hygiene, and peer approval. | Linter (`ruff`/`flake8`) passes + 1 mandatory PR approval. |
| **4. Merge** | Trunk remains deployable and traceable. | Squash-merge to `main` only after stages 1–3 are green; auto-deploy to staging. |

By automating these checks, the team eliminates manual "works on my machine" surprises and ensures every merged story is truly *Done*.
