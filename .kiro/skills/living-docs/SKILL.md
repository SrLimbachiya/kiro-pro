---
name: living-docs
description: Keep ARCHITECTURE.md, spec design docs, API docs, and .env.example in sync with code changes and detect architecture drift.
---

# Living Documentation & Drift Sync

Keep documentation accurate without bloated prose:

1. **Detect Drift**: Check whether recent changes modified:
   - Module/service boundaries or data flow
   - Public API endpoints, request/response schemas, or events
   - Database tables, columns, or indexes
   - Environment variables or external service dependencies
2. **Update Target Docs**:
   - `ARCHITECTURE.md`: Update system/module map, data flows, and entry points.
   - `.kiro/specs/{feature}/design.md`: Update affected components, interfaces, or data models.
   - `.env.example`: Document any newly required environment variables (with placeholder values, never real secrets).
   - Major technical decisions: Add a concise ADR using `.kiro/templates/decision-record.md`.
3. **Keep It Concise**: Document contracts, invariants, and *why*—avoid duplicating code line-by-line.
