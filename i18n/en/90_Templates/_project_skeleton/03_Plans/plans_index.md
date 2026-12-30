---
description: Storage convention, lifecycle, and active index for implementation plans (03_Plans/plan_<REQ-nnn>.md).
layer: L2
status: active
updated: YYYY-MM-DD
---

# Implementation Plans Index (`03_Plans/`)

Store all implementation plans inside **this directory (`03_Plans/`)**—never loose in the code repo root—using [plan_template.md](../../../90_Templates/plan_template.md) named `plan_<req_id>_<short_slug>.md`.

## Plan Lifecycle
- `draft` → Awaiting Gate 1 blind audit
- `approved` → Gate 1 `PASS`, implementation in progress
- `implemented` → Gate 2 & QA `PASS`, L2 spec synced
- `archived` → Move into `archive/` once >10 completed plans accumulate

## Active & Recent Plans

| Plan File | Target REQ | Status | Last Updated |
| :--- | :--- | :--- | :--- |
| *(No plans drafted yet)* | — | — | — |

---

## Related
- [project_moc.md](../00_MOC/project_moc.md)
- [plan_template.md](../../../90_Templates/plan_template.md)
- [01_gate1_plan_auditor.md](../../../30_Agent_Playbooks/01_gate1_plan_auditor.md)
