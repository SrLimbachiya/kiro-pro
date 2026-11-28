---
inclusion: fileMatch
fileMatchPattern: "**/*.{ts,tsx,js,mjs,cjs}"
---

# TypeScript & Node.js Standards

## Type Safety & Structure
- Match `tsconfig.json` strictness. Avoid `any`—use `unknown` with type guards or schema validation (`zod`/existing validator).
- Use explicit return types on public functions and discriminated unions for state/error results where the codebase uses them.
- Keep files modular (prefer < 300 lines, functions < 50 lines) and avoid circular imports.

## Node.js Backend (Express / Fastify / NestJS)
- Validate untrusted input at route/controller boundaries.
- Enforce authn/authz middleware, rate limiting, and strict CORS per environment.
- Use centralized + async error handling; never leak stack traces or internal errors to clients.
- Use transactions for multi-step DB writes, structured logging (correlation IDs), and avoid N+1 queries.
- Never assume dev and prod configs match; validate required env vars at startup.

## Testing & Checks
- Run `package.json` scripts (`typecheck`, `lint`, `test`, `build`). Match existing Vitest/Jest conventions.
