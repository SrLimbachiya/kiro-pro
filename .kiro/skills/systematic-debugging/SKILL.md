---
name: systematic-debugging
description: Diagnose and fix bugs using reproducible evidence, hypothesis testing, and minimal regression-tested changes.
---

# Systematic Debugging

1. **Observe**: Clarify expected vs actual behavior; collect exact error messages, stack traces, and logs.
2. **Reproduce**: Create or run the smallest failing reproduction (unit test, script, or curl).
3. **Trace**: Follow the execution path to separate root cause from downstream symptoms.
4. **Hypothesize & Test**: State the root cause and verify it with a targeted check before editing.
5. **Fix**: Apply the smallest reliable fix. Preserve unrelated behavior.
6. **Verify**: Add a regression test that fails before the fix and passes after. Run the affected test suite and static checks.

**2-Strike Rule**: If the same fix fails twice, stop, re-read the error and code, and form a new hypothesis. Never suppress errors or weaken tests.
