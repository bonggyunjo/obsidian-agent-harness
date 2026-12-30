---
description: Pre-coding implementation plan template capturing alternatives, Pre-Mortem failure modes, file scope, and test commands.
layer: L2
status: draft
req_id: REQ-XXX
updated: YYYY-MM-DD
---

# Implementation Plan — <REQ-XXX Task Title>

## 1. Goal, Scope & Context Check
- **Target Spec**: `REQ-XXX` (link to `02_Specs_and_Skills/*.md`)
- **Non-Goals (Out of Scope)**: <explicitly state what will NOT be touched>
- **Referenced L1/L3 & Knowledge Base**: (`DEC-XXX`, `ERR-XXX`, `20_Knowledge_Base/` conflict check)

## 2. Alternatives & Trade-offs (No Strawman Options)
| Option | Pros | Cons / Risks | Decision |
| :--- | :--- | :--- | :--- |
| **Option A** | | | Selected |
| **Option B** | | | Deferred |

- **Selection Rationale**: <why this fits current scale and constraints>

## 3. Pre-Mortem (2 Concrete Failure Scenarios & Mitigations)
1. **Failure Scenario 1**: <load/concurrency/edge-input break point> → **Mitigation**: <concrete safeguard>
2. **Failure Scenario 2**: <dependency outage/state drift> → **Mitigation**: <concrete safeguard>

## 4. Planned File Changes (Enforce <= 300-Line File Cap)
- `[CREATE/MODIFY]` `path/to/file` — change summary & responsibility boundary

## 5. Verification Plan (Narrowest First)
- **Unit / Slice Test Command**: `<command>`
- **Static Checks (Lint / Type-Check)**: `<command>`
- **AC & Edge Cases to Verify**: <Given-When-Then mapping>

---

## Related
- [00b_spec_and_plan_authoring.md](../30_Agent_Playbooks/00b_spec_and_plan_authoring.md)
- [01_gate1_plan_auditor.md](../30_Agent_Playbooks/01_gate1_plan_auditor.md)
