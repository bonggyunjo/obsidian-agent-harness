---
description: Secret protection, mandatory <REDACTED> masking in vault logs, and billing/cloud safety brakes.
layer: L0
related:
  - ../AGENTS.md
---

# Security & Cost Guardrails

Mandatory safety rules protecting both code repositories and public/shared documentation vaults.

---

## 1. Secret & Auth Hygiene
- Never hardcode API keys, DB passwords, JWT secrets, or private keys in source code or Markdown notes. Use `.env` / secret managers and keep only empty keys in `.env.example`.
- Never trust client-supplied `userId` or `role` fields in headers or request bodies; always resolve identity from verified server-side auth principals.

## 2. Mandatory `<REDACTED>` Masking in Vault Docs
- Assume this vault may be published as a **Public** GitHub repository.
- When recording troubleshooting logs (`ERR-nnn`), ADRs (`DEC-nnn`), or benchmarks, **replace all real passwords, raw tokens, API keys, private internal IPs/hosts, and PII with `<REDACTED>` or placeholders (`<DB_HOST>`)**.

## 3. Cost & Infrastructure Brake
- Immediately pause and ask for explicit user approval before running bulk paid API scripts (LLMs, embeddings, SMS), retry loops, paid cloud provisioning, or live payment gateway calls.
- Never place synchronous external network/LLM API calls inside core DB transactions.
