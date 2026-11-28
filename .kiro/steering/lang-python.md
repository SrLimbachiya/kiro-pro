---
inclusion: fileMatch
fileMatchPattern: "**/*.py"
---

# Python Engineering Standards

Inspect `pyproject.toml` / `requirements.txt` first for Python version, framework (FastAPI, Django, Flask), ORM, and test/lint tools (`pytest`, `ruff`, `mypy`).

## Code & Architecture
- Use modern Python type hints (`str | None`, `Protocol`, `dataclass`/Pydantic) on public functions and boundaries.
- Keep transport (routers/views) separate from business logic (services) and persistence.
- Handle errors explicitly—no bare `except:` or silent swallowing. Log with structured context.
- Use DB transactions for related writes; prevent N+1 queries (e.g., `select_related`/`prefetch_related` in Django, `selectinload` in SQLAlchemy).

## Security & Quality
- Never use unsafe `pickle` deserialization on untrusted data, raw SQL string formatting, or `eval`/`exec`.
- Validate inputs with Pydantic / Django forms/serializers; enforce permissions server-side.
- Follow existing import order, `ruff`/`black`/`mypy` config, and `pytest` fixture patterns.
