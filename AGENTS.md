---
description: 옵시디언 에이전트 하네스(Vault) 전역 문서 표준, 라우팅 규칙 및 안전 헌법 (SSOT).
layer: L0
related:
  - ./00_Global_Guardrails/code_hygiene_rules.md
  - ./00_Global_Guardrails/anti_bias_and_cheating.md
  - ./00_Global_Guardrails/security_and_cost.md
---

# AGENTS.md — Obsidian Agent Harness Standards

이 볼트는 소프트웨어 프로젝트의 설계·스펙·의사결정·트러블슈팅을 관리하고, AI 코딩 에이전트의 **컨텍스트 오염·확증 편향·비대화**를 통제하기 위한 단일 진실 공급원(SSOT)이다.

---

## 1. 핵심 작동 원칙 (Core Operating Principles)

1. **점진적 열람 (Progressive Disclosure)**:
   - 세션 시작 시 볼트 내 모든 `.md` 파일을 통째로 읽지 않는다.
   - 반드시 대상 프로젝트(`10_Projects/<project>/`)의 `activeContext.md`와 `00_MOC/project_moc.md`, 그리고 `00_Global_Guardrails/` 3종만 먼저 확인한 뒤 현재 작업에 필요한 L1/L2 문서만 선택 열람한다.
2. **프로젝트 범위 격리 (Scope Isolation)**:
   - 특정 프로젝트(`10_Projects/<project>/`) 작업 중에는 사용자의 명시적 지시 없이 다른 프로젝트 폴더를 열람하거나 수정하지 않는다.
   - 루트의 `README*`, `90_Templates/`, `i18n/` 폴더는 템플릿·안내용이므로 일반 개발 세션 중 열람하지 않는다.
3. **전역 가드레일 준수 (Mandatory Guardrails)**:
   - 코드 작성 전 [code_hygiene_rules.md](./00_Global_Guardrails/code_hygiene_rules.md), [anti_bias_and_cheating.md](./00_Global_Guardrails/anti_bias_and_cheating.md), [security_and_cost.md](./00_Global_Guardrails/security_and_cost.md)의 금기사항을 절대 위반하지 않는다.

---

## 2. 문서 계층 구조 (L0 ~ L3 Architecture)

| 계층 | 경로 | 역할 | 에이전트 열람 및 갱신 규칙 |
| :--- | :--- | :--- | :--- |
| **L0** | `AGENTS.md`, `00_Global_Guardrails/`, `00_MOC/` | 전역 가드레일 및 프로젝트 라우팅 지도 | 세션 시작 시 진입점으로 열람 |
| **L0.5** | `10_Projects/<project>/activeContext.md` | 현재 세션 단기 기억 (인수인계서) | 세션 시작 시 열람, 종료 시 **50줄 이내 덮어쓰기(Overwrite)** |
| **L1** | `10_Projects/<project>/01_Core_Rules/` | 아키텍처, 데이터 스키마, 스택 전용 규칙 | 구조 설계·변경 시 열람 |
| **L2** | `10_Projects/<project>/02_Specs_and_Skills/` | 도메인별 기능 요구사항 명세 (`REQ-nnn`) | 해당 도메인 구현·수정 시 선택 열람 및 동기화 |
| **L3** | `10_Projects/<project>/04_ADR_and_Logs/` | 의사결정(`DEC-nnn`) · 트러블슈팅(`ERR-nnn`) | 기술 선택·디버깅 시 조건부 열람 및 **누적(Append)** |

---

## 3. 문서 작성 5대 표준 (Authoring Standards)

1. **최소 YAML Frontmatter**: 모든 문서는 상단에 `description`(언제 읽어야 하는지 1줄 요약), `layer`, `related`(선택)만 간결하게 기재한다.
2. **표준 상대 경로 마크다운 링크**: 옵시디언·GitHub 웹 뷰어·에이전트 파일 도구의 완벽한 호환을 위해 `[[위키링크]]` 대신 `[문서명](./relative_path.md)` 형식을 사용한다.
3. **고유 추적 ID 부여**: 요구사항(`REQ-001`), 아키텍처 결정(`DEC-001`), 오류 기록(`ERR-001`)에 고유 ID를 붙여 에이전트가 전체 파일 로드 대신 `grep -n`으로 필요한 섹션만 발췌할 수 있게 한다.
4. **파일명 규칙**: 크로스 플랫폼 및 CLI 호환성을 위해 영문 `snake_case.md`로 통일한다 (공백·특수문자·이모지 금지).
5. **1파일 1주제 (Atomic Note)**: 하나의 파일에 하나의 도메인/주제만 담고 `# H1 -> ## H2 -> ### H3` 계층을 유지한다.
