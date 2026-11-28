---
name: performance-audit
description: Audit code, database queries, and runtime paths for speed, memory efficiency, and scalability bottlenecks.
---

# Performance, Memory & Query Audit

Inspect hot paths, data access, and resource lifecycles before optimizing. Measure or trace complexity first.

1. **Database & Queries**:
   - Check for N+1 queries inside loops (replace with eager loading, joins, or batched `IN` queries).
   - Verify `WHERE`, `JOIN`, and `ORDER BY` columns have supporting indexes.
   - Ensure list endpoints/queries are paginated and select only required columns.
2. **Speed & Complexity**:
   - Spot $O(n^2)$ nested loops over collections where a hash map/set gives $O(n)$.
   - Eliminate redundant I/O, repeated serialization, or sequential network calls that can be safely batched/parallelized.
3. **Memory & Resources**:
   - Stream/chunk large files, exports, and result sets instead of buffering all rows in memory.
   - Verify DB connections, file handles, timers, and event listeners are closed/cleaned up on all paths (including errors).
   - Check caches for bounded size / TTL so memory cannot grow unboundedly.

Report concrete bottlenecks with `file:line`, measured or structural impact, and the simplest high-leverage fix.
