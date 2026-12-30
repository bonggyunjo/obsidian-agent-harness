---
description: Language-agnostic code hygiene rules that prevent bloated files, scope creep, and unverified changes.
layer: L0
---

# Code Hygiene & Anti-Bloat Rules

Mandatory guardrails to stop AI agents from dumping thousands of lines into a single file or refactoring unrelated areas.

---

## 1. File & Function Size Guardrails
- **300-Line File Cap**: When a production source file approaches **300 lines**, split it along cohesive responsibility boundaries (modules, classes, components).
- **50-Line Function Cap**: Avoid nesting deeper than 3 levels; prefer early returns and small, focused helper functions.
- **Pragmatic Exemptions & Anti-Fragmentation**:
  - Exempted: test suites, auto-generated code, SQL migrations, static schemas/type declarations (`.d.ts`, OpenAPI/GraphQL), i18n dictionaries, and pure constant/lookup tables.
  - **No artificial splitting**: Never fragment cohesive logic solely to satisfy a line count; split only along meaningful responsibility boundaries.

## 2. Strict Scope Discipline
- **No Unrequested Refactoring**: Do not reformat, rename, or restructure unrelated surrounding files outside the active `plan_*.md` or `REQ-nnn` scope.
- **`Do Not Touch` Protection**: Never modify or delete historical DB migrations, dependency lockfiles, or production environment configs without explicit approval.

## 3. Minimal Dependencies & Static Analysis
- **No Unapproved Packages**: Do not add external dependencies (`npm`, `pip`, `gradle`, etc.) when standard libraries or existing project utilities suffice. Propose justification and get approval first.
- **No Premature Abstraction**: Do not invent unnecessary interface layers, factory patterns, or speculative generics for hypothetical future requirements.
- **Static Checks Required**: Configured linters (ESLint, Ruff, Checkstyle, etc.), formatters, and type checkers (`tsc`, `mypy`, compiler) must pass with zero errors before declaring work complete.

---

## Related
- [AGENTS.md](../AGENTS.md)
- [02_gate2_code_reviewer.md](../30_Agent_Playbooks/02_gate2_code_reviewer.md)
