---
inclusion: always
---

# Code Quality, Clarity & Documentation

## 1. Simplicity & Decomposition
- Write code that is **easy to read and maintain** on the first pass—prefer clear, boring, well-named logic over clever tricks.
- Keep units focused (Single Responsibility, shallow nesting, early returns). As a practical guideline: keep functions concise (~50 lines max) and files modular (~300 lines max); split cleanly when responsibilities diverge.
- Fail fast at boundaries with explicit, typed/structured errors; never swallow exceptions silently.
- Reuse existing project helpers and patterns before adding new abstractions or dependencies.

## 2. Mandatory Function Documentation
- **Every new or meaningfully modified function, method, or public class must have a docblock/comment directly above it** (using the language's idiomatic format—JSDoc, Python docstring, PHPDoc, Go doc, Rustdoc, etc.) explaining:
  1. **What it does** (purpose and contract: inputs/outputs/errors).
  2. **How things flow** (key steps, state transitions, or side effects—especially for non-trivial logic).
- Keep inline comments focused on **why** (invariants, constraints, trade-offs), not restating obvious syntax.

## 3. Quality Gates (Before Declaring Done)
- **Implementation**: All edge cases (empty, null, boundary, error paths) handled; no dead code or debug leftovers.
- **Tests**: Unit tests for core logic, integration tests for boundaries/DB/APIs, and regression tests for bugfixes.
- **Checks**: Project build, type-check, linter, and tests pass after the final edit.
