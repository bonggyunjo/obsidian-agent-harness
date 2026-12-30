---
description: 초기 아이디어·요구사항을 모호성 없이 L1 아키텍처, L2 도메인 스펙(REQ/AC), 구현 계획서(03_Plans/plan_*.md)로 구조화하는 기획·설계 SOP.
layer: L0
---

# Playbook 00b: Spec & Plan Authoring SOP (초기 기획 · 스펙 · 구현 계획 작성)

코드를 한 줄이라도 작성하기 전, 추상적인 아이디어나 기능 요청을 **검증 가능한 명세(`REQ-nnn` + Acceptance Criteria)와 편향 없는 구현 계획서(`03_Plans/plan_<REQ-nnn>.md`)**로 구체화하는 단계다.

---

## 수행 절차

1. **선행 맥락 확인 (Minimal Load)**:
   - 대상 프로젝트의 `active_context.md`, `00_MOC/project_moc.md`, 관련 `01_Core_Rules/`(L1), `04_ADR_and_Logs/` 상단 인덱스(L3), 그리고 공통 오답노트 [knowledge_moc.md](../20_Knowledge_Base/knowledge_moc.md) 인덱스를 확인한다.
2. **모호성 인터뷰 (Ask, Don't Guess)**:
   - 권한 경계, 에러 정책, 데이터 정합성/삭제 방식, 성능·비용 한계 등 구현 결과가 크게 갈리는 빈틈을 먼저 식별한다.
   - 임의로 추측하지 말고 **핵심 질문 + 권장 선택지(트레이드오프 포함)**를 정리해 사용자 확답을 받는다.
3. **L1 & L2 명세 확정**:
   - 구조·DB 변경이 수반되면 `01_Core_Rules/system_architecture.md`, `data_schema.md`를 먼저 갱신한다.
   - `02_Specs_and_Skills/<domain>_spec.md`에 요구사항(`REQ-nnn`), **범위 외(`Non-Goals`)**, 그리고 테스트 가능한 **수용 기준(`Acceptance Criteria: Given / When / Then`)**을 작성한다.
4. **구현 계획서 작성 (`03_Plans/plan_<REQ-nnn>.md`)**:
   - [plan_template.md](../90_Templates/plan_template.md) 양식을 복사해 `10_Projects/<project>/03_Plans/plan_<REQ-nnn>.md`에 작성한다.
   - 최소 **2가지 현실적 대안 비교(허수아비 대안 금지)**, **Pre-Mortem(가장 먼저 깨질 실패 시나리오 2가지)**, 300줄 상한을 지키는 파일 변경 목록, Narrowest 테스트 명령어를 반드시 기입한다.
5. **Gate 1 블라인드 감사 요청**:
   - 구현으로 직행하지 않고, 작성된 계획서를 **별도 Read-Only 감사 세션/서브에이전트**에 넘겨 [01_gate1_plan_auditor.md](./01_gate1_plan_auditor.md) 심사를 받는다.

---

## Related
- [AGENTS.md](../AGENTS.md)
- [00_project_bootstrap.md](./00_project_bootstrap.md)
- [01_gate1_plan_auditor.md](./01_gate1_plan_auditor.md)
- [plan_template.md](../90_Templates/plan_template.md)
- [knowledge_moc.md](../20_Knowledge_Base/knowledge_moc.md)
