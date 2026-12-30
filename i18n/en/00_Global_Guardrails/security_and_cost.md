---
description: Security and cost guardrails covering secret hygiene, <REDACTED> vault masking, and paid-resource brakes.
layer: L0
---

# Security & Cost Guardrails

Non-negotiable safeguards across both code repositories and the Obsidian documentation vault to prevent leaks and runaway charges.

---

## 1. Secret & Auth Hygiene
- Never hardcode API keys, DB passwords, JWT secrets, or private keys in source code or Markdown docs. Isolate them in `.env` or a secret manager and leave only empty key names in `.env.example`.
- Never trust client-supplied `userId` or `role` fields from request headers/bodies for authZ; always derive identity from the server-verified session/token principal.

## 2. Mandatory `<REDACTED>` Masking in Vault Docs
- Always assume this vault may be hosted as a public repository.
- When logging troubleshooting (`ERR-nnn`), decisions (`DEC-nnn`), or stack traces, replace **real passwords, raw tokens, API keys, private IPs/domains, and PII with `<REDACTED>` or placeholders (`<DB_HOST>`)**.
- Run `scripts/validate_harness.ps1` (Windows) or `scripts/validate_harness.sh` (macOS/Linux) before committing vault updates to catch leaked secret patterns automatically.

## 3. Cost & Infrastructure Safety Brakes
- Never autonomously run bulk paid API loops (LLM, embedding, SMS, payment), unbounded retries, cloud resource provisioning, or live payment tests without halting for explicit user approval.
- Never execute synchronous external network or LLM API calls inside core DB transactions where connection pools can be exhausted.

---

## Related
- [AGENTS.md](../AGENTS.md)
- [02_gate2_code_reviewer.md](../30_Agent_Playbooks/02_gate2_code_reviewer.md)
- [04_session_handoff_sop.md](../30_Agent_Playbooks/04_session_handoff_sop.md)
