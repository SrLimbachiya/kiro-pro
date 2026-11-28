---
name: api-and-db-design
description: Design fast, backward-compatible APIs and safe, indexed, reversible database schemas and migrations.
---

# API & Database Design

1. **Database & Queries**:
   - Design normalized schemas with explicit foreign keys, constraints, and indexes on `WHERE`/`JOIN`/`ORDER BY` columns.
   - Keep migrations reversible and safe for existing production data (avoid destructive drops/locks without explicit approval).
   - Prevent N+1 queries (eager load/join/batch), select only needed columns, and paginate all list queries.
   - Wrap multi-write invariants in transactions.
2. **API Contracts**:
   - Keep request/response shapes consistent, typed, and backward-compatible.
   - Enforce server-side validation, authz, rate limiting, and idempotency where retries are possible.
   - Never leak stack traces or internal DB errors in responses.
