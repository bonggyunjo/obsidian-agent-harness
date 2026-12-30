---
description: Cross-project reusable engineering notes index, lookup triggers, and promotion criteria.
layer: L0
---

# Knowledge Base MOC (Shared Battle-Tested Notes)

This directory is not a textbook or official-doc dump. It stores only **battle-tested technical principles promoted from real `ERR-nnn` bugs or `DEC-nnn` decisions** that remain reusable across multiple projects.

---

## Lookup Triggers (When to Read)
- **Before Design (Pre-Gate 1)**: Scan the index table below before designing architecture, transactions, caching, auth, or AI pipelines.
- **During Debugging**: Consult this index first when encountering non-trivial framework, DB, or infrastructure issues.

---

## Promotion Criteria
1. **Zero Textbook Fluff**: Never write basic syntax or conventions LLMs already know.
2. **Real Pitfalls Only**: Promote high-leverage gotchas (ORM flushing, transaction boundaries, concurrency bugs, perf bottlenecks) using [knowledge_note_template.md](../90_Templates/knowledge_note_template.md).
3. **Sanitized & General**: Strip project-specific business secrets, hosts, and keys before promoting.

---

## Promoted Notes Index

| Category | Note Link | Read Trigger (When to Open) |
| :--- | :--- | :--- |
| *(No promoted notes yet)* | — | Add 1 row whenever an `ERR-nnn`/`DEC-nnn` is promoted |

### Suggested Subfolders (Create as Needed)
- `Backend/` — Transactions, ORM persistence, authZ, async patterns
- `Frontend/` — State management, rendering performance, design systems
- `Data_Infra/` — DB indexing, cache coherence, containers & networking
- `AI_Engineering/` — Prompting, RAG pipelines, external LLM fault isolation

---

## Related
- [AGENTS.md](../AGENTS.md)
- [04_session_handoff_sop.md](../30_Agent_Playbooks/04_session_handoff_sop.md)
- [knowledge_note_template.md](../90_Templates/knowledge_note_template.md)
