---
description: Sample L2 domain specification defining REQ-nnn items, Acceptance Criteria (GWT), Non-Goals, and edge cases.
layer: L2
status: draft
updated: YYYY-MM-DD
---

# Feature Spec — <Domain Name>

## 1. Scope & Non-Goals
- **In-Scope**: <core responsibilities covered by this domain>
- **Non-Goals**: <explicitly excluded features to prevent scope creep>

## 2. Requirements (`REQ-nnn`) & Acceptance Criteria

### REQ-001: <Core Capability Title>
- **Description**: <concise functional summary>
- **Acceptance Criteria (Given / When / Then)**:
  - **AC-1 (Happy Path)**: `Given` <precondition> / `When` <action> / `Then` <verifiable outcome>
  - **AC-2 (Exception)**: `Given` <unauthorized or invalid input> / `When` <request> / `Then` <explicit error code & safe state>

## 3. Interface / API Contract
- Specify endpoints, request/response schemas, status codes, or UI state transitions concisely.

## 4. Boundary Conditions & Concurrency
- Define explicit behavior for duplicate requests (idempotency), empty results, length limits, missing permissions, and concurrent updates.

---

## Related
- [project_moc.md](../00_MOC/project_moc.md)
- [plans_index.md](../03_Plans/plans_index.md)
