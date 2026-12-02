---
description: Global vault standards, progressive disclosure routing rules, and safety constitution (SSOT).
layer: L0
related:
  - ./00_Global_Guardrails/code_hygiene_rules.md
  - ./00_Global_Guardrails/anti_bias_and_cheating.md
  - ./00_Global_Guardrails/security_and_cost.md
---

# AGENTS.md — Obsidian Agent Harness Standards

This vault serves as the Single Source of Truth (SSOT) for software architecture, specs, ADRs, and troubleshooting, engineered to prevent **context pollution, confirmation bias, and code bloat** in AI coding agents.

---

## 1. Core Operating Principles

1. **Progressive Disclosure**:
   - Never load every `.md` file in the vault at the start of a session.
   - Start strictly with the target project's `activeContext.md`, `00_MOC/project_moc.md`, and the 3 files in `00_Global_Guardrails/`. Load specific `L1`/`L2` documents only when relevant to the active task.
2. **Scope Isolation**:
   - When working on `10_Projects/<project>/`, never read or modify another project directory without explicit user instruction.
   - Skip `README*`, `90_Templates/`, and `i18n/` during normal coding sessions.
3. **Mandatory Guardrails**:
   - Never violate [code_hygiene_rules.md](./00_Global_Guardrails/code_hygiene_rules.md), [anti_bias_and_cheating.md](./00_Global_Guardrails/anti_bias_and_cheating.md), or [security_and_cost.md](./00_Global_Guardrails/security_and_cost.md).

---

## 2. Document Layer Architecture (L0 ~ L3)

| Layer | Path | Purpose | Agent Read & Update Rule |
| :--- | :--- | :--- | :--- |
| **L0** | `AGENTS.md`, `00_Global_Guardrails/`, `00_MOC/` | Global guardrails & routing map | Read at session start |
| **L0.5** | `10_Projects/<project>/activeContext.md` | Short-term session handoff memory | Read at start; **Overwrite (<= 50 lines)** at session end |
| **L1** | `10_Projects/<project>/01_Core_Rules/` | Architecture, schema, stack gotchas | Read when designing or modifying core structure |
| **L2** | `10_Projects/<project>/02_Specs_and_Skills/` | Domain feature specs (`REQ-nnn`) | Read selectively & keep synced with implementation |
| **L3** | `10_Projects/<project>/04_ADR_and_Logs/` | ADRs (`DEC-nnn`) & bugs (`ERR-nnn`) | Read conditionally; **Append** at session end |

---

## 3. Five Authoring Standards

1. **Minimal YAML Frontmatter**: Include only `description` (1-line trigger condition), `layer`, and optional `related`.
2. **Relative Standard Markdown Links**: Always use `[doc](./relative_path.md)` instead of `[[wikilinks]]` for 100% compatibility across Obsidian, GitHub web viewer, and agent file tools.
3. **Unique Traceable IDs**: Assign IDs (`REQ-001`, `DEC-001`, `ERR-001`) so agents can extract targeted lines via `grep -n` without loading entire files.
4. **File Naming**: Use lowercase `snake_case.md` (no spaces, emojis, or special characters).
5. **Atomic Notes**: Keep one domain/topic per file with clean `# H1 -> ## H2 -> ### H3` hierarchy.
