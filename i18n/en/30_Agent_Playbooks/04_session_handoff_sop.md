---
description: Mandatory 4-step end-of-session protocol syncing specs, appending logs, and overwriting 50-line activeContext.md before token reset.
layer: L0
related:
  - ../AGENTS.md
  - ../00_Global_Guardrails/security_and_cost.md
---

# Playbook 04: Session Handoff SOP (Context Reset Loop)

Before resetting context (opening a fresh agent session) after completing a feature or milestone, execute these 4 steps in order.

---

## 4-Step Handoff Protocol

1. **Sync L2 Specs (`02_Specs_and_Skills/`)**:
   - Update `*_spec.md` with any API signatures, status codes, or domain rules refined during implementation.
2. **Append L3 Long-Term Logs (`04_ADR_and_Logs/` — Append)**:
   - Append architectural choices as `DEC-nnn` in `decisions.md`.
   - Append non-trivial bug root causes as `ERR-nnn` in `troubleshooting.md` (**mask secrets/tokens/private IPs as `<REDACTED>`**).
3. **Promote Reusable Lessons (`20_Knowledge_Base/` — Optional)**:
   - Generalize cross-project technical insights from `ERR-nnn` into `20_Knowledge_Base/`.
4. **Overwrite L0.5 `activeContext.md` (`Overwrite`, Strictly <= 50 Lines)**:
   - Clear stale history and overwrite with **Current Milestone / Just Completed / Next Actions / Active Notes (`DEC`/`ERR` refs)** in **50 lines or fewer**.
   - Start the next session with a clean context window by reading `activeContext.md`.
