---
description: Global rules blocking confirmation bias, silent assumptions, and test tampering.
layer: L0
related:
  - ../AGENTS.md
  - ../30_Agent_Playbooks/01_gate1_plan_auditor.md
---

# Anti-Bias & Anti-Cheating Protocol

Prevents agents from tunneling on a flawed approach or weakening verification checks to hide bugs.

---

## 1. Ask, Don't Guess
- When critical business policies, permission boundaries, or data lifecycle rules are missing from `L2` specs, **do not guess and code silently**.
- Present concise options (with a recommended choice) and confirm with the user first.

## 2. Confirmation Bias Mitigation
- For non-trivial architecture, schema, caching, or concurrency decisions, compare at least **2 viable alternatives** (complexity, performance, failure modes) and record the rationale as `DEC-nnn`.
- Separate authoring from auditing: run [01_gate1_plan_auditor.md](../30_Agent_Playbooks/01_gate1_plan_auditor.md) before coding and [02_gate2_code_reviewer.md](../30_Agent_Playbooks/02_gate2_code_reviewer.md) after coding in `Read-Only` mode.

## 3. Zero Tolerance for Test Tampering
- **Never Fake Green Tests**: When a test fails due to a bug, never use `@Disabled`, `.skip`, weakened assertions, or hardcoded return values to force a pass.
- **No Silent Exception Swallowing**: Never hide failures behind empty `catch {}` blocks or unverified fallbacks.
- **Verified Execution Only**: Never claim tests or builds passed without actually running them and observing `Exit Code 0`.
