---
description: Mid-task checkpoints, 4-step graceful handoff sync, 50-line overwrite gate, and Cold-Start crash recovery protocol.
layer: L0
---

# Playbook 04: Session Handoff & Crash Recovery SOP

Session amnesia occurs both on intentional resets and during **unexpected mid-task interruptions (context exhaustion, auto-compaction, errors)**. This SOP governs **mid-task checkpoints, graceful handoff, and Cold-Start resume verification**.

---

## 1. Mid-Task Checkpoint Rule (Crash Recovery)
- Even before a feature finishes, refresh `active_context.md` metadata (`phase`, `last_commit`) and its **progress checkboxes (<= 5 lines)** at these points:
  1. Immediately after `Gate 1 PASS` (`phase: IMPLEMENTING`)
  2. After major file milestones or WIP commits
  3. Whenever context usage reaches **~60–70%** or the user pauses work
- **Single Active Task Rule**: Do not overwrite a single project's `active_context.md` from concurrent feature branches. Track parallel tasks in separate `03_Plans/plan_<REQ-nnn>.md` files and keep `active_context.md` pinned to the primary active branch.

---

## 2. Four-Step Graceful Handoff Protocol

Execute in order after completing a feature/milestone and **immediately before resetting the chat session**:

1. **Sync L2 Specs & Plan Status (`02_Specs_and_Skills/`, `03_Plans/`)**:
   - Reflect finalized API signatures, status codes, and business policies in the corresponding `*_spec.md`.
   - Update the finished `03_Plans/plan_<REQ-nnn>.md` `status` to `implemented` (or `archived`).
2. **Append L3 Long-Term Logs (`04_ADR_and_Logs/` — Append + Index)**:
   - Add 1 summary row to the top index table and append `DEC-nnn` in `decisions.md` for major decisions.
   - Add 1 summary row to the top index table and append `ERR-nnn` in `troubleshooting.md` for non-trivial bug fixes. *(Mask all passwords, keys, tokens, and private IPs with `<REDACTED>`.)*
   - Once entries exceed 25–30 items, archive older resolved entries into `archive/` while preserving the top index table.
3. **Evaluate Knowledge Promotion (`20_Knowledge_Base/` — Optional)**:
   - Generalize reusable `ERR-nnn`/`DEC-nnn` lessons into `20_Knowledge_Base/` and add 1 row to [knowledge_moc.md](../20_Knowledge_Base/knowledge_moc.md).
4. **Pre-Overwrite Gate & L0.5 Overwrite (`active_context.md`, `<= 50 lines`)**:
   - **Safety Gate**: Do NOT overwrite `active_context.md` until steps 1–2 are saved, `git status` is clean (or WIP commit SHA is recorded), and `scripts/validate_harness.*` passes.
   - Clear stale history and overwrite `active_context.md` within **50 lines** with `updated`, `phase`, `git_branch`, `last_commit`, `active_req`, `active_plan`, **Current Milestone / Checkpoints / Next Actions / Blockers (`DEC`/`ERR` IDs)**.

---

## 3. Cold-Start Resume Protocol (Fresh Session Verification)
At the start of every new session:
1. Read only `AGENTS.md`, `00_Global_Guardrails/`, `active_context.md`, and `00_MOC/project_moc.md`.
2. Run `git status`, `git log -n 3`, and `git diff --stat` in the target code repo and compare against `git_branch` and `last_commit` in `active_context.md`.
3. If the working tree has drifted from `active_context.md` (uncommitted edits, manual developer changes, crash residue), stop and confirm the baseline with the user before making edits.

---

## Related
- [AGENTS.md](../AGENTS.md)
- [security_and_cost.md](../00_Global_Guardrails/security_and_cost.md)
- [knowledge_moc.md](../20_Knowledge_Base/knowledge_moc.md)
- [03_qa_test_agent.md](./03_qa_test_agent.md)
