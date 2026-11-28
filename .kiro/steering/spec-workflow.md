---
inclusion: manual
---

# Spec-Driven Development Workflow

Use this workflow for complex features or bugfixes when the user asks for a spec or when complexity warrants structured design before coding. Do not use it for trivial edits.

All spec files live in `.kiro/specs/{kebab-case-feature}/`:
- `requirements.md` — User stories + EARS acceptance criteria
- `design.md` — Architecture (Mermaid/C4), interfaces, data models, correctness properties, error handling
- `tasks.md` — Dependency-ordered, checkboxed implementation plan
- Optional: `.kiro/specs/architecture/decisions/ADR-XXX.md` for major technical decisions (`.kiro/templates/decision-record.md`)

External references inside specs use `#[[file:relative_path]]` (e.g. `#[[file:openapi.yaml]]`).

---

## Standard 3-Phase Feature Workflow

### Phase 1: Requirements (`requirements.md`)
Use `.kiro/templates/requirements.md`.
- **Glossary**: Define domain terms consistently.
- **User Stories**: `As a [role], I want [capability], so that [benefit].`
- **EARS Acceptance Criteria**:
  - `WHEN [trigger], THE [system] SHALL [behavior]`
  - `WHILE [state], THE [system] SHALL [behavior]`
  - `IF [condition], THEN THE [system] SHALL [behavior]`
  - `THE [system] SHALL [behavior]` (ubiquitous)
- Ask the user to review before Phase 2.

### Phase 2: Design (`design.md`)
Use `.kiro/templates/design.md`.
- **Overview**: Design approach and numbered key decisions.
- **Architecture**: Mermaid diagram(s) for component relationships and request flows.
- **Components & Interfaces**: Responsibility, public API signatures, integration points.
- **Data Models**: Schemas, DTOs, migrations, indexes.
- **Correctness Properties**: Formal testable invariants (`For any [domain], [system] shall [behavior] — Validates: Req X.Y`).
- **Error Handling**: Scenario → status/code → message + validation rules.
- **Testing Strategy**: Unit, integration, property-based (where appropriate), E2E, and explicit exclusions.
- Ask the user to review before Phase 3.

### Phase 3: Tasks (`tasks.md`)
Use `.kiro/templates/tasks.md`.
- Status markers: `- [ ]` todo, `- [ ]*` optional (test-only/nice-to-have), `- [-]` in progress, `- [x]` done, `- [~]` queued.
- Order by dependency: Foundations → Core → Integration → Checkpoints.
- Reference requirements (`_Requirements: X.Y_`) for traceability.
- Keep active tasks small enough to fit cleanly in one context window.

---

## Design-First Variant
When the technical approach is already clear:
1. Create `design.md` first → 2. Derive `requirements.md` → 3. Create `tasks.md`.

## Bugfix Variant (Bug Condition Methodology)
1. **Requirements / `bugfix.md`**: Define bug condition `C(X)` (predicate when bug manifests), expected vs actual behavior, preservation properties (what must NOT break), and fix property (`¬C(X)` after fix).
2. **Design**: Root-cause analysis, minimal fix strategy, preservation checks.
3. **Tasks**: Task 1 is always a **failing exploration/repro test** proving `C(X)` on unfixed code. If it passes unexpectedly, re-investigate root cause before editing.

---

## Session Continuation & Execution Rules
- **Continuation**: On follow-ups ("looks good", "continue", feedback), inspect existing files in `.kiro/specs/{feature}/` and advance to the next missing artifact (`requirements.md` → `design.md` → `tasks.md` → execution) without re-asking workflow type. Apply feedback first if given.
- **Prerequisite Check**: Never generate `tasks.md` without both `requirements.md` (or `bugfix.md`) and `design.md`.
- **Task Execution**: Mark `- [-]` → implement following steering rules → build & test → mark `- [x]` → next task. On failure, stop and report.
- **Preservation**: Preserve existing codebase behavior and backward compatibility. Commit per completed task group when asked.
