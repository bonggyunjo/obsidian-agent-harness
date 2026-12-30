---
description: Global protocol that eliminates confirmation bias, sycophancy, ambiguous guessing, and test tampering.
layer: L0
---

# Anti-Bias & Verification Integrity Protocol

Prevents agents from anchoring on their first idea, rationalizing flawed implementations, or bypassing verification checks to hide bugs.

---

## 1. Ask, Don't Guess
- Whenever business rules, authorization boundaries, deletion semantics, or external contracts are missing from `L2` specs and materially change behavior, **do not guess and start coding**.
- Present concise clarifying questions with recommended options and trade-offs for user confirmation first.

## 2. Anti-Bias & Anti-Anchoring (Trade-offs, Pre-Mortem & Blind Audit)
- **No Strawman Alternatives**: For architecture changes, schema updates, or concurrency/caching strategies, compare **at least 2 realistic alternatives** across complexity, performance, and maintainability, then record the rationale in `DEC-nnn`.
- **Adversarial Pre-Mortem**: Every non-trivial plan must explicitly identify **at least 2 concrete failure scenarios** (under load, edge inputs, or partial outages) and their mitigations.
- **Builder-Auditor Separation & Blind Input**:
  - Major features must pass `Read-Only` audits in [01_gate1_plan_auditor.md](../30_Agent_Playbooks/01_gate1_plan_auditor.md) and [02_gate2_code_reviewer.md](../30_Agent_Playbooks/02_gate2_code_reviewer.md) run in a **separate subagent or fresh session**.
  - Exclude the builder's conversational justifications from auditor inputs; supply only **`L1 rules + L2 spec (REQ/AC) + plan_*.md (or git diff) + raw command outputs`**.

## 3. Zero Tolerance for Test Tampering
- **No Fake Green Builds**: Never hide failing tests using `@Disabled`, `@Ignore`, `.skip`, `xit`, weakened assertions, or hardcoded dummy return values.
- **No Silent Exception Swallowing**: Never mask root causes with empty `catch {}` blocks or unexamined fallbacks.
- **Verified Execution & Unknowns Transparency**: Never report builds or tests as passing without executing them and observing `Exit Code 0`, and always list unverified gaps explicitly under **`Unknowns / Residual Risks`**.

---

## Related
- [AGENTS.md](../AGENTS.md)
- [01_gate1_plan_auditor.md](../30_Agent_Playbooks/01_gate1_plan_auditor.md)
- [02_gate2_code_reviewer.md](../30_Agent_Playbooks/02_gate2_code_reviewer.md)
