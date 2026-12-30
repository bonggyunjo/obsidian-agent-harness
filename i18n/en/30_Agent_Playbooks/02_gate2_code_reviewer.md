---
description: Post-coding Read-Only Blind Audit comparing git diff against L2 specs (REQ/AC), hygiene, security, and test integrity.
layer: L0
---

# Playbook 02: Gate 2 — Code Reviewer Checklist (Read-Only Blind Audit)

> **Isolation & Permission Rules**:
> 1. The reviewer must never edit files (`Read-Only`); report defects strictly with `file:line` references.
> 2. **Blind Input**: Execute in a **separate subagent or fresh session** given only **`git diff` + `L2 spec (REQ/AC)` + `03_Plans/plan_*.md` + `raw test/lint outputs`**.

---

## 1. Spec Coverage & Scope Fidelity (`git diff` vs `L2 Spec`)
- [ ] Are all `REQ-nnn` requirements, `Acceptance Criteria`, and exception cases implemented completely?
- [ ] Is the diff free from unrequested drive-by refactoring or out-of-scope file edits outside `plan_*.md`?
- [ ] Do all added/modified production source files comply with the 300-line/50-line hygiene rules and pragmatic exemptions?

## 2. Code Quality, Static Analysis & Security
- [ ] Do the project's **linter, formatter, and type checker** pass with zero errors?
- [ ] Are there zero hardcoded secrets, local absolute paths, or unvalidated inputs (SQLi, XSS, Path Traversal)?
- [ ] Are concurrency edge cases (duplicate requests, counters, state transitions) properly guarded?
- [ ] Are errors handled explicitly with zero empty `catch {}` blocks swallowing failures?

## 3. Verification Integrity & Automated Harness Validator (Anti-Cheating)
- [ ] Are there zero signs of test tampering (`@Disabled`, `@Ignore`, `.skip`, `xit`, weakened assertions)?
- [ ] Did both `scripts/validate_harness.*` (with `--code-repo`) and the target test/build commands **actually execute and exit with `Exit Code 0`**?

---

## 4. Verdict Severity & Circuit Breaker
- **`BLOCKER`**: Missing spec/AC, security flaw, test tampering, lint/build failure, `Do Not Touch` violation → **Immediate `REJECT`**
- **`MAJOR`**: Unjustified >300-line bloat, concurrency/error-handling bug, missing edge-case tests → **`REJECT`**
- **`NIT`**: Minor readability/naming suggestions → **`PASS` allowed**
- **Circuit Breaker**: After **2 consecutive `REJECT` verdicts** on the same implementation, halt autonomous retries and **escalate to the user**.

## 5. Required Review Output Format
```markdown
- **Verdict**: PASS | REJECT
- **Spec Coverage**: `REQ-001` (OK/MISS), `REQ-002` (OK/MISS) ...
- **Findings**:
  - `[BLOCKER|MAJOR|NIT]` `path/to/file:line` — defect summary and fix criteria
- **Verification Evidence**: exact test/lint/validator commands run and observed `Exit Code`
- **Unknowns / Residual Risks**: unverified areas due to environment limits
```

---

## Related
- [AGENTS.md](../AGENTS.md)
- [code_hygiene_rules.md](../00_Global_Guardrails/code_hygiene_rules.md)
- [security_and_cost.md](../00_Global_Guardrails/security_and_cost.md)
- [anti_bias_and_cheating.md](../00_Global_Guardrails/anti_bias_and_cheating.md)
- [03_qa_test_agent.md](./03_qa_test_agent.md)
