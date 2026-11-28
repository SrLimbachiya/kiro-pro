---
name: security-audit
description: Audit features, APIs, and configs for vulnerabilities while keeping legitimate user workflows smooth.
---

# Security-by-Design Audit

Plan and verify security without breaking functionality or UX:

1. **Input & Boundaries**: Validate and sanitize all untrusted inputs server-side (types, lengths, ranges, allowlists). Return clear, non-leaking validation errors.
2. **AuthN & AuthZ**: Verify authentication and resource-level authorization (RBAC/ownership) on every endpoint, action, and background trigger.
3. **Injection & Data Safety**:
   - Parameterized queries / safe ORM bindings only (no string-interpolated SQL or shell commands).
   - Mass-assignment protection (explicit field allowlists/DTOs).
   - Output encoding / XSS protection; CSRF protection for state-changing requests.
   - Safe file uploads (type/size/path validation, non-executable storage, randomized names).
4. **Secrets & Config**: No hardcoded credentials, tokens, or `.env` leaks in code, logs, or client bundles.

Report findings by severity (`CRITICAL`, `HIGH`, `MEDIUM`, `LOW`) with exact `file:line` and minimal remediation.
