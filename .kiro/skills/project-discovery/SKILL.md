---
name: project-discovery
description: Map an unfamiliar repository's stack, versions, architecture, data flows, and test commands without reading blindly.
---

# Project Discovery

When entering an unfamiliar repository or module:

1. List top-level structure and identify app boundaries (monorepo vs single app).
2. Read dependency manifests (`package.json`, `composer.json`, `pyproject.toml`, `requirements.txt`, `Makefile`) for exact framework/runtime versions and test/lint/build scripts.
3. Locate entry points, routing, DB config/migrations, and auth boundaries.
4. Trace 1–2 core request/UI flows without reading unrelated files.
5. Note existing conventions, test setup, and architectural risks.

Output a concise, evidence-based summary (or update `ARCHITECTURE.md` if requested). Never expose secrets or modify source code during discovery.
