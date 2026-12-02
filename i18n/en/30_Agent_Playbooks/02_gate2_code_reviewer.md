---
description: Read-Only post-implementation checklist comparing git diff against L2 specs (REQ) and guardrails.
layer: L0
related:
  - ../00_Global_Guardrails/code_hygiene_rules.md
  - ../00_Global_Guardrails/security_and_cost.md
---

# Playbook 02: Gate 2 — Code Reviewer Checklist (Read-Only)

> **Permission Constraint**: The reviewer operates strictly in `Read-Only` mode, reporting `file:line` defects against specs and issuing **PASS / REJECT**.

---

## 1. Spec Compliance & Scope (`git diff` vs `L2 Spec`)
- [ ] Are all `REQ-nnn` requirements and edge cases in the target spec implemented?
- [ ] Is the diff free of out-of-scope refactoring or unrelated file edits?
- [ ] Do new and modified files respect the 300-line cap and clean separation of concerns?

## 2. Code Quality & Security
- [ ] No hardcoded secrets, local absolute paths, or unvalidated inputs (SQLi, XSS, Path Traversal)?
- [ ] Are race conditions and duplicate requests properly guarded?
- [ ] Are errors handled explicitly without empty `catch` blocks?

## 3. Honest Verification (Anti-Cheating)
- [ ] No skipped tests (`@Disabled`, `.skip`) or weakened assertions?
- [ ] Were the test and build commands **actually executed with `Exit Code 0`**?
