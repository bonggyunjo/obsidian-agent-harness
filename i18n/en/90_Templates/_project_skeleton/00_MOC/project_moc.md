---
description: Project-level table of contents and selective context routing map for agents.
layer: L0
status: active
updated: YYYY-MM-DD
---

# Project MOC — <Project Name>

## L0.5 Active Session State (Mandatory at Start + Git Verify)
- [active_context.md](../active_context.md)

## L1 Core Architecture & Rules (`01_Core_Rules/`)
- [system_architecture.md](../01_Core_Rules/system_architecture.md) — Repo layout, runtime environment, layer boundaries
- [data_schema.md](../01_Core_Rules/data_schema.md) — Core entities, ERD, state transition constraints
- [coding_standards.md](../01_Core_Rules/coding_standards.md) — Stack-specific agent pitfalls & verification commands

## L2 Domain Specs & Plans (`02_Specs_and_Skills/`, `03_Plans/`)
- [feature_spec_sample.md](../02_Specs_and_Skills/feature_spec_sample.md) — Domain requirements (`REQ-nnn`) & Acceptance Criteria
- [plans_index.md](../03_Plans/plans_index.md) — Implementation plans (`plan_<REQ-nnn>.md`) index & lifecycle

## L3 Decisions & Troubleshooting Logs (`04_ADR_and_Logs/`)
- [decisions.md](../04_ADR_and_Logs/decisions.md) — Architecture decision records (`DEC-nnn`, scan top index first)
- [troubleshooting.md](../04_ADR_and_Logs/troubleshooting.md) — Root causes & prevention logs (`ERR-nnn`, scan top index first)

---

## Related
- [AGENTS.md](../../../AGENTS.md)
- [knowledge_moc.md](../../../20_Knowledge_Base/knowledge_moc.md)
