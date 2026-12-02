# obsidian-agent-harness

> **An Obsidian-native Context Engineering & Quality-Gate Harness that eliminates context rot, confirmation bias, and code bloat in AI coding agents.**

🌐 **Language**: [한국어 (`README.md`)](./README.md) | **English**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)
![Obsidian Ready](https://img.shields.io/badge/Obsidian-Zero--Config-7C3AED)
![Agent Agnostic](https://img.shields.io/badge/Agents-Claude_Code_%7C_Antigravity_%7C_Cursor_%7C_Codex-10B981)

---

## 1. Why `obsidian-agent-harness`?

Building real-world software with AI coding agents via raw prompt-and-paste ("vibe coding") predictably hits **four structural failure modes**:

1. **Context Rot & Token Exhaustion**: Long sessions or dumping unorganized docs into the prompt wastes tokens and degrades model attention, causing agents to forget critical constraints.
2. **Confirmation Bias & Test Tampering**: The same agent that writes a flawed plan justifies its own design, or masks failing tests with `@Disabled`/`.skip` and claims success.
3. **God Files & Scope Creep**: Without hard structural brakes, agents generate 1,000-line monolithic files and perform unrequested drive-by refactoring across unrelated modules.
4. **Session Amnesia**: Resetting the chat window to save tokens wipes out architectural intent, edge-case decisions, and recent debugging lessons.

**`obsidian-agent-harness`** bridges **Obsidian** (the clearest visual dashboard for humans) with **standard local Markdown** (the native format for AI agents). Rather than a static prompt list, it provides an integrated engineering harness featuring **`L0 ~ L3` progressive disclosure routing, language-agnostic global guardrails, `Read-Only` audit gates, and a 50-line session handoff loop**.

---

## 2. Architecture & Directory Structure (What's Inside?)

### End-to-End Agent Workflow

```mermaid
flowchart LR
    Start["Session Start<br/>Read L0 Rules + L0.5 activeContext"] --> Plan["Draft plan.md<br/>Selectively load target L1/L2 docs"]
    Plan --> Gate1{"Gate 1 Plan Audit<br/>(Read-Only)"}
    Gate1 -- "REJECT (Bias / Rule Violation)" --> Plan
    Gate1 -- "PASS" --> Impl["Implement & Unit Test<br/>(Enforce <= 300-line file cap)"]
    Impl --> Gate2{"Gate 2 Code Review & QA<br/>(git diff vs REQ-nnn)"}
    Gate2 -- "REJECT (Missing Spec / Verification Bypass)" --> Impl
    Gate2 -- "PASS (Exit Code 0)" --> Handoff["Session Handoff<br/>Sync L2 · Append L3 · Overwrite 50-line L0.5"]
    Handoff --> Reset["Reset Context Window"]
    Reset --> Start
```

### Repository Layout

```txt
obsidian-agent-harness/
├── AGENTS.md                        # [L0 Entrypoint] Global routing rules & 5 authoring standards (SSOT)
├── .obsidian/app.json               # [Zero-Config] Pre-configured relative Markdown links (Wikilinks OFF)
├── 00_Global_Guardrails/            # [L0 Constitution] Language-agnostic safety & quality constraints
│   ├── code_hygiene_rules.md        # 300-line file / 50-line function cap, strict scope, minimal deps
│   ├── anti_bias_and_cheating.md    # Ask don't guess, trade-off comparison, zero test tampering
│   └── security_and_cost.md         # Secret hygiene, mandatory <REDACTED> masking, billing/API brakes
├── 10_Projects/                     # Isolated per-project workspaces (kept clean out of the box)
├── 20_Knowledge_Base/               # Reusable engineering lessons promoted from real bug fixes
│   └── knowledge_moc.md             # Promotion criteria (real-world gotchas only, zero textbook fluff)
├── 30_Agent_Playbooks/              # 5 operational SOPs & Read-Only audit gates
│   ├── 00_project_bootstrap.md      # Stack scan & initial L1 core rules setup
│   ├── 01_gate1_plan_auditor.md     # Pre-coding plan audit checklist (Read-Only, PASS/REJECT)
│   ├── 02_gate2_code_reviewer.md    # Post-coding spec vs git diff review (Read-Only, PASS/REJECT)
│   ├── 03_qa_test_agent.md          # Happy-path, edge-case, and regression verification SOP
│   └── 04_session_handoff_sop.md    # 4-step pre-reset sync, ADR/bug append, and 50-line handoff SOP
├── 90_Templates/                    # Ready-to-copy project skeleton & document templates
│   ├── _project_skeleton/           # Copy directly into 10_Projects/<project_name>/
│   ├── plan_template.md             # Pre-implementation plan template
│   └── knowledge_note_template.md   # Reusable technical note template
└── i18n/en/                         # Complete 1:1 English vault pack (1-command switch)
```

### Progressive Disclosure Layers (`L0 ~ L3`)

To keep token usage minimal and signal-to-noise high, documents are strictly separated by when they are read and how they are updated:

| Layer | Path | Role | When Agent Reads | Update Policy |
| :--- | :--- | :--- | :--- | :--- |
| **L0** | `AGENTS.md`, `00_Global_Guardrails/`, `00_MOC/` | Global rules & routing map | At session start | Updated rarely |
| **L0.5** | `10_Projects/<project>/activeContext.md` | Short-term session handoff state | Mandatory at session start | **Overwrite (`<= 50 lines`)** at session end |
| **L1** | `10_Projects/<project>/01_Core_Rules/` | Architecture, schema, stack pitfalls | When designing/changing structure | Updated on structural changes |
| **L2** | `10_Projects/<project>/02_Specs_and_Skills/` | Domain feature specs (`REQ-nnn`) | Selectively for target domain | Synced after implementation |
| **L3** | `10_Projects/<project>/04_ADR_and_Logs/` | ADRs (`DEC-nnn`) & bugs (`ERR-nnn`) | Targeted lookup (`grep -n`) | **Append-only** at session end |

---

## 3. Defined Guardrails & Authoring Standards

### ① Three Global Guardrails (`00_Global_Guardrails/`)
Instead of bloating prompts with basic naming conventions LLMs already know, this harness enforces **universal guardrails against high-frequency agent failures**:
* **Code Hygiene & Anti-Bloat** ([code_hygiene_rules.md](./i18n/en/00_Global_Guardrails/code_hygiene_rules.md)): Enforces a **300-line file cap** and **50-line function cap**, forbids out-of-scope refactoring, blocks unapproved third-party dependencies, and prevents premature abstraction.
* **Anti-Bias & Anti-Cheating** ([anti_bias_and_cheating.md](./i18n/en/00_Global_Guardrails/anti_bias_and_cheating.md)): Requires asking clarifying questions on ambiguous specs, mandates comparing **at least 2 alternatives** for major design decisions, and strictly forbids skipping tests (`.skip`, `@Disabled`) or weakening assertions to fake green builds.
* **Security & Cost Brakes** ([security_and_cost.md](./i18n/en/00_Global_Guardrails/security_and_cost.md)): Blocks hardcoded secrets, mandates **`<REDACTED>` masking** for passwords/keys/tokens/private IPs in vault logs (safe for public GitHub repos), requires approval before paid API loops, and forbids synchronous external network/LLM calls inside DB transactions.

### ② Five Agent-Friendly Markdown Standards (`AGENTS.md`)
1. **Minimal YAML Frontmatter**: Only `description` (1-line read trigger), `layer`, and `related`.
2. **Relative Standard Markdown Links (`Wikilinks OFF`)**: Uses `[doc](./file.md)` instead of `[[doc]]` so links work identically in Obsidian, GitHub web viewer, and agent file tools.
3. **Traceable Unique IDs (`REQ-001`, `DEC-001`, `ERR-001`)**: Allows agents to extract exact entries via `grep -n` without loading entire log files.
4. **Strict `snake_case.md` Filenames**: Eliminates whitespace/encoding issues across CLI tools and operating systems.
5. **Atomic Notes**: One bounded domain per file so agents load only what they need.

---

## 4. How to Use

### Step 1. Clone & Switch to English Pack (Optional, 5 Seconds)
1. Click **`Use this template`** (recommended for clean history or private repos) or **`Fork`**, then clone locally.
2. *(For English Vault Users)* Overwrite the default Korean vault files with the built-in English pack in one command:
   - **macOS / Linux**: `cp -rf i18n/en/* .`
   - **Windows (PowerShell)**: `Copy-Item -Path .\i18n\en\* -Destination . -Recurse -Force`
3. Open **Obsidian** → `Open folder as vault` → select the cloned directory. (`.obsidian/app.json` automatically configures relative Markdown links out of the box.)

### Step 2. Create a Project & Connect Code Repositories
1. Copy `90_Templates/_project_skeleton/` to `10_Projects/<your_project_name>/`.
2. Place your code repository (monorepo or multi-repo `server` / `web`) alongside the vault:

```txt
workspace/
├── obsidian-agent-harness/            # Shared agent context vault
├── my-service-server/                 # Backend repository
└── my-service-web/                    # Frontend repository
```

3. Add this entrypoint snippet to each code repository's root `AGENTS.md` (or `CLAUDE.md` / `.cursorrules`):

```markdown
# Project Agent Instructions

Before writing code, consult the architecture vault in the following order:
1. Global Constitution & Guardrails: `../obsidian-agent-harness/AGENTS.md` and `../obsidian-agent-harness/00_Global_Guardrails/`
2. Active Session State & Routing Map: `../obsidian-agent-harness/10_Projects/<your_project_name>/activeContext.md` and `00_MOC/project_moc.md`
3. Follow progressive disclosure: load only the specific L1/L2 documents relevant to the current task.
```

### Step 3. Four-Stage Development Loop Prompts

| Stage | Example Prompt to Your Agent |
| :--- | :--- |
| **① Bootstrap** | *"Follow `30_Agent_Playbooks/00_project_bootstrap.md` to scan this codebase's stack and initialize `10_Projects/my-app/01_Core_Rules/` and `activeContext.md`."* |
| **② Plan & Gate 1** | *"Draft `plan.md` for `REQ-001`, then run a Read-Only audit using `01_gate1_plan_auditor.md` and report PASS/REJECT before touching any code."* |
| **③ Build & Gate 2** | *"Implement the approved plan and run tests. Then audit `git diff` against the spec using `02_gate2_code_reviewer.md` and `03_qa_test_agent.md`."* |
| **④ Handoff & Reset** | *"Execute all 4 steps of `04_session_handoff_sop.md`: sync L2 specs, append `DEC/ERR` logs, and overwrite `activeContext.md` within 50 lines so I can reset the session."* |

---

## 5. Best Practices for Maximum Efficiency

1. **One Hub Vault for Personal Work vs. Dedicated Vaults for Teams**
   - **Solo / Side Projects (`1 Vault = N Projects`)**: Keep a single personal hub vault and add new folders under `10_Projects/` from `_project_skeleton`. Your `20_Knowledge_Base/` notes and refined guardrails compound across every project you build.
   - **Team / Client Projects (`1 Vault = 1 Team`)**: When collaborating or isolating confidential client work, click `Use this template` to spin up a dedicated private vault for that team.
2. **Reset Early Using the 50-Line Rule**
   - Do not chain 4–5 features in a single bloated chat thread. After each completed feature/milestone, run `04_session_handoff_sop.md` and start a fresh session. Reading a crisp 50-line `activeContext.md` restores full context in seconds with peak model reasoning quality.
3. **Separate the Builder from the Auditor**
   - Delegate `Gate 1` (Plan Audit) and `Gate 2` (Code Review) to a separate `Read-Only` subagent or fresh session. An independent context catches architectural blind spots and confirmation bias far more reliably than self-review.
4. **Promote Only Battle-Tested Gotchas**
   - Keep `20_Knowledge_Base/` lean by promoting only real-world `ERR-nnn` root causes (e.g., ORM flush ordering, race conditions, async transaction traps) that will save hours in future projects.

---

## 6. Real-World Full-Stack Showcase

Want to see how this `L0 ~ L3` vault architecture scales across a complete multi-repo production-style build (`Spring Boot` + `Nuxt 3` + `PostgreSQL pgvector RAG` + `Redis`)? Explore the live reference vault that inspired this harness:

* 🔗 **Live Reference Vault**: [bonggyunjo/dev-obsidian-base (`10_Projects/roomora`)](https://github.com/bonggyunjo/dev-obsidian-base)

---

## License

Released under the [MIT License](./LICENSE). Free to fork, adapt, and customize for personal or commercial workflows.
