---
description: 프로젝트 구현 계획서(plan_<REQ-nnn>.md) 저장 위치, 수명주기 및 활성 계획 목차.
layer: L2
status: active
updated: YYYY-MM-DD
---

# Implementation Plans Index (`03_Plans/`)

모든 기능 구현 계획서는 코드 레포 루트가 아니라 **이 폴더(`03_Plans/`)** 아래에 [plan_template.md](../../../90_Templates/plan_template.md) 양식으로 `plan_<req_id>_<short_slug>.md` 형태로 저장한다.

## 계획서 수명주기 (Lifecycle)
- `draft` → Gate 1 심사 대기
- `approved` → Gate 1 `PASS`, 구현 진행 중
- `implemented` → Gate 2 & QA `PASS`, L2 스펙 동기화 완료
- `archived` → 완료 후 10건 이상 누적 시 `archive/` 하위 폴더로 이동

## 계획서 목록

| Plan 파일 | 대상 REQ | 상태 (`status`) | 최종 갱신 |
| :--- | :--- | :--- | :--- |
| *(아직 작성된 계획서 없음)* | — | — | — |

---

## Related
- [project_moc.md](../00_MOC/project_moc.md)
- [plan_template.md](../../../90_Templates/plan_template.md)
- [01_gate1_plan_auditor.md](../../../30_Agent_Playbooks/01_gate1_plan_auditor.md)
