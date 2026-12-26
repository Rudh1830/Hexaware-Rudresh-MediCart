# Day 9 – Set 1: Comparison Note

## 1. Cursor vs Set-Based SQL
| Aspect | Cursor (Row-by-Row) | Set-Based `INSERT...SELECT` |
|---|---|---|
| **Execution Model** | Loops one row at a time (RBAR). | Processes all qualifying rows in one query plan. |
| **Performance** | Degrades linearly/steeply with row count; higher CPU & memory overhead. | Uses indexes, parallel plans, and minimal logging overhead. |
| **Maintainability** | Verbose (`DECLARE`, `OPEN`, `FETCH`, `CLOSE`, `DEALLOCATE`). | Concise, declarative, easy to read and tune. |
| **When to Use** | Only when row-by-row procedural calls are unavoidable. | Default choice for almost all SQL data operations. |

## 2. MongoDB View vs SQL Server View
- **SQL Server View:** Defined via `SELECT`, supports `WITH CHECK OPTION`, can be **updatable** (simple single-table views), and can even be materialized with an index (**indexed view**).
- **MongoDB View:** Defined via an **aggregation pipeline** (`db.createView()`), is always **read-only**, and is computed on demand from the underlying collection (not persisted as a separate table unless using `$merge`/`$out`).
