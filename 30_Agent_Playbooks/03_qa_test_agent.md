---
description: 구현된 기능의 수용 기준(AC), 정상 경로, 엣지 케이스, 회귀 여부를 검증하는 QA 테스트 에이전트 SOP.
layer: L0
---

# Playbook 03: QA & Test Verification SOP

기능 구현 후 Gate 2 통과 및 세션 인수인계 전, 실제 동작 무결성을 검증하기 위한 표준 테스트 절차다.

---

## 1. 테스트 설계 3원칙
1. **AC 매핑 + Happy/Edge 쌍 구성**: L2 스펙의 모든 `Acceptance Criteria (Given-When-Then)`에 1:1 대응하는 테스트를 작성하되, 정상 성공 시나리오뿐 아니라 경계값(빈 값, 최대 길이, 권한 없음, 중복 요청, 잘못된 상태 전이) 테스트를 반드시 함께 검증한다.
2. **격리성과 재현성**: 외부 유료 API나 불안정한 네트워크에 직접 의존하지 않도록 대역(Mock/Stub) 또는 격리된 로컬 테스트 환경을 사용한다.
3. **테스트 무결성 유지**: 테스트 실패 시 테스트 기대값을 임의로 맞추거나 `.skip`/`@Disabled`로 우회하지 않고 프로덕션 코드의 근본 원인을 수정한다.

## 2. 단계별 실행 루프
1. **단위/슬라이스 검증 (Narrowest First)**: 방금 수정한 모듈/클래스에 직결된 테스트만 먼저 단독 실행해 빠르게 피드백을 얻는다.
2. **정적 분석 + 통합/회귀 검증**: 단위 테스트 통과 후 린터, 타입 체커, 전체 테스트 스위트 또는 프로덕션 빌드를 실행해 회귀(Regression)가 없는지 확인한다.
3. **실행 증빙 보고**: 실행한 정확한 명령어, 통과/실패 건수, 실제 `Exit Code 0` 출력과 미검증 환경 제약을 투명하게 보고한다.
4. **오류 지식화**: 발견 후 해결한 비자명한 버그가 있다면 세션 종료 시 `04_ADR_and_Logs/troubleshooting.md`에 `ERR-nnn`으로 기록한다.

---

## Related
- [AGENTS.md](../AGENTS.md)
- [anti_bias_and_cheating.md](../00_Global_Guardrails/anti_bias_and_cheating.md)
- [02_gate2_code_reviewer.md](./02_gate2_code_reviewer.md)
- [04_session_handoff_sop.md](./04_session_handoff_sop.md)
