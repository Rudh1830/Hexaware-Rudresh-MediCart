# Day 3 — Definition of Ready (DoR) & Definition of Done (DoD)

Applies to all three Jira Scrum projects on `kce-team-hexa.atlassian.net`:
- **Set 1:** Online Grocery Delivery (`D3S1` — [Board 3](https://kce-team-hexa.atlassian.net/jira/software/projects/D3S1/boards/3))
- **Set 2:** Insurance Claims Portal (`D3S2` — [Board 4](https://kce-team-hexa.atlassian.net/jira/software/projects/D3S2/boards/4))
- **Set 3:** Hospital Appointment Booking (`D3S3` — [Board 5](https://kce-team-hexa.atlassian.net/jira/software/projects/D3S3/boards/5))

---

## Set 1 — Online Grocery Delivery Application (`D3S1`)

**Reference Story:** *Search groceries by keyword* (`D3S1-4`, **3 pts**)

### Definition of Ready (DoR)
- [ ] Story is written in `As a / I want / so that` format.
- [ ] Passes the **INVEST** checklist (Independent, Negotiable, Valuable, Estimable, Small, Testable).
- [ ] Acceptance criteria are written in **Given / When / Then** format (including at least one negative scenario where applicable).
- [ ] Dependencies on APIs, payment gateways, or third-party services are identified and cleared.
- [ ] Estimated using Fibonacci story points via Planning Poker.
- [ ] Priority assigned using **MoSCoW** (`Must-Have`, `Should-Have`, `Could-Have`).

### Definition of Done (DoD)
- [ ] Code is peer-reviewed and merged to the `main` branch.
- [ ] Unit and integration tests pass with no regressions.
- [ ] All Given / When / Then acceptance criteria are verified by QA.
- [ ] Linting, formatting, and basic security checks pass in CI.
- [ ] Relevant API/user documentation is updated.
- [ ] Feature is deployed to staging and ready for Sprint Review demo.

---

## Set 2 — Insurance Claims Portal (`D3S2`)

**Total Backlog Size:** 38 story points across 13 stories.

### Definition of Ready (DoR)
- [ ] Story represents a vertical, end-to-end slice of user value (not split by technical layer).
- [ ] Acceptance criteria cover happy path and validation-failure scenarios in **Given / When / Then**.
- [ ] Policy/compliance rules and required document formats (e.g., PDF/JPG up to 10 MB) are clarified.
- [ ] Dependencies (e.g., virus-scanning service, notification gateway) are identified.
- [ ] Estimated in Planning Poker (`1, 2, 3, 5, 8, 13`) with outlier discussions resolved.
- [ ] Linked to its parent Epic (`D3S2-1` to `D3S2-4`).

### Definition of Done (DoD)
- [ ] Pull request reviewed and approved by at least one peer developer.
- [ ] Unit, API, and validation tests pass in the build pipeline.
- [ ] OWASP file-upload and input-sanitisation checks pass.
- [ ] All acceptance criteria verified in the staging environment.
- [ ] Status transitions reflected accurately on the Jira board (`To Do → In Progress → In Review → Done`).
- [ ] Deployed to staging and demonstrated during Sprint Review.

---

## Set 3 — Hospital Appointment Booking Application (`D3S3`)

### Definition of Ready (DoR) — 6+ Checklist Items
1. [ ] Written in `As a / I want / so that` format with a clear patient, doctor, or admin persona.
2. [ ] Reviewed and passing against the **INVEST** criteria.
3. [ ] Acceptance criteria written in **Given / When / Then** format (including edge cases such as *slot already taken* and late cancellation).
4. [ ] UI wireframe and/or API contract is attached and agreed upon.
5. [ ] External dependencies (SMS gateway, push notification service, clinic schedule rules) are identified.
6. [ ] Sized collaboratively with Fibonacci story points (relative complexity, not hours).
7. [ ] Prioritised based on business value versus effort and linked to its parent Epic (`D3S3-1` to `D3S3-4`).

### Definition of Done (DoD) — 6+ Checklist Items
1. [ ] Code peer-reviewed and approved with zero unresolved review comments.
2. [ ] Automated unit tests pass with **≥ 80% code coverage**.
3. [ ] Integration and API contract tests pass.
4. [ ] Security and patient-data privacy checks pass.
5. [ ] All acceptance criteria verified by QA on mobile/staging build.
6. [ ] Release notes / technical documentation updated.
7. [ ] Deployed to staging and demo-ready for stakeholders.
