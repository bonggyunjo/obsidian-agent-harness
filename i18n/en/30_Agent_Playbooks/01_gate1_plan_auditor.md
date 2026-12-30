---
description: Pre-coding Read-Only Blind Audit checklist verifying 03_Plans/plan_*.md against guardrails, L1/L2 specs, and bias risks.
layer: L0
---

# Playbook 01: Gate 1 — Plan Auditor Checklist (Read-Only Blind Audit)

> **Isolation & Permission Rules**:
> 1. The auditor must never modify code or docs (`Read-Only`).
> 2. **Blind Input**: To eliminate confirmation and anchoring bias, run this gate in a **separate subagent or fresh session** fed exclusively with **`L1 core rules` + `target L2 spec (REQ/AC)` + `L3 indexes` + `03_Plans/plan_*.md`** — never the planner's conversational rationalizations.

---

## 1. Context & Consistency Checks
- [ ] Were `active_context.md`, relevant `L1` (`01_Core_Rules/`), `L2` (`02_Specs_and_Skills/`), and `20_Knowledge_Base/` indexes actually consulted?
- [ ] Does the plan avoid conflicting with existing ADRs (`DEC-nnn`) or past troubleshooting preventions (`ERR-nnn`)?
- [ ] Are ambiguous requirements resolved with the user, with explicit `Non-Goals` and verifiable `Acceptance Criteria`?

## 2. Architecture, Security & Anti-Bias Checks
- [ ] Were **at least 2 realistic alternatives** (no strawmen) compared fairly for major design choices?
- [ ] **Pre-Mortem**: Are at least 2 concrete failure scenarios (load, edge inputs, concurrency) and mitigations specified?
- [ ] Is the design free from premature over-engineering and unapproved third-party packages?
- [ ] Is authZ derived strictly from server-verified principals, with zero synchronous external network/LLM calls inside DB transactions?
- [ ] Are pagination, indexing, and race-condition guards (unique constraints/locks) addressed for bulk reads or concurrent writes?

## 3. Scope & Verification Plan Checks
- [ ] Are module responsibilities split cleanly within the 300-line file cap (without artificial fragmentation)?
- [ ] Does the plan avoid `Do Not Touch` zones (historical migrations, lockfiles, `.env`)?
- [ ] Are **Narrowest-first test and lint/type-check commands** explicitly defined?

---

## 4. Verdict Severity & Circuit Breaker
- **`BLOCKER`**: Security/data-loss risk, missing spec coverage, hard guardrail violation → **Immediate `REJECT`**
- **`MAJOR`**: Architectural gap, concurrency/perf risk, weak trade-off analysis → **`REJECT` until fixed**
- **`NIT`**: Minor phrasing or style suggestions → **`PASS` allowed (advisory only)**
- **Circuit Breaker**: After **2 consecutive `REJECT` verdicts** on the same plan, halt autonomous retries immediately and **escalate to the user**.

## 5. Required Audit Output Format
```markdown
- **Verdict**: PASS | REJECT
- **Findings**:
  - `[BLOCKER|MAJOR|NIT]` `<doc/section>` — violated rule and exact fix required
- **Unknowns / Residual Risks**: items the auditor could not verify from available inputs
```

---

## Related
- [AGENTS.md](../AGENTS.md)
- [anti_bias_and_cheating.md](../00_Global_Guardrails/anti_bias_and_cheating.md)
- [00b_spec_and_plan_authoring.md](./00b_spec_and_plan_authoring.md)
- [plan_template.md](../90_Templates/plan_template.md)
