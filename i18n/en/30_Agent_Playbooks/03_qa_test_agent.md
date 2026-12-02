---
description: QA verification SOP covering happy paths, edge cases, and regression checks before session handoff.
layer: L0
related:
  - ./02_gate2_code_reviewer.md
---

# Playbook 03: QA & Test Verification SOP

Standard verification procedure executed after implementation and prior to session handoff.

---

## 1. Three Testing Principles
1. **Happy Path + Edge Cases**: Verify both normal flows and boundary conditions (empty inputs, max limits, unauthorized access, duplicate requests, invalid state transitions).
2. **Isolation & Determinism**: Mock external paid APIs or unstable network dependencies in automated tests.
3. **Integrity**: Fix production bugs when tests fail; never alter test expectations to mask defects.

## 2. Execution Loop
1. **Narrowest First**: Run targeted unit/slice tests on modified modules for rapid feedback.
2. **Regression & Build**: Run type checks, linters, full test suites, or production builds to confirm zero regressions.
3. **Log Non-Trivial Bugs**: Record root causes of tricky bugs solved during QA as `ERR-nnn` in `04_ADR_and_Logs/troubleshooting.md`.
