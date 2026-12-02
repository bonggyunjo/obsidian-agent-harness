---
description: Index and promotion criteria for reusable, battle-tested engineering notes across projects.
layer: L0
related:
  - ../AGENTS.md
---

# Knowledge Base MOC (Reusable Engineering Notes)

This directory is **not** a textbook of basic language syntax. It stores **battle-tested technical lessons promoted from real project `ERR-nnn` or `DEC-nnn` logs** that remain valuable across future projects.

---

## Promotion Criteria
1. **No Generic Naming/Syntax Guides**: Skip basic conventions that LLMs already know natively.
2. **Real-World Gotchas Only**: Capture framework internals, ORM/transaction traps, concurrency edge cases, and architectural patterns using [knowledge_note_template.md](../90_Templates/knowledge_note_template.md).
3. **Sanitized & Generalized**: Strip project-specific secrets, private hosts (`<REDACTED>`), and proprietary domain details before promoting.

---

## Suggested Categories (Create on demand)
- `Backend/` — Transactions, ORM persistence, auth principals, async boundaries
- `Frontend/` — State synchronization, rendering performance, UI patterns
- `Data_Infra/` — Indexing, cache invalidation, container networking
- `AI_Engineering/` — Context management, RAG pipelines, LLM fault isolation
