# obsidian-agent-harness

> **An Obsidian-native Context Engineering & Quality-Gate Harness that structurally and mechanically prevents context rot, confirmation bias, code bloat, and session amnesia in AI coding agents.**

🌐 **Language**: [한국어 (`README.md`)](./README.md) | **English**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)
![Obsidian Ready](https://img.shields.io/badge/Obsidian-Zero--Config-7C3AED)
![Agent Agnostic](https://img.shields.io/badge/Agents-Claude_Code_%7C_Antigravity_%7C_Cursor_%7C_Codex-10B981)

---

## 1. Why `obsidian-agent-harness`?

Building real-world software with AI coding agents via raw prompt-and-paste ("vibe coding") predictably hits **four structural failure modes**:

1. **Context Rot & Token Exhaustion**: Long sessions or dumping unorganized docs into the prompt wastes tokens and degrades model attention, causing agents to forget critical constraints.
2. **Confirmation Bias & Verification Bypass**: The same agent that writes a flawed plan justifies its own design, or masks failing tests with `@Disabled`/`.skip` and claims success.
3. **God Files & Scope Creep**: Without hard structural brakes, agents generate 1,000-line monolithic files and perform unrequested drive-by refactoring across unrelated modules.
4. **Session Amnesia & Crash Loss**: Resetting the chat window—or losing a session mid-task to context compaction or errors—wipes out architectural intent and in-flight progress.

**`obsidian-agent-harness`** combines **Obsidian** (the clearest visual dashboard for humans), **standard local Markdown** (the native format for AI agents), and **zero-dependency validation scripts (Hard Enforcement)** into one integrated agent control harness.

---

## 2. Architecture & Directory Structure (What's Inside?)

### End-to-End Agent Workflow

```mermaid
flowchart LR
    Start["Session Start<br/>L0 + active_context + Git Verify"] --> Spec["Spec & Plan (00b SOP)<br/>L1/L2 REQ·AC & 03_Plans/plan_*.md"]
    Spec --> Gate1{"Gate 1 Blind Audit<br/>(Isolated Read-Only Session)"}
    Gate1 -- "REJECT (2x -> Escalate)" --> Spec
    Gate1 -- "PASS" --> Impl["Implement & Mid-Task Checkpoints<br/>(<=300-line cap · Lint/Type-check)"]
    Impl --> Gate2{"Gate 2 Blind Review & QA<br/>(git diff vs AC + validate_harness)"}
    Gate2 -- "REJECT (2x -> Escalate)" --> Impl
    Gate2 -- "PASS (Exit Code 0)" --> Handoff["Session Handoff<br/>Sync L2 · Append L3 · Overwrite 50-line L0.5"]
    Handoff --> Reset["Reset Context Window"]
    Reset --> Start
```

### Repository Layout

```txt
obsidian-agent-harness/
├── AGENTS.md                        # [L0 Hub] Global routing map, Cold-Start Git verify & 5 standards (SSOT)
├── .obsidian/
│   ├── app.json                     # [Zero-Config] Relative Markdown links ON · ignores i18n/Templates/scripts
│   └── graph.preset.json            # [Optional Preset] Color groups for L0/Playbooks/KB/Projects in Graph View
├── 00_Global_Guardrails/            # [L0 Constitution] Language-agnostic safety & quality constraints
│   ├── code_hygiene_rules.md        # 300-line/50-line caps + smart exemptions, lint/type-check, strict scope
│   ├── anti_bias_and_cheating.md    # Ask don't guess, Pre-Mortem, Blind Audit, zero test tampering
│   └── security_and_cost.md         # Secret hygiene, <REDACTED> masking + scanner, billing/API brakes
├── 10_Projects/                     # Isolated per-project workspaces (kept clean out of the box)
├── 20_Knowledge_Base/               # Reusable engineering lessons promoted from real bug fixes
│   └── knowledge_moc.md             # Read triggers, promotion criteria & promoted notes index table
├── 30_Agent_Playbooks/              # 6 operational SOPs & isolated Read-Only audit gates
│   ├── 00_project_bootstrap.md      # Stack scan & initial L1 core rules setup
│   ├── 00b_spec_and_plan_authoring.md # Phase 0 planning: interview -> REQ/AC -> 03_Plans/plan_*.md
│   ├── 01_gate1_plan_auditor.md     # Pre-coding blind plan audit (severity/Circuit Breaker/report schema)
│   ├── 02_gate2_code_reviewer.md    # Post-coding git diff vs AC blind review (severity/validator check)
│   ├── 03_qa_test_agent.md          # AC-mapped happy/edge tests, static checks & regression SOP
│   └── 04_session_handoff_sop.md    # Mid-task checkpoints, 4-step handoff sync & Cold-Start Git recovery
├── 90_Templates/                    # Ready-to-copy project skeleton & document templates
│   ├── _project_skeleton/           # Copy directly into 10_Projects/<project_name>/
│   │   ├── active_context.md        # L0.5 short-term memory (git_branch/commit/phase + checkpoints, <=50 lines)
│   │   ├── 00_MOC/                  # project_moc.md (project routing hub)
│   │   ├── 01_Core_Rules/           # system_architecture.md, data_schema.md, coding_standards.md
│   │   ├── 02_Specs_and_Skills/     # feature_spec_sample.md (Non-Goals + Given-When-Then AC)
│   │   ├── 03_Plans/                # plans_index.md (plan_<REQ-nnn>.md storage & lifecycle)
│   │   └── 04_ADR_and_Logs/         # decisions.md, troubleshooting.md (with top quick-lookup indexes)
│   ├── plan_template.md             # Pre-coding plan template with Alternatives + 2 Pre-Mortem scenarios
│   └── knowledge_note_template.md   # Reusable technical note template
├── scripts/                         # [Hard Enforcement] Zero-dependency vault & code diff validators
│   ├── validate_harness.ps1         # Windows PowerShell 5.1+ validator
│   ├── validate_harness.sh          # macOS / Linux POSIX validator
│   └── pre-commit.sample            # Sample Git pre-commit hook
└── i18n/en/                         # Complete 1:1 English vault pack (1-command switch)
```

### Progressive Disclosure Layers (`L0 ~ L3`)

| Layer | Path | Role | When Agent Reads | Update Policy |
| :--- | :--- | :--- | :--- | :--- |
| **L0** | `AGENTS.md`, `00_Global_Guardrails/`, `00_MOC/` | Global rules & routing hub | At session start | Updated rarely |
| **L0.5** | `10_Projects/<project>/active_context.md` | Short-term memory + Git baseline | Start + `git status` verify | Mid-task checkpoint & **Overwrite (`<= 50 lines`)** |
| **L1** | `10_Projects/<project>/01_Core_Rules/` | Architecture, schema, stack pitfalls | When designing/changing structure | Updated on structural changes |
| **L2** | `02_Specs_and_Skills/`, `03_Plans/` | Domain specs (`REQ-nnn`+AC) & plans | Selectively for target domain | Synced after implementation |
| **L3** | `10_Projects/<project>/04_ADR_and_Logs/` | ADRs (`DEC-nnn`) & bugs (`ERR-nnn`) | Scan top index, `grep -n` lookup | **Append** index row + entry at handoff |

---

## 3. Defined Guardrails & Mechanical Hard Enforcement

### ① Three Global Guardrails (`00_Global_Guardrails/`)
* **Code Hygiene & Static Checks** ([code_hygiene_rules.md](./i18n/en/00_Global_Guardrails/code_hygiene_rules.md)): **300-line file / 50-line function caps** with pragmatic exemptions (schemas, migrations, constants; forbids artificial line-count splitting), zero-error linter/type-check requirement, strict scope, and minimal dependencies.
* **Anti-Bias & Verification Integrity** ([anti_bias_and_cheating.md](./i18n/en/00_Global_Guardrails/anti_bias_and_cheating.md)): Ask don't guess, **2+ realistic alternatives + 2 Pre-Mortem failure scenarios**, **isolated Blind Audits (`BLOCKER/MAJOR/NIT` + 2-strike Circuit Breaker escalation)**, and zero tolerance for `.skip`/`@Disabled` test tampering.
* **Security & Cost Brakes** ([security_and_cost.md](./i18n/en/00_Global_Guardrails/security_and_cost.md)): Zero hardcoded secrets, mandatory **`<REDACTED>` masking** backed by automated scanning, approval gates before paid API loops, and no synchronous external network/LLM calls inside DB transactions.

### ② Automated Harness Validators (`scripts/validate_harness.*`)
Enforce critical rules mechanically instead of relying purely on LLM compliance (`Exit Code 0` = PASS, `1` = FAIL):
* **Vault Checks**: `active_context.md` `<= 50` line cap, leaked secret/token/private-key regex scan, broken relative Markdown links, required YAML Frontmatter (`description`, `layer`), and `snake_case.md` filename discipline.
* **Code Repo Diff Checks (optional `-CodeRepo` / `--code-repo`)**: flags modified production source files over 300 lines and newly added `.skip`, `@Disabled`, `xit`, or empty `catch {}` blocks in `git diff`.

```powershell
# Windows (PowerShell) — Vault check / Vault + Code repo diff check
.\scripts\validate_harness.ps1
.\scripts\validate_harness.ps1 -CodeRepo ..\my-service-server
```

```bash
# macOS / Linux
./scripts/validate_harness.sh
./scripts/validate_harness.sh --code-repo ../my-service-server
```

---

## 4. How to Use

### Step 1. Clone, Switch to English Pack & Open in Obsidian
1. Click **`Use this template`** (recommended) or **`Fork`**, then clone locally.
2. *(For English Vault Users)* Overwrite the default Korean vault files and remove `i18n/` so duplicate files never pollute agent search:
   - **macOS / Linux**: `cp -rf i18n/en/* . && rm -rf i18n`
   - **Windows (PowerShell)**: `Copy-Item -Path .\i18n\en\* -Destination . -Recurse -Force; Remove-Item -Recurse -Force .\i18n`
3. Open **Obsidian** → `Open folder as vault` → select the cloned directory.
   * `.obsidian/app.json` configures relative Markdown links and excludes `i18n/`, `90_Templates/`, and `scripts/` from Graph/Quick Switcher noise.
   * *(Optional)* Copy `.obsidian/graph.preset.json` to `.obsidian/graph.json` for layered Graph View colors.

### Step 2. Create a Project & Connect Code Repositories
1. Copy `90_Templates/_project_skeleton/` to `10_Projects/<your_project_name>/` (lowercase `snake_case`, keeping 2-level depth).
2. Place your code repositories alongside the vault:

```txt
workspace/
├── obsidian-agent-harness/            # Shared agent context vault
├── my-service-server/                 # Backend repository
└── my-service-web/                    # Frontend repository
```

3. Add this entrypoint snippet to each code repo's root `AGENTS.md` (or `CLAUDE.md`, `.cursor/rules/harness.mdc`):

```markdown
# Project Agent Instructions

Before writing code, consult the architecture vault in the following order:
1. Global Constitution & Routing Map: `../obsidian-agent-harness/AGENTS.md` and `../obsidian-agent-harness/00_Global_Guardrails/`
2. Active Session State & Map: `../obsidian-agent-harness/10_Projects/<your_project_name>/active_context.md` and `00_MOC/project_moc.md`
3. Cold-Start Verification: run `git status` and `git log -n 3` to reconcile the working tree against `active_context.md` before editing.
4. Follow progressive disclosure: load only target L1/L2 docs and L3 top index tables relevant to the active task.
```

### Step 3. Tool-Specific Bridge Guide (Accessing Sibling Vault `../`)
Many coding agents sandbox file access to the currently opened code repo root. Configure cross-directory access using the pattern matching your tool:

| Tool | Recommended Vault Bridge |
| :--- | :--- |
| **Cursor / VS Code** | Use `File → Add Folder to Workspace` to open both the code repo and `obsidian-agent-harness` as a **Multi-root Workspace** (`.code-workspace`) |
| **Claude Code** | Launch with `--add-dir ../obsidian-agent-harness` or add the vault path to `additionalDirectories` in settings |
| **Antigravity** | Open the parent `workspace/` directory as the active workspace, or link the vault with explicit read/write access |
| **Remote Agents / CI** | Mount the vault as a Git Submodule (e.g. `.docs/harness`) or register it as an allowed root in a Filesystem/Obsidian MCP server |

### Step 4. Five-Stage Development Loop Prompts

| Stage | Example Prompt to Your Agent |
| :--- | :--- |
| **① Bootstrap** | *"Follow `30_Agent_Playbooks/00_project_bootstrap.md` to scan this codebase's stack and initialize `10_Projects/my_app/01_Core_Rules/` and `active_context.md`."* |
| **② Spec & Plan** | *"Follow `30_Agent_Playbooks/00b_spec_and_plan_authoring.md`: clarify ambiguities first, write `REQ-001` (with Given-When-Then AC) under `02_Specs_and_Skills/`, and draft `03_Plans/plan_req001.md`."* |
| **③ Gate 1 Blind Audit** | *(In a separate Read-Only subagent/session)* *"Audit `03_Plans/plan_req001.md` blindly using `01_gate1_plan_auditor.md` against `01_Core_Rules/` and `REQ-001` only, and output the structured PASS/REJECT report."* |
| **④ Build & Gate 2 Review** | *"Implement the approved `plan_req001.md` and run QA (`03_qa_test_agent.md`). Then run an **independent Read-Only reviewer** with `02_gate2_code_reviewer.md` and `scripts/validate_harness.*`."* |
| **⑤ Handoff & Reset** | *"Execute all 4 steps of `04_session_handoff_sop.md`: sync L2/plan status, append L3 index + entries, run `validate_harness`, and overwrite `active_context.md` within 50 lines."* |

---

## 5. Best Practices for Maximum Efficiency

1. **One Hub Vault for Personal Work vs. Dedicated Vaults for Teams**: Keep a single personal hub vault (`1 Vault = N Projects`) so `20_Knowledge_Base/` compounds across every project; use `Use this template` → `Private` only for isolated team/client work.
2. **Mid-Task Checkpoints + 50-Line Reset Habit**: Reset the chat after each completed feature via `04_session_handoff_sop.md`, and update `active_context.md` checkboxes whenever context hits ~60–70% so sudden interruptions never erase in-flight progress.
3. **True Blind Audits + 2-Strike Escalation**: Self-review in the same thread fails to block confirmation bias. Always isolate Gate 1/2 auditors and escalate to a human after 2 consecutive `REJECT` verdicts.
4. **Promote Battle-Tested Pitfalls (`ERR-nnn` → `20_Knowledge_Base`)**: Generalize painful real-world root causes into `20_Knowledge_Base/` and index them in `knowledge_moc.md` so future Gate 1 audits catch them upfront.

---

## 6. Real-World Full-Stack Showcase

Want to see how this `L0 ~ L3` vault architecture scales across a complete multi-repo production-style build (`Spring Boot` + `Nuxt 3` + `PostgreSQL pgvector RAG` + `Redis`)? Explore the live reference vault that inspired this harness:

* 🔗 **Live Reference Vault**: [bonggyunjo/dev-obsidian-base (`10_Projects/roomora`)](https://github.com/bonggyunjo/dev-obsidian-base)

---

## License

Released under the [MIT License](./LICENSE). Free to fork, adapt, and customize for personal or commercial workflows.
