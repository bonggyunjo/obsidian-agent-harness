---
description: Phase 0 planning SOP converting raw ideas/requests into L1 rules, L2 specs (REQ/AC), and 03_Plans/plan_*.md.
layer: L0
---

# Playbook 00b: Spec & Plan Authoring SOP (Phase 0 Planning & Design)

Before writing a single line of production code, turn abstract product ideas or feature requests into **verifiable specifications (`REQ-nnn` + Acceptance Criteria) and unbiased plans (`03_Plans/plan_<REQ-nnn>.md`)**.

---

## Procedure

1. **Minimal Prerequisite Load**:
   - Read the target project's `active_context.md`, `00_MOC/project_moc.md`, relevant `01_Core_Rules/` (L1), top indexes of `04_ADR_and_Logs/` (L3), and [knowledge_moc.md](../20_Knowledge_Base/knowledge_moc.md).
2. **Ambiguity Interview (Ask, Don't Guess)**:
   - Identify gaps that materially affect architecture or behavior (authZ boundaries, error handling, deletion semantics, cost/perf constraints).
   - Never assume silently; present concise clarifying questions with recommended options and trade-offs for user sign-off.
3. **Lock L1 & L2 Specifications**:
   - Update `01_Core_Rules/system_architecture.md` and `data_schema.md` if structural or schema changes are needed.
   - Author `02_Specs_and_Skills/<domain>_spec.md` with explicit `REQ-nnn` items, **`Non-Goals`**, and testable **`Acceptance Criteria (Given / When / Then)`**.
4. **Draft Implementation Plan (`03_Plans/plan_<REQ-nnn>.md`)**:
   - Copy [plan_template.md](../90_Templates/plan_template.md) into `10_Projects/<project>/03_Plans/plan_<REQ-nnn>.md`.
   - Document at least **2 realistic alternatives (no strawmen)**, **2 Pre-Mortem failure scenarios + mitigations**, a file change list honoring the 300-line cap, and Narrowest test/lint commands.
5. **Submit for Blind Gate 1 Audit**:
   - Hand off the plan to an **independent Read-Only subagent or fresh session** following [01_gate1_plan_auditor.md](./01_gate1_plan_auditor.md) before coding.

---

## Related
- [AGENTS.md](../AGENTS.md)
- [00_project_bootstrap.md](./00_project_bootstrap.md)
- [01_gate1_plan_auditor.md](./01_gate1_plan_auditor.md)
- [plan_template.md](../90_Templates/plan_template.md)
- [knowledge_moc.md](../20_Knowledge_Base/knowledge_moc.md)
