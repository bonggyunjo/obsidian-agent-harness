---
description: REQ-XXX 구현 전 대안 비교, Pre-Mortem 실패 시나리오, 변경 파일 범위 및 검증 계획을 정의하는 계획서 양식.
layer: L2
status: draft
req_id: REQ-XXX
updated: YYYY-MM-DD
---

# Implementation Plan — <REQ-XXX 작업명>

## 1. 목표, 범위 및 선행 맥락
- **대상 스펙**: `REQ-XXX` (해당 `02_Specs_and_Skills/*.md` 링크)
- **Non-Goals (이번 작업에서 하지 않을 것)**: <범위 이탈 방지를 위해 명시>
- **참조한 L1/L3 및 Knowledge Base**: (`DEC-XXX`, `ERR-XXX`, `20_Knowledge_Base/` 충돌 여부 확인)

## 2. 대안 비교 및 트레이드오프 (허수아비 대안 금지)
| 대안 | 장점 | 단점 / 리스크 | 채택 여부 |
| :--- | :--- | :--- | :--- |
| **Option A** | | | 채택 |
| **Option B** | | | 보류 |

- **최종 채택 근거**: <현재 프로젝트 규모와 제약 기준 선택 이유>

## 3. Pre-Mortem (예상 실패 시나리오 2가지 및 방어책)
1. **실패 시나리오 1**: <트래픽 증가·동시성·예외 입력 시 깨질 지점> → **방어책**: <구체적 방어 로직>
2. **실패 시나리오 2**: <외부 의존성 장애·상태 불일치 등> → **방어책**: <구체적 방어 로직>

## 4. 변경 예정 파일 목록 (단일 파일 300줄 상한 준수)
- `[CREATE/MODIFY]` `path/to/file` — 변경 요약 및 책임 경계

## 5. 검증 계획 (Narrowest First)
- **단위/슬라이스 테스트**: `<명령어>`
- **정적 분석 (린트/타입체크)**: `<명령어>`
- **검증할 AC 및 엣지 케이스**: <Given-When-Then 대응 목록>

---

## Related
- [00b_spec_and_plan_authoring.md](../30_Agent_Playbooks/00b_spec_and_plan_authoring.md)
- [01_gate1_plan_auditor.md](../30_Agent_Playbooks/01_gate1_plan_auditor.md)
