---
description: L1 document defining core database tables/collections, relational constraints, and state transitions.
layer: L1
status: draft
updated: YYYY-MM-DD
---

# Data Schema & Domain Model

## 1. Entity Relationship Diagram (ERD)
```mermaid
erDiagram
    USER ||--o{ SAMPLE_ITEM : owns
```

## 2. Key Tables & Constraints Summary
- Document composite unique indexes, foreign key cascades, soft-delete (`deleted_at`) policies, and optimistic/pessimistic locking targets.

---

## Related
- [project_moc.md](../00_MOC/project_moc.md)
- [system_architecture.md](./system_architecture.md)
