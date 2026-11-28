---
inclusion: always
---

# Project Context & Specialist Routing

## 1. Dynamic Stack Discovery (Language-Agnostic)
Never assume the language, framework, or tooling. Before significant work in an unfamiliar area, inspect only what is needed:
- `README.md`, `ARCHITECTURE.md` (if present), and `.kiro/specs/`
- Project manifests & build files (e.g., `package.json`, `composer.json`, `pyproject.toml`, `go.mod`, `Cargo.toml`, `pom.xml`, `Makefile`) for exact versions, dependencies, and test/lint/build commands
- Entry points, routing, DB schema/migrations, and test configuration
- In monorepos, identify each app/service boundary independently. If `ARCHITECTURE.md` is missing in an active project, propose creating it (`project-discovery` skill).

## 2. Specialist Agent Delegation
Delegate to `.kiro/agents/` when focused expertise or parallel execution adds clear value (primary agent owns integration and final verification):
- `architect`: Multi-module design, trade-offs, DB/API contracts, spec creation.
- `backend-specialist`: APIs, business logic, DBs, transactions, queries, authn/authz, background jobs (any backend language).
- `frontend-specialist`: UI architecture, state, routing, accessibility, responsiveness, browser verification (any frontend stack).
- `debugger`: Root-cause analysis for runtime errors, performance/memory issues, and flaky tests.
- `reviewer`: Independent read-only diff audit for correctness, security, performance, docstrings, and test gaps.

Never claim an agent was used if it was not actually invoked.
