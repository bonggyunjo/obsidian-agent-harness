---
description: 옵시디언 에이전트 하네스(Vault) 전역 문서 표준, 라우팅 지도 및 안전 헌법 (SSOT).
layer: L0
---

# AGENTS.md — Obsidian Agent Harness Standards

이 볼트는 소프트웨어 프로젝트의 기획·설계·스펙·의사결정·트러블슈팅을 관리하고, AI 코딩 에이전트의 **컨텍스트 오염·확증 편향·코드 비대화·세션 기억 상실**을 통제하기 위한 단일 진실 공급원(SSOT)이다.

---

## 1. 핵심 작동 원칙 (Core Operating Principles)

1. **점진적 열람 (Progressive Disclosure)**:
   - 세션 시작 시 볼트 내 모든 `.md` 파일을 통째로 읽지 않는다.
   - 반드시 대상 프로젝트(`10_Projects/<project>/`)의 `active_context.md`, `00_MOC/project_moc.md`, 그리고 아래 전역 가드레일 3종만 먼저 확인한 뒤 현재 작업에 필요한 L1/L2 문서만 선택 열람한다.
2. **세션 재개 시 Git 정합성 대조 (Cold-Start Verification)**:
   - 새 세션 시작 직후 대상 코드 레포에서 `git status`, `git log -n 3`, `git diff --stat`을 실행해 `active_context.md`에 기록된 `git_branch`·`last_commit`·`phase`와 실제 코드 상태를 대조한다.
   - 문서와 실제 워킹트리 사이에 불일치(미커밋 변경, 사람의 수동 수정 등)가 발견되면 임의로 덮어쓰지 말고 사용자에게 먼저 확인한다.
3. **프로젝트 범위 격리 (Scope Isolation)**:
   - 특정 프로젝트(`10_Projects/<project>/`) 작업 중에는 사용자의 명시적 지시 없이 다른 프로젝트 폴더를 열람하거나 수정하지 않는다.
   - 일반 개발 세션 중 `README*`, `90_Templates/`, `i18n/`, `scripts/`(검증 스크립트 실행 제외) 폴더는 불필요하게 탐색하지 않는다.
4. **지식 베이스 조회 트리거 (Knowledge Base Lookup)**:
   - 신규 아키텍처 설계(Gate 1 전) 또는 비자명한 프레임워크·DB·인프라 오류에 부딪혔을 때는 [knowledge_moc.md](./20_Knowledge_Base/knowledge_moc.md)의 인덱스를 먼저 확인해 검증된 해법이 있는지 조회한다.

---

## 2. 전역 라우팅 지도 (Vault Routing Map)

### L0 전역 가드레일 (필수 준수)
- [code_hygiene_rules.md](./00_Global_Guardrails/code_hygiene_rules.md) — 파일 300줄/함수 50줄 상한, 예외 기준, 린트/타입체크, 범위 엄수
- [anti_bias_and_cheating.md](./00_Global_Guardrails/anti_bias_and_cheating.md) — 모호성 질문, 블라인드 감사, Pre-Mortem, 테스트 조작 절대 금지
- [security_and_cost.md](./00_Global_Guardrails/security_and_cost.md) — 시크릿 보호, `<REDACTED>` 마스킹, 과금·외부 API 안전 브레이크

### 공통 지식 베이스 & 실행 플레이북
- [knowledge_moc.md](./20_Knowledge_Base/knowledge_moc.md) — 프로젝트 간 재사용 실전 오답노트 인덱스 및 승격 기준
- [00_project_bootstrap.md](./30_Agent_Playbooks/00_project_bootstrap.md) — 신규 프로젝트 스켈레톤 세팅 및 스택 스캔
- [00b_spec_and_plan_authoring.md](./30_Agent_Playbooks/00b_spec_and_plan_authoring.md) — 초기 기획 → L1/L2 스펙(`REQ-nnn`) → `03_Plans/plan_*.md` 작성 절차
- [01_gate1_plan_auditor.md](./30_Agent_Playbooks/01_gate1_plan_auditor.md) — 구현 전 설계 감사 (Read-Only 블라인드 리뷰, `PASS/REJECT`)
- [02_gate2_code_reviewer.md](./30_Agent_Playbooks/02_gate2_code_reviewer.md) — 구현 후 `git diff` vs `REQ-nnn` 코드 리뷰 (Read-Only, `PASS/REJECT`)
- [03_qa_test_agent.md](./30_Agent_Playbooks/03_qa_test_agent.md) — Acceptance Criteria 기반 정상/엣지 케이스 및 회귀 검증
- [04_session_handoff_sop.md](./30_Agent_Playbooks/04_session_handoff_sop.md) — 중도 체크포인트, 세션 종료 4단계 동기화 및 Cold-Start 복구

---

## 3. 문서 계층 구조 (L0 ~ L3 Architecture)

| 계층 | 경로 | 역할 | 에이전트 열람 및 갱신 규칙 |
| :--- | :--- | :--- | :--- |
| **L0** | `AGENTS.md`, `00_Global_Guardrails/`, `00_MOC/` | 전역 가드레일 및 라우팅 지도 | 세션 시작 시 진입점으로 열람 |
| **L0.5** | `10_Projects/<project>/active_context.md` | 현재 세션 단기 기억 (인수인계서) | 시작 시 열람+Git 대조, 중도 체크포인트 및 종료 시 **50줄 이내 덮어쓰기** |
| **L1** | `10_Projects/<project>/01_Core_Rules/` | 아키텍처, 데이터 스키마, 스택 함정 | 구조 설계·변경 시 열람 |
| **L2** | `10_Projects/<project>/02_Specs_and_Skills/`, `03_Plans/` | 도메인 명세(`REQ-nnn` + AC) 및 구현 계획서 | 해당 도메인 구현·수정 시 선택 열람 및 동기화 |
| **L3** | `10_Projects/<project>/04_ADR_and_Logs/` | 의사결정(`DEC-nnn`) · 트러블슈팅(`ERR-nnn`) | 상단 인덱스 먼저 확인 후 `grep -n` 발췌 및 **누적(Append)** |

---

## 4. 문서 작성 5대 표준 (Authoring Standards)

1. **최소 YAML Frontmatter**: 모든 문서는 상단에 `description`(언제 읽어야 하는지 1줄 요약)과 `layer`를 필수 기재하고, 프로젝트 문서/스펙/플랜은 `status`, `updated`를 선택 기재한다.
2. **표준 상대 경로 마크다운 링크 (본문 연결 원칙)**: 옵시디언 그래프 뷰·GitHub 웹 뷰어·에이전트 도구 3곳 모두에서 링크가 살아있도록 `[[위키링크]]` 대신 `[문서명](./relative_path.md)`를 사용한다. 옵시디언은 YAML Frontmatter의 일반 경로 문자열을 그래프 엣지로 인식하지 않으므로, 문서 간 연결은 반드시 **본문 또는 하단 `## Related` 섹션**에 표준 마크다운 링크로 기재한다.
3. **고유 추적 ID 및 상단 인덱스**: 요구사항(`REQ-001`), 의사결정(`DEC-001`), 오류 기록(`ERR-001`)에 고유 ID를 부여하고, L3 누적 문서 상단에 1줄 요약 인덱스 테이블을 유지해 에이전트가 전체 파일 로드 없이 `grep -n`으로 발췌할 수 있게 한다.
4. **파일명 규칙**: 크로스 플랫폼 및 CLI 호환성을 위해 예외(`AGENTS.md`, `README*.md`, `LICENSE`)를 제외한 모든 문서는 영문 `snake_case.md`로 통일한다 (공백·특수문자·이모지·camelCase 금지).
5. **1파일 1주제 (Atomic Note)**: 하나의 파일에 하나의 도메인/주제만 담고 `# H1 -> ## H2 -> ### H3` 계층을 유지한다.
