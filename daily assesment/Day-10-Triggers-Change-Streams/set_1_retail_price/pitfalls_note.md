# Day 10 – Set 1: Trigger Pitfalls & Local Replica Set Runbook

## 1. Two Key Risks of Triggers
1. **Hidden Business Logic:** Developers reading application code cannot immediately see side effects (audits, silent row filtering), making debugging and onboarding harder.
2. **Cascading / Recursive Execution:** One trigger's DML can fire another trigger (up to SQL Server's 32-level `@@NESTLEVEL` limit), causing hard-to-trace performance issues or loops.

## 2. When Application Code Is Better
- External integrations (sending emails, calling payment APIs, Slack alerts) belong in application code or a message queue—never inside a database trigger holding row locks during an open transaction.

## 3. MongoDB Change Streams vs SQL Triggers
- **Change Streams** are **asynchronous** (tail the replica set **oplog**), decoupled from the write transaction, and cannot *reject* a write.
- **SQL Triggers** are **synchronous**, run inside the same transaction, and can *block/rollback* invalid writes.

## 4. Local Replica Set Runbook (Required for Change Streams)
```powershell
mongod --replSet rs0 --dbpath C:\data\db --port 27017
# In a second terminal:
mongosh --eval "rs.initiate()"
```
