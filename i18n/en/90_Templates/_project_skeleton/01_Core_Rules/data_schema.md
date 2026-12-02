---
description: L1 document defining core database tables/collections, constraints, and state transitions.
layer: L1
related:
  - ./system_architecture.md
---

# Data Schema & Domain Model

## 1. Entity Relationship Diagram (ERD)
```mermaid
erDiagram
    USER ||--o{ SAMPLE_ITEM : owns
```

## 2. Key Constraints & Concurrency Rules
- Document composite unique indexes, foreign key policies, soft-delete conventions, and locking rules.
