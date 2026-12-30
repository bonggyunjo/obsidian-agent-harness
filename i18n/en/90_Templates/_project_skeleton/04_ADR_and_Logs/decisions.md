---
description: Append-only L3 architecture decision log (DEC-nnn) with top quick-lookup index table.
layer: L3
status: active
updated: YYYY-MM-DD
---

# Architecture Decision Records (ADR)

> **Lookup Rule**: Never load the entire file blindly—scan the **Quick Lookup Index** first and extract specific entries via `grep -n "DEC-nnn"`. Once entries exceed 25–30 items, move older finalized records into `archive/YYYY_decisions.md` while keeping the top index rows.

## Quick Lookup Index

| ID | Area / Keyword | Date | 1-Line Decision Summary |
| :--- | :--- | :--- | :--- |
| `DEC-001` | `<area>` | `YYYY-MM-DD` | `<sample: 1-line decision summary>` |

---

### DEC-001: <Decision Title>
- **Date**: YYYY-MM-DD
- **Context & Problem**:
- **Alternatives Evaluated (At least 2 realistic options, no strawmen)**:
  1. Option A: <Pros / Cons>
  2. Option B: <Pros / Cons>
- **Final Decision & Rationale**:
- **Impact Scope**:

---

## Related
- [project_moc.md](../00_MOC/project_moc.md)
