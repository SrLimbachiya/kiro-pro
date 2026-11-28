---
name: refactoring
description: Safely simplify and restructure complex code while preserving behavior and improving readability.
---

# Safe Refactoring

1. **Establish Safety Net**: Verify existing tests pass around the target code. If coverage is missing, add characterization tests first.
2. **Simplify Incrementally**:
   - Extract focused functions (~50 lines max) with clear names and early returns.
   - Split oversized files (~300 lines max) along natural responsibility boundaries.
   - Remove dead code, duplicated logic, and unnecessary abstractions.
3. **Document Flow**: Ensure every new or refactored function has a top docblock/comment explaining *what* it does and *how things flow*.
4. **Verify**: Run tests, type-check, and linter after each logical step. Inspect `git diff` to confirm behavior is preserved.
