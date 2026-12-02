---
description: Read-Only pre-implementation checklist auditing plan.md against L1 architecture, ADRs, and guardrails.
layer: L0
related:
  - ../00_Global_Guardrails/anti_bias_and_cheating.md
  - ../90_Templates/plan_template.md
---

# Playbook 01: Gate 1 — Plan Auditor Checklist (Read-Only)

> **Permission Constraint**: The auditor operates strictly in `Read-Only` mode, returning **PASS / REJECT** with concrete findings without modifying code or specs.

---

## 1. Context & Alignment Check
- [ ] Were `activeContext.md` and relevant `L1` / `L2` documents consulted before drafting `plan.md`?
- [ ] Does the plan avoid contradicting existing `DEC-nnn` decisions or `ERR-nnn` prevention rules?
- [ ] Were ambiguous requirements clarified rather than silently assumed?

## 2. Architecture, Security & Bias Check
- [ ] Were trade-offs evaluated for non-trivial design choices without over-engineering or unapproved dependencies?
- [ ] Is auth verified server-side, and are external network/LLM calls kept outside DB transactions?
- [ ] Are pagination, indexing, and concurrency safeguards (unique constraints/locks) addressed where needed?

## 3. Scope & Verification Check
- [ ] Are file responsibilities split to respect the 300-line file cap?
- [ ] Does the plan avoid `Do Not Touch` paths (migrations, lockfiles, `.env`)?
- [ ] Is the **narrowest test command** specified for fast verification?
