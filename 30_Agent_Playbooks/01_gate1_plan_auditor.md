---
description: 코드 작성 전 구현 계획(03_Plans/plan_*.md)을 독립 Read-Only 블라인드 컨텍스트로 심사하는 Gate 1 감사 체크리스트.
layer: L0
---

# Playbook 01: Gate 1 — Plan Auditor Checklist (Read-Only Blind Audit)

> **권한 및 격리 원칙**:
> 1. 감사 에이전트는 소스 코드와 문서를 수정하지 않는다(`Read-Only`).
> 2. **블라인드 감사(Blind Input)**: 확증·앵커링 편향을 차단하기 위해 **반드시 계획을 작성한 세션과 분리된 서브에이전트 또는 새 세션**에서 실행하며, 작성자의 장황한 설득 대화 로그 대신 오직 **`L1 핵심 규칙` + `대상 L2 스펙(REQ/AC)` + `L3 인덱스` + `03_Plans/plan_*.md`**만 입력으로 받는다.

---

## 1. 컨텍스트 및 정합성 체크
- [ ] 대상 프로젝트의 `active_context.md`, 관련 `L1`(`01_Core_Rules/`), `L2`(`02_Specs_and_Skills/`)와 `20_Knowledge_Base/` 인덱스를 확인했는가?
- [ ] 기존 의사결정(`DEC-nnn`)이나 과거 트러블슈팅 재발 방지책(`ERR-nnn`)과 충돌하는 설계가 없는가?
- [ ] 모호한 요구사항을 임의로 추측해 가정하지 않았으며, `Non-Goals`와 검증 가능한 `Acceptance Criteria`가 명확한가?

## 2. 아키텍처 · 보안 · 확증 편향 체크
- [ ] 주요 기술/구조 선택 시 허수아비 대안이 아닌 **현실적 대안 2개 이상**의 트레이드오프를 공정하게 비교했는가?
- [ ] **Pre-Mortem(실패 시나리오)**: 트래픽 증가·예외·경합 상황에서 이 설계가 가장 먼저 깨질 지점 2가지와 방어책이 구체적인가?
- [ ] 과도한 추상화(Over-engineering)나 승인되지 않은 외부 패키지 추가가 포함되지 않았는가?
- [ ] 인증·인가 검증이 클라이언트 입력값에 의존하지 않고, DB 트랜잭션 내부에 외부 네트워크/LLM 동기 호출이 묶여 있지 않은가?
- [ ] 대량 조회나 동시성 변경 지점에 페이징·인덱스·경합 방어(Unique 제약/락 등)가 고려되었는가?

## 3. 작업 범위 및 검증 계획 체크
- [ ] 단일 파일 300줄 상한을 넘지 않도록 책임 단위로 모듈 역할이 적절히 나뉘어 있는가? (무의미한 파일 쪼개기 여부 포함)
- [ ] `Do Not Touch` 구역(기존 마이그레이션, 잠금 파일, `.env` 등)을 침범하지 않는가?
- [ ] 변경 부위를 가장 빠르게 검증할 **Narrowest 테스트 및 린트/타입체크 명령어**가 명시되어 있는가?

---

## 4. 판정 기준 및 에스컬레이션 (Severity & Circuit Breaker)
- **`BLOCKER`**: 보안·데이터 손실·스펙 누락·가드레일 정면 위반 → **즉시 `REJECT`**
- **`MAJOR`**: 설계 허점·동시성/성능 리스크·대안 비교 부실 → **보완 후 재심사 (`REJECT`)**
- **`NIT`**: 사소한 표현/취향 개선 제안 → **`PASS` 허용 (참고 의견으로만 기재)**
- **반려 핑퐁 상한 (Circuit Breaker)**: 동일 계획서가 **2회 연속 `REJECT`**되면 에이전트가 임의로 재설계를 반복하지 않고 즉시 중단하여 **사용자에게 에스컬레이션**한다.

## 5. 필수 출력 포맷 (Audit Report Format)
```markdown
- **Verdict**: PASS | REJECT
- **Findings**:
  - `[BLOCKER|MAJOR|NIT]` `<문서/섹션>` — 위반 규칙 및 구체적 보완 요구사항
- **Unknowns / Residual Risks**: 감사자가 현재 정보만으로 확인하지 못한 잔여 리스크
```

---

## Related
- [AGENTS.md](../AGENTS.md)
- [anti_bias_and_cheating.md](../00_Global_Guardrails/anti_bias_and_cheating.md)
- [00b_spec_and_plan_authoring.md](./00b_spec_and_plan_authoring.md)
- [plan_template.md](../90_Templates/plan_template.md)
