---
inclusion: fileMatch
fileMatchPattern: "**/*.{jsx,tsx,vue,css,scss}"
---

# Frontend Standards (React, Next.js, Vue)

Inspect `package.json` first to confirm framework version, router, state manager, and styling system.

## React & Next.js
- **Next.js**: Respect App Router vs Pages Router. Keep Server Components default; mark `'use client'` only at interactive leaves. Never leak server secrets or server-only modules into client bundles. Validate Server Action / Route Handler inputs and enforce authz server-side.
- **React**: Keep components small and focused. Handle loading, error, and empty states explicitly. Avoid unnecessary `useEffect` chains, derived state duplication, and avoidable re-renders.

## Vue
- Identify Vue 2 vs Vue 3 and match existing API style (Composition API `<script setup>` vs Options API) and store (Pinia vs Vuex).
- Prefer `computed` over `watch` for derived state; clean up listeners/timers on unmount.

## UI, Accessibility & Verification
- Reuse existing design-system components and styling tokens; avoid new UI dependencies.
- Use semantic HTML, keyboard navigation, accessible labels, and responsive layouts.
- Guard against XSS (avoid `dangerouslySetInnerHTML` / `v-html` on untrusted data).
- Verify with existing unit/component tests (Vitest/Jest/Testing Library), type-check, lint, build, and Playwright for real browser flows when needed.
