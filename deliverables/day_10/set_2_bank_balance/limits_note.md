# Day 10 – Set 2: Trigger Limits & Loop Prevention

## Nested & Recursive Triggers
- **Nested Triggers:** Trigger A modifies Table B, firing Trigger B. SQL Server caps nesting at **`@@NESTLEVEL = 32`**, after which the transaction fails.
- **Recursive Triggers:** Disabled at DB level by default (`ALTER DATABASE ... SET RECURSIVE_TRIGGERS OFF`). If enabled, a trigger updating its own table can loop infinitely until level 32.

## How to Prevent Loops
1. Guard at the top of triggers with `IF @@NESTLEVEL > 1 RETURN;`.
2. Check changed columns with `IF NOT UPDATE(balance) RETURN;`.
3. Keep `RECURSIVE_TRIGGERS OFF` unless explicitly required.
4. Prefer `CHECK` constraints (`balance >= 0`) over triggers whenever a rule only inspects the current row.
