---
description: QA verification SOP mapping Acceptance Criteria to happy-path, edge-case, static analysis, and regression checks.
layer: L0
---

# Playbook 03: QA & Test Verification SOP

Standard verification procedure before passing Gate 2 and performing session handoff.

---

## 1. Three Test Design Principles
1. **AC Mapping + Happy/Edge Pairs**: Map tests 1:1 to every `Acceptance Criteria (Given-When-Then)` in the L2 spec, pairing happy paths with boundary cases (empty inputs, max length, unauthorized access, duplicate requests, invalid state transitions).
2. **Isolation & Determinism**: Use mocks/stubs or isolated local environments instead of hitting live paid APIs or flaky external networks.
3. **Test Integrity**: When a test fails, fix the production root cause—never tweak assertions or skip tests to fake a green build.

## 2. Execution Loop
1. **Unit / Slice First (Narrowest First)**: Run only tests directly tied to the modified module for fast feedback.
2. **Static Checks + Regression Build**: Once unit tests pass, run linters, type checkers, full test suite, and production build checks to verify zero regressions.
3. **Transparent Evidence**: Report exact commands executed, pass/fail counts, observed `Exit Code 0`, and any environment-limited `Unknowns`.
4. **Log Non-Trivial Fixes**: Record root causes and prevention rules for non-trivial bugs in `04_ADR_and_Logs/troubleshooting.md` (`ERR-nnn`) during handoff.

---

## Related
- [AGENTS.md](../AGENTS.md)
- [anti_bias_and_cheating.md](../00_Global_Guardrails/anti_bias_and_cheating.md)
- [02_gate2_code_reviewer.md](./02_gate2_code_reviewer.md)
- [04_session_handoff_sop.md](./04_session_handoff_sop.md)
