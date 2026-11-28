---
inclusion: manual
---

# Release & Phase Quality Gates

Use these gates for complex features, specs, or pre-release reviews.

## Gate 1: Requirements & Security Planned
- [ ] User stories and EARS acceptance criteria are testable.
- [ ] Edge cases, failure modes, and security/authz rules are defined upfront (without breaking legitimate UX).
- [ ] Out-of-scope items are explicit.

## Gate 2: Design & Performance Approved
- [ ] Fits existing repo architecture; boundaries and interfaces are clear.
- [ ] DB schema, indexes, pagination, and N+1 prevention are planned.
- [ ] Memory/streaming and error-handling strategy are defined.

## Gate 3: Code Complete
- [ ] Logic is simple, readable, and modular (no giant functions/files or dead code).
- [ ] Every new/modified function has a top docblock/comment explaining *what* it does and *how* things flow.
- [ ] Unit + integration/regression tests pass; linter, type-check, and build are clean.
- [ ] Independent diff review (`reviewer` / `production-code-review`) completed with no unresolved CRITICAL/HIGH issues.

## Gate 4: Release Ready
- [ ] Migrations are verified and rollback-safe.
- [ ] No secrets, debug leftovers, or unverified claims.
- [ ] Living docs (`ARCHITECTURE.md`, API docs, ADR if major decision) updated.
