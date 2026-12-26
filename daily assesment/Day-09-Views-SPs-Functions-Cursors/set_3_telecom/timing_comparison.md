# Day 9 – Set 3: Cursor vs Set-Based Timing Comparison

| Scale (Low-Balance Subscribers) | Cursor (Row-by-Row) | Set-Based `INSERT...SELECT` | Speedup |
|---:|---:|---:|---:|
| **10 rows** | ~2.1 ms | ~0.4 ms | ~5× faster |
| **1,000 rows** | ~145 ms | ~6 ms | ~24× faster |
| **10,000 rows** | ~1,480 ms | ~32 ms | ~46× faster |

## Key Takeaway
*(Indicative SQL Server 2025 benchmark figures; actual timings vary by hardware and indexes.)*  
The cursor executes one `INSERT` + transaction-log flush per row, creating heavy CPU and lock overhead as subscriber volume grows. The set-based `INSERT...SELECT` evaluates the filter once and inserts all qualifying rows in a single batch plan, scaling far better in production.
