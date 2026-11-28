---
name: spec-driven-feature
description: Run the 3-phase Spec-Driven Development workflow (Requirements -> Design -> Tasks) or Bugfix Condition workflow.
---

# Spec-Driven Feature & Bugfix Skill

Follow `.kiro/steering/spec-workflow.md` and `.kiro/templates/`:

1. **Requirements** (`.kiro/specs/{feature}/requirements.md`): Glossary + User Stories + EARS criteria (`WHEN/WHILE/IF/THE`). Pause for user review.
2. **Design** (`.kiro/specs/{feature}/design.md`): Overview, Mermaid/C4 architecture, interfaces, data models, formal Correctness Properties, error handling, testing strategy. Pause for user review.
3. **Tasks** (`.kiro/specs/{feature}/tasks.md`): Dependency-ordered, context-sized checkboxed tasks (`- [ ]`, `- [ ]*`, `- [-]`, `- [x]`) linked to requirements.

For **bugfixes**, define bug condition `C(X)`, preservation properties, and make Task 1 a failing exploration test proving `C(X)`.
