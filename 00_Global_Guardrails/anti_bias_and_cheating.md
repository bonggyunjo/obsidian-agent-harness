---
description: 에이전트의 확증 편향, 모호한 추측 구현, 테스트 조작 및 검증 우회를 원천 차단하는 전역 규칙.
layer: L0
related:
  - ../AGENTS.md
  - ../30_Agent_Playbooks/01_gate1_plan_auditor.md
---

# Anti-Bias & Verification Integrity Protocol (확증 편향 및 검증 우회 차단 규칙)

에이전트가 첫 번째로 떠오른 방법에 매몰되거나, 에러를 숨기기 위해 검증 기준을 훼손하는 행위를 금지한다.

---

## 1. 모호성 추측 금지 (Ask, Don't Guess)
- 비즈니스 정책, 권한 경계, 데이터 삭제 방식 등 **결과가 크게 달라지는 요구사항이 스펙(`L2`)에 비어 있다면 임의로 추측해 코딩하지 않는다.**
- 불확실한 지점과 선택지(권장안 포함)를 짧게 정리해 사용자에게 먼저 확인받는다.

## 2. 확증 편향 방지 (Trade-off Verification)
- 아키텍처 변경, DB 스키마 수정, 동시성/캐시 전략 도입 등 주요 의사결정을 내릴 때는 한 가지 방법만 옳다고 단정하지 않는다.
- 최소 **2가지 대안의 장단점(구현 복잡도·성능·유지보수성)**과 현재 프로젝트 규모에서 발생할 수 있는 실패 시나리오를 비교한 뒤 선택 근거를 `DEC-nnn`으로 남긴다.
- 구현 에이전트가 스스로 설계·리뷰를 모두 정당화하지 않도록 주요 기능은 반드시 [01_gate1_plan_auditor.md](../30_Agent_Playbooks/01_gate1_plan_auditor.md) 및 [02_gate2_code_reviewer.md](../30_Agent_Playbooks/02_gate2_code_reviewer.md)의 `Read-Only` 감사를 거친다.

## 3. 검증 조작 절대 금지 (Zero Tolerance for Test Tampering)
- **테스트 억지 통과 금지**: 구현 코드의 버그로 테스트가 실패했을 때 `@Disabled`, `.skip`, 단언문(`assert`) 삭제·완화, 하드코딩된 더미 반환값으로 테스트를 속여 통과시키는 행위를 **절대 금지**한다.
- **조용한 예외 삼킴 금지**: 에러 원인을 파악하지 않은 채 빈 `catch {}` 블록이나 무분별한 폴백(Fallback)으로 실패를 은폐하지 않는다.
- **실행 증빙 원칙**: 직접 실행해 `Exit Code 0`을 확인하지 않은 빌드·테스트를 "통과했다"고 보고하지 않는다.
