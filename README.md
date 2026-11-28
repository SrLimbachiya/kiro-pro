# Kiro Pro

A **language-agnostic, token-optimized, production-grade `.kiro` configuration** designed to make **Kiro IDE** and **KiroCrew** behave like **Antigravity + Claude Code** for senior fullstack engineering.

---

## Why Kiro Pro?

Most Kiro setups either dump 500+ lines of repetitive rules into every prompt (burning tokens) or lock you into a single language/architecture. **Kiro Pro** solves both:

- **100% Language-Agnostic Core**: Agents and core steering dynamically inspect your repo's manifests (`package.json`, `composer.json`, `pyproject.toml`, `go.mod`, `Cargo.toml`, `pom.xml`, etc.) and follow *your* project's architecture—never forcing foreign patterns onto existing codebases.
- **Antigravity + Claude Execution Loop**: `Orient → Plan (scaled by S/M/L complexity) → Act → Verify → Self-Review → Report`, with a **2-strike failure recovery rule** and strict evidence-only reporting.
- **Living Documentation Sync**: Automatically keeps `ARCHITECTURE.md`, `.kiro/specs/*/design.md`, and `.env.example` in sync with code changes via `architecture-sync.kiro.hook`, `env-secret-guard.kiro.hook`, and the `living-docs` skill.
- **Security Planned Upfront**: Server-side validation, parameterized queries, RBAC/ownership, and secret hygiene designed naturally into features without breaking legitimate UX.
- **Clarity & Mandatory Function Docs**: Simple, readable, modular code (~50 lines/function, ~300 lines/file guidelines) with a **docblock/comment above every new or modified function** explaining *what* it does and *how things flow*.
- **Speed, Memory & Query Optimization**: N+1 prevention, column selection, indexing, pagination, $O(n)$ data structures, streaming/chunking for large datasets, and proper resource cleanup.
- **Token-Optimized Architecture**:
  - Only **4 ultra-lean `inclusion: always` files (~111 lines total)** load on every turn.
  - Language rules (`lang-*.md`) load **only** via `fileMatch` when editing matching file extensions.
  - Heavy workflows (`spec-workflow`, `quality-gates`) and skills load **only on demand**.
  - High-noise per-save hooks are **disabled by default** and ready to toggle on when needed.

---

## Quick Installation

### 1. Clone this repository
```bash
git clone https://github.com/<your-username>/kiro-pro.git ~/kiro-pro
```

### 2. Install into any project

**Option A: Symlink (Recommended)** — updates pulled into `~/kiro-pro` automatically apply to your projects:
```bash
~/kiro-pro/install-kiro.sh /path/to/your/project --symlink
```

**Option B: Standalone Copy** — copies `.kiro/` directly into your project:
```bash
~/kiro-pro/install-kiro.sh /path/to/your/project
```

**Option C: Overwrite an existing `.kiro/`**:
```bash
~/kiro-pro/install-kiro.sh /path/to/your/project --symlink --force
```

### 3. Activate in Kiro IDE
1. Open your project in Kiro IDE.
2. **Restart Kiro IDE** so hooks and spec templates register cleanly.
3. (Optional) Ask Kiro to run the `project-discovery` skill to generate/update `ARCHITECTURE.md` for your repo.

---

## What's Inside

```
kiro-pro/
├── .kiro/
│   ├── steering/       # AI operating rules (4 always-on, 4 fileMatch, 2 manual)
│   ├── agents/         # 5 language-agnostic specialist agents (.json)
│   ├── skills/         # 8 on-demand engineering skills (SKILL.md)
│   ├── hooks/          # 6 automated hooks (4 enabled, 2 optional disabled)
│   ├── templates/      # Spec & ADR templates (EARS, Mermaid/C4, Tasks, ADR)
│   ├── settings/       # mcp.json (context7 + playwright enabled)
│   └── specs/          # Feature & bugfix specs live here
├── install-kiro.sh     # One-command installer (--symlink, --force, --global)
└── scripts/
    └── validate-hooks.sh  # JSON & schema validator for .kiro.hook files
```

### Steering Files (`.kiro/steering/`)

| File | Inclusion | Purpose |
|------|-----------|---------|
| `00-core-operating-system.md` | `always` | `Orient → Plan → Act → Verify → Self-Review → Report`, S/M/L scaling, 2-strike rule, token hygiene |
| `01-architecture-and-security.md` | `always` | Respect repo architecture, living docs, security-by-design, speed/memory/query optimization |
| `02-quality-and-docs.md` | `always` | Simplicity, decomposition guidelines, mandatory top-of-function doc/flow comments, quality gates |
| `03-project-context.md` | `always` | Dynamic manifest discovery (any language) and specialist agent routing |
| `lang-php-yii2.md` | `fileMatch` (`**/*.php`) | PHP / Yii2 conventions, ActiveRecord/Query Builder, RBAC, migrations |
| `lang-frontend.md` | `fileMatch` (`**/*.{jsx,tsx,vue,css,scss}`) | React, Next.js Server/Client boundaries, Vue 2/3, a11y, UI states |
| `lang-node-ts.md` | `fileMatch` (`**/*.{ts,tsx,js,mjs,cjs}`) | TypeScript strictness, Express/Fastify/NestJS, async error handling |
| `lang-python.md` | `fileMatch` (`**/*.py`) | Modern type hints, FastAPI/Django/Flask, ORM N+1 prevention, `pytest`/`ruff`/`mypy` |
| `spec-workflow.md` | `manual` (`#spec-workflow`) | 3-phase Spec-Driven Workflow (EARS → Design → Tasks), Design-First & Bugfix `C(X)` workflows |
| `quality-gates.md` | `manual` (`#quality-gates`) | 4-stage release & phase checklist (Requirements, Design, Code Complete, Release Ready) |

### Specialist Agents (`.kiro/agents/`)

All agents are **language-agnostic**, include `mcp.json`, and load both `.kiro/steering/**/*.md` and `.kiro/skills/**/SKILL.md`:

| Agent | Role | Tools |
|-------|------|-------|
| `architect` | Multi-module system design, spec creation, security & performance planning | `read`, `write`, `shell`, `web`, `subagent` |
| `backend-specialist` | APIs, business logic, DB schemas/queries, transactions, authn/authz | `read`, `write`, `shell`, `web` |
| `frontend-specialist` | UI architecture, state, accessibility, responsiveness, Playwright verification | `read`, `write`, `shell`, `web` |
| `debugger` | Hypothesis-driven root-cause analysis for bugs, slowdowns, and memory leaks | `read`, `write`, `shell`, `web` |
| `reviewer` | Independent **read-only** `git diff` auditor (correctness, security, docs, perf) | `read`, `shell`, `web` |

### Skills (`.kiro/skills/`)

Skills cost **0 tokens** until invoked by you or an agent:

| Skill | Purpose |
|-------|---------|
| `project-discovery` | Map an unfamiliar repo's stack, entry points, DB, and test commands without blind reading |
| `systematic-debugging` | Observe → Reproduce → Trace → Hypothesize → Minimal Fix → Regression Test → Verify |
| `production-code-review` | Severity-ranked (`CRITICAL`–`LOW`) diff audit for bugs, security, function docs, and perf |
| `spec-driven-feature` | Run the 3-phase Spec-Driven feature or Bugfix `C(X)` workflow |
| `living-docs` | Keep `ARCHITECTURE.md`, `.kiro/specs/*/design.md`, `.env.example`, and ADRs in sync with code |
| `performance-audit` | Audit DB queries (N+1, indexes, pagination), $O(n^2)$ paths, and memory/resource leaks |
| `security-audit` | OWASP & authz audit (validation, SQLi, mass assignment, XSS/CSRF, uploads, secrets) |
| `refactoring` | Safe incremental simplification with characterization tests and flow docblocks |
| `api-and-db-design` | Backward-compatible API contracts, indexed schemas, and reversible migrations |

### Hooks (`.kiro/hooks/`)

| Hook | Default | Trigger | What It Does |
|------|---------|---------|--------------|
| `architecture-sync.kiro.hook` | **Enabled** | Structural/boundary files (`package.json`, `composer.json`, `pyproject.toml`, `go.mod`, `Cargo.toml`, `**/migrations/**`, `**/schema.*`, `**/routes/**`, `**/controllers/**`, `**/api/**`) | Detects architectural/API/DB drift and updates `ARCHITECTURE.md` or `design.md` |
| `security-dependency-audit.kiro.hook` | **Enabled** | Dependency manifests (`package.json`, `composer.json`, `pyproject.toml`, `requirements.txt`) | Audits new/updated packages and recommends ecosystem audit |
| `env-secret-guard.kiro.hook` | **Enabled** | `.env*`, `**/config/**`, `**/settings/**` | Prevents hardcoded secrets and reminds to update `.env.example` |
| `hook-validation.kiro.hook` | **Enabled** | `.kiro/hooks/*.kiro.hook` | Validates JSON syntax and required Kiro hook fields |
| `test-sync.kiro.hook` | *Disabled* | Source files (`src/**`, `**/*.php`, etc.) | Optional TDD/test-coverage reminder (enable when desired) |
| `doc-sync.kiro.hook` | *Disabled* | Source files (`src/**`, `app/**`, `controllers/**`, `services/**`) | Optional save-time check for top-of-function docblocks |

> **Tip**: To enable or disable any hook, edit its `"enabled": true/false` field or toggle it in Kiro IDE's Hooks panel.

### MCP Servers (`.kiro/settings/mcp.json`)

- **`context7`** (`@upstash/context7-mcp`) — Enabled. Fetches up-to-date, version-accurate library/framework docs.
- **`playwright`** (`@playwright/mcp@latest`) — Enabled. Enables real browser UI verification.
- **`fetch`** (`@anthropic-ai/mcp-fetch`) — Disabled by default; set `"disabled": false` if needed.

---

## Usage Examples

- **Start a complex feature with a spec**:
  > `Use #spec-workflow to create requirements, design, and tasks for user-role-permissions.`
- **Onboard Kiro to an existing project**:
  > `Run the project-discovery skill and create ARCHITECTURE.md.`
- **Keep docs synced after big changes**:
  > `Run living-docs to update ARCHITECTURE.md and .env.example for these changes.`
- **Independent review before committing**:
  > `Have @reviewer audit my current git diff for security, function docs, and query performance.`
- **Pre-release check**:
  > `Run #quality-gates against the current branch.`

---

## Project-Specific Overrides

If a specific repo needs custom rules (e.g., legacy coverage thresholds or custom file limits), create `.kiro/steering/project-overrides.md` inside that project with `inclusion: always`—Kiro merges steering files automatically without modifying your shared `kiro-pro` repo.

## Validation

Run the hook validator anytime after editing `.kiro/hooks/`:
```bash
./scripts/validate-hooks.sh
```
