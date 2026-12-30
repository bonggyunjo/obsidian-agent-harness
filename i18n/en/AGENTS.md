---
description: Global vault standards, progressive disclosure routing map, and safety constitution (SSOT).
layer: L0
---

# AGENTS.md — Obsidian Agent Harness Standards

This vault serves as the Single Source of Truth (SSOT) for software planning, architecture, specs, ADRs, and troubleshooting, engineered to prevent **context pollution, confirmation bias, code bloat, and session amnesia** in AI coding agents.

---

## 1. Core Operating Principles

1. **Progressive Disclosure**:
   - Never load every `.md` file in the vault at the start of a session.
   - Start strictly with the target project's `active_context.md`, `00_MOC/project_moc.md`, and the 3 global guardrails below. Load specific `L1`/`L2` documents only when relevant to the active task.
2. **Cold-Start Git Verification**:
   - Immediately upon starting a fresh session, run `git status`, `git log -n 3`, and `git diff --stat` in the target code repository and reconcile against `git_branch`, `last_commit`, and `phase` in `active_context.md`.
   - If the working tree and `active_context.md` have drifted (uncommitted edits, manual developer changes, crash residue), pause and confirm the baseline with the user before editing.
3. **Scope Isolation**:
   - When working on `10_Projects/<project>/`, never read or modify another project directory without explicit user instruction.
   - Skip `README*`, `90_Templates/`, `i18n/`, and `scripts/` (except when running validation scripts) during normal coding sessions.
4. **Knowledge Base Lookup Trigger**:
   - Before major architecture planning (pre-Gate 1) or when debugging non-trivial framework/DB/infra failures, scan the index table in [knowledge_moc.md](./20_Knowledge_Base/knowledge_moc.md) for proven patterns first.

---

## 2. Vault Routing Map

### L0 Global Guardrails (Mandatory)
- [code_hygiene_rules.md](./00_Global_Guardrails/code_hygiene_rules.md) — 300-line file / 50-line function cap, smart exemptions, lint/type-check, strict scope
- [anti_bias_and_cheating.md](./00_Global_Guardrails/anti_bias_and_cheating.md) — Ask don't guess, blind audits, Pre-Mortem, zero test tampering
- [security_and_cost.md](./00_Global_Guardrails/security_and_cost.md) — Secret hygiene, `<REDACTED>` masking, billing & external API brakes

### Shared Knowledge Base & Agent Playbooks
- [knowledge_moc.md](./20_Knowledge_Base/knowledge_moc.md) — Cross-project battle-tested troubleshooting index & promotion criteria
- [00_project_bootstrap.md](./30_Agent_Playbooks/00_project_bootstrap.md) — Project skeleton setup and initial stack scan
- [00b_spec_and_plan_authoring.md](./30_Agent_Playbooks/00b_spec_and_plan_authoring.md) — Phase 0 planning: idea to L1/L2 specs (`REQ-nnn` + AC) and `03_Plans/plan_*.md`
- [01_gate1_plan_auditor.md](./30_Agent_Playbooks/01_gate1_plan_auditor.md) — Pre-coding plan audit (Read-Only Blind Audit, `PASS/REJECT`)
- [02_gate2_code_reviewer.md](./30_Agent_Playbooks/02_gate2_code_reviewer.md) — Post-coding `git diff` vs `REQ-nnn` review (Read-Only Blind Audit, `PASS/REJECT`)
- [03_qa_test_agent.md](./30_Agent_Playbooks/03_qa_test_agent.md) — Acceptance-Criteria-driven happy-path, edge-case, and regression verification
- [04_session_handoff_sop.md](./30_Agent_Playbooks/04_session_handoff_sop.md) — Mid-task checkpoints, 4-step handoff sync, and Cold-Start crash recovery

---

## 3. Document Layer Architecture (L0 ~ L3)

| Layer | Path | Purpose | Agent Read & Update Rule |
| :--- | :--- | :--- | :--- |
| **L0** | `AGENTS.md`, `00_Global_Guardrails/`, `00_MOC/` | Global guardrails & routing map | Read at session start |
| **L0.5** | `10_Projects/<project>/active_context.md` | Short-term session handoff memory | Read + Git verify at start; checkpoint & **Overwrite (`<= 50 lines`)** at end |
| **L1** | `10_Projects/<project>/01_Core_Rules/` | Architecture, schema, stack gotchas | Read when designing or modifying core structure |
| **L2** | `10_Projects/<project>/02_Specs_and_Skills/`, `03_Plans/` | Domain specs (`REQ-nnn` + AC) & plans | Read selectively & keep synced with implementation |
| **L3** | `10_Projects/<project>/04_ADR_and_Logs/` | ADRs (`DEC-nnn`) & bugs (`ERR-nnn`) | Scan top index table first, extract via `grep -n`, **Append** at session end |

---

## 4. Five Authoring Standards

1. **Minimal YAML Frontmatter**: Include required `description` (1-line read trigger) and `layer`, plus optional `status` and `updated` on project docs/specs/plans.
2. **Relative Standard Markdown Links (Body Linking Rule)**: Always use `[doc](./relative_path.md)` instead of `[[wikilinks]]` for 100% compatibility across Obsidian, GitHub web viewer, and agent file tools. Because Obsidian does not index plain relative paths inside YAML frontmatter as graph edges, place document links in the **body or a bottom `## Related` section**.
3. **Unique Traceable IDs & Top Indexes**: Assign IDs (`REQ-001`, `DEC-001`, `ERR-001`) and maintain a 1-line summary index table at the top of L3 logs so agents can locate entries via `grep -n` without loading entire files.
4. **File Naming**: Use lowercase `snake_case.md` for all files except standard root filenames (`AGENTS.md`, `README*.md`, `LICENSE`) — no spaces, emojis, or camelCase.
5. **Atomic Notes**: Keep one domain/topic per file with clean `# H1 -> ## H2 -> ### H3` hierarchy.
