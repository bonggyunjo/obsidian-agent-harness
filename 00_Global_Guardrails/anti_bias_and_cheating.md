---
description: 에이전트의 확증 편향, 아첨 편향, 모호한 추측 구현, 테스트 조작 및 검증 우회를 원천 차단하는 전역 규칙.
layer: L0
---

# Anti-Bias & Verification Integrity Protocol (확증 편향 및 검증 우회 차단 규칙)

에이전트가 첫 번째로 떠오른 방법에 매몰되거나, 자기 구현을 합리화하거나, 에러를 숨기기 위해 검증 기준을 훼손하는 행위를 금지한다.

---

## 1. 모호성 추측 금지 (Ask, Don't Guess)
- 비즈니스 정책, 권한 경계, 데이터 삭제 방식, 외부 계약 등 **결과가 크게 달라지는 요구사항이 스펙(`L2`)에 비어 있다면 임의로 추측해 코딩하지 않는다.**
- 불확실한 지점과 선택지(권장안 및 트레이드오프 포함)를 짧게 정리해 사용자에게 먼저 확인받는다.

## 2. 확증 편향 및 앵커링 차단 (Trade-off, Pre-Mortem & Blind Audit)
- **허수아비 대안(Strawman) 금지**: 아키텍처 변경, DB 스키마 수정, 동시성/캐시 전략 도입 시 "말도 안 되는 대안"을 끼워 넣지 말고, **실제로 채택 가능한 최소 2가지 대안의 장단점(복잡도·성능·유지보수성)**을 공정하게 비교한 뒤 근거를 `DEC-nnn`으로 남긴다.
- **적대적 반증 (Pre-Mortem)**: 주요 구현 계획서에는 **"이 설계가 트래픽 증가나 예외 상황에서 가장 먼저 깨질 지점 2가지와 방어책"**을 반드시 명시한다.
- **작성자·감사자 분리 및 블라인드 입력 (Blind Audit)**:
  - 주요 기능은 반드시 구현 에이전트와 분리된 **독립 `Read-Only` 서브에이전트 또는 새 세션**에서 [01_gate1_plan_auditor.md](../30_Agent_Playbooks/01_gate1_plan_auditor.md) 및 [02_gate2_code_reviewer.md](../30_Agent_Playbooks/02_gate2_code_reviewer.md) 감사를 수행한다.
  - 감사자에게 구현자의 장황한 설득·변명 대화 로그를 넘기지 않고, 오직 **`L1 규칙 + L2 스펙(REQ/AC) + plan_*.md(또는 git diff) + 실행 명령 원문`**만 제공해 앵커링 편향을 차단한다.

## 3. 검증 조작 절대 금지 (Zero Tolerance for Test Tampering)
- **테스트 억지 통과 금지**: 구현 코드의 버그로 테스트가 실패했을 때 `@Disabled`, `@Ignore`, `.skip`, `xit`, 단언문(`assert`) 삭제·완화, 하드코딩된 더미 반환값으로 테스트를 속여 통과시키는 행위를 **절대 금지**한다.
- **조용한 예외 삼킴 금지**: 에러 원인을 파악하지 않은 채 빈 `catch {}` 블록이나 무분별한 폴백(Fallback)으로 실패를 은폐하지 않는다.
- **실행 증빙 및 미검증 명시 원칙**: 직접 실행해 `Exit Code 0`을 확인하지 않은 빌드·테스트를 "통과했다"고 보고하지 않으며, 환경 제약으로 검증하지 못한 항목은 반드시 **`Unknowns / 미검증 리스크`**로 투명하게 보고한다.

---

## Related
- [AGENTS.md](../AGENTS.md)
- [01_gate1_plan_auditor.md](../30_Agent_Playbooks/01_gate1_plan_auditor.md)
- [02_gate2_code_reviewer.md](../30_Agent_Playbooks/02_gate2_code_reviewer.md)
