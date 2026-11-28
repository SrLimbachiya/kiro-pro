---
name: production-code-review
description: Independently audit git diffs for correctness, security, clarity, function docs, performance, and test coverage.
---

# Production Code Review

Inspect `git diff` and relevant surrounding callers/tests. Do not modify reviewed code.

Check:
- **Correctness & Edge Cases**: Null/empty inputs, off-by-one, error paths, async/concurrency races.
- **Clarity & Function Docs**: Simple, readable logic; every new/modified function has a top docblock explaining *what* it does and *how* things flow.
- **Security & Authz**: Input validation, parameterized queries, mass assignment, server-side RBAC/ownership, XSS, secrets—planned cleanly without breaking UX.
- **Speed, Memory & Queries**: N+1 queries, missing indexes, pagination, $O(n^2)$ loops, large-payload streaming, resource cleanup.
- **Verification**: Regression tests present and actually executed.

Rank findings as `CRITICAL`, `HIGH`, `MEDIUM`, or `LOW` with exact `file:line` references. Never invent issues.
