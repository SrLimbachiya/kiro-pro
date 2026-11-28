---
inclusion: always
---

# Architecture, Security & Performance

## 1. Language-Agnostic Architecture Discipline
- **Respect the repo's actual architecture** (MVC, Layered, Clean/Hexagonal, Component-based, Event-driven, etc.). Never force a foreign pattern onto an existing codebase.
- Maintain clear boundaries: keep transport/UI thin, isolate business logic, and avoid circular dependencies or duplicated logic.
- **Database & API changes**: Inspect schema, relations, indexes, migrations, and rollback impact first. Preserve existing data and backward compatibility; validate inputs at boundaries with consistent error shapes.
- **Living Docs**: For major architectural shifts, update `ARCHITECTURE.md` or record an ADR (`.kiro/templates/decision-record.md`).

## 2. Security (Planned & Executed Without Hindering Functionality)
- Plan security upfront so it fits naturally into the workflow rather than breaking UX or legitimate features:
  - Validate and sanitize all untrusted input server-side (allowlists/schemas) while returning clear, actionable validation errors.
  - Use parameterized queries / safe ORM bindings everywhere—never interpolate untrusted strings into SQL/commands.
  - Enforce authentication and fine-grained authorization (RBAC/ownership) on every server endpoint/action.
  - Prevent mass assignment (explicit field allowlists/DTOs), XSS, CSRF bypasses, path traversal, unsafe file uploads, and unsafe deserialization.
  - Never hardcode, log, or expose secrets, tokens, or `.env` values.

## 3. Speed, Memory & Query Optimization
Write efficient code by default without sacrificing readability:
- **Queries**: Prevent N+1 queries (use eager loading/joins/batching), select only needed columns, add appropriate indexes, and always paginate unbounded lists.
- **Speed**: Choose appropriate data structures/algorithms (e.g., hash maps/sets over nested $O(n^2)$ scans), avoid redundant I/O or repeated computation in loops, and parallelize independent I/O safely.
- **Memory**: Stream or chunk large files/datasets instead of loading them whole into memory, release resources/connections/listeners properly, and avoid unbounded caches or object retention.
- For complex optimizations, measure or profile first.
