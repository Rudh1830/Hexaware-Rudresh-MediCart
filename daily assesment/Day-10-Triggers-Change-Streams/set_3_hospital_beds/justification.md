# Day 10 – Set 3: Justification – Constraint/SP vs Trigger

- **CHECK Constraint:** Best for single-row rules (e.g., `capacity > 0`, `status IN ('ADMITTED','DISCHARGED')`). Fastest, declarative, cannot be bypassed by bulk loads unless explicitly disabled.
- **Stored Procedure (`usp_AdmitPatient`):** Best when admission is a controlled business workflow (checking capacity with `UPDLOCK`, assigning bed numbers, returning an `OUTPUT` admission ID). Easier to test and debug than hidden triggers.
- **Trigger:** Best as a **last-line safety net / audit guarantee** when multiple apps or ad-hoc scripts write directly to `admissions` and must never exceed ward capacity or skip auditing.
- **Critical Alert Stream:** Emitting `critical` alerts to MongoDB `ward_alerts` and consuming them via a Change Stream decouples real-time dashboard/SMS notifications from SQL locking.
