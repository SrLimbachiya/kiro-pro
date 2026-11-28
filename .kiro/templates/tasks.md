# Implementation Plan: [Feature Name]

**Requirements**: `.kiro/specs/[feature]/requirements.md`
**Design**: `.kiro/specs/[feature]/design.md`

## Status Legend
- `- [ ]` Not started (required) | `- [ ]*` Optional | `- [-]` In progress | `- [x]` Done | `- [~]` Queued

## Tasks

- [ ] 1. Foundation & Data Layer
  - [ ] 1.1 [Schema / migration / core types]
    - [Concrete file/module scope]
    - _Requirements: 1.1_
  - [ ] 1.2 [Core service / business logic]
    - [Concrete implementation details]
    - _Requirements: 1.1, 1.2_

- [ ] 2. Checkpoint — Core Tests Pass
  - Run unit/integration tests for foundation before building transport/UI.

- [ ] 3. API / UI Integration
  - [ ] 3.1 [Controller / Route / UI component]
    - [Validation, authz, loading/error/empty states]
    - _Requirements: 2.1_
  - [ ]* 3.2 [Optional property-based / E2E test]
    - **Validates: Property 1 (Requirements 1.1)**

- [ ] 4. Final Verification & Review
  - Run full test suite, type-check, lint, build, and `git diff` review.
