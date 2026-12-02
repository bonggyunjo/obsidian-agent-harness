---
description: Language-agnostic rules preventing God files, scope creep, and unauthorized dependencies.
layer: L0
related:
  - ../AGENTS.md
---

# Code Hygiene & Anti-Bloat Rules

Mandatory constraints preventing AI agents from generating monolithic files or modifying unrelated code.

---

## 1. File & Function Size Limits
- **300-Line File Cap**: If a source file approaches **300 lines**, split it by responsibility into cohesive modules, classes, or components (excluding generated files and test fixtures).
- **50-Line Function Cap**: Avoid deep nesting (depth >= 3); prefer early returns and focused helper functions.

## 2. Strict Scope Discipline
- **No Drive-By Refactoring**: Do not reformat, rename, or restructure surrounding files outside the active `plan.md` or `REQ-nnn` scope.
- **`Do Not Touch` Protection**: Never modify historical DB migrations, lockfiles, or production environment configs without explicit approval.

## 3. Minimal Dependencies & Abstractions
- **No Unapproved Packages**: Do not add external packages (`npm`, `pip`, `gradle`, `cargo`, etc.) when standard libraries or existing project utilities suffice. Propose and get approval first if required.
- **No Premature Abstraction**: Do not introduce speculative interfaces, factories, or generic layers for hypothetical future requirements.
