# Day 4 – Set 2: Impediment Log – Payment-Gateway Sandbox Outage

| Field | Details |
|---|---|
| **Impediment ID** | `IMP-04` |
| **Affected Story** | `AIR-5` – Purchase paid seat upgrade via gateway (5 pts) |
| **Description** | External payment-gateway sandbox API returns `HTTP 503` for all test card transactions since Day 3, 10:00 AM. |
| **Impact** | Blocks end-to-end integration testing of paid seat upgrades; risks `AIR-5` not meeting DoD by Sprint end. |
| **Owner** | Scrum Master (coordination) & Dev B (mock fallback). |
| **Escalation Path** | Level 1: Vendor Support Ticket (`#PG-88412`, immediate) → Level 2: Vendor Account Manager (if unresolved after 4 hrs) → Level 3: VP Engineering (after 24 hrs). |
| **Expected Resolution (ETA)** | 24 hours (Day 4, 10:00 AM). |
| **Scrum Master Actions** | 1. Opened P1 vendor ticket and scheduled a 15-min check-in.<br>2. Directed devs to implement a **contract-compatible mock stub** so UI and unit tests continue unblocked.<br>3. Informed Product Owner of potential deferral option if outage exceeds 48 hrs. |
