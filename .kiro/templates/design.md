# Design Document: [Feature Name]

**Requirements**: `.kiro/specs/[feature]/requirements.md`

## Overview
Summary of the design approach and key decisions:
1. [Key decision 1 and rationale]
2. [Key decision 2 and rationale]

## Architecture
```mermaid
flowchart LR
  Client --> API[Controller / Route]
  API --> Service[Service / Domain]
  Service --> DB[(Database)]
```

## Components and Interfaces
### [Component / Module Name]
- **Responsibility**: [Single-sentence purpose]
- **Location**: `[path/to/module]`
- **Public API**:
```ts
// Signatures, DTOs, or contracts
```
- **Integration**: [How it connects to existing code]

## Data Models & Migrations
- [Entity/table changes, indexes, backward compatibility, rollback notes]

## Correctness Properties
- **Property 1: [Title]**
  - *For any* [input domain], [system/function] shall [invariant].
  - **Validates: Requirements 1.1**

## Error Handling
| Scenario | Status / Code | Handling / Message |
|----------|---------------|--------------------|
| [Invalid input] | 400 / ValidationError | [Clear message] |

## Testing Strategy
- **Unit tests**: [Domain/service logic and edge cases]
- **Integration tests**: [DB, API contracts, authz]
- **Property-based / E2E tests**: [Critical flows or invariants]
- **Not tested here (and why)**: [Explicit exclusions]
