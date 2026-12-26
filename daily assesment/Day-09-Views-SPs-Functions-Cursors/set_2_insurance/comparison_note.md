# Day 9 – Set 2: Comparison Note

- **Cursor vs Set-Based:** The cursor issues a separate `UPDATE` and `INSERT` per lapsed policy, holding locks longer and multiplying round trips. The set-based `UPDATE ... OUTPUT ... INTO` updates every lapsed policy **and** writes the audit trail atomically in a single statement.
- **SQL View vs MongoDB View:** `vw_policy_due` hides sensitive PII (`pan_number`, `ssn_last4`) via projection. `vw_unresolved_complaints` in MongoDB uses an aggregation pipeline (`$match` + `$project`) and is read-only.
