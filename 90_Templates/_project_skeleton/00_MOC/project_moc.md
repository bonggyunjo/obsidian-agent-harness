---
description: 프로젝트 전체 문서 목차 및 에이전트 선택 열람 라우팅 지도.
layer: L0
status: active
updated: YYYY-MM-DD
---

# Project MOC — <Project Name>

## L0.5 현재 세션 상태 (세션 시작 시 필수 열람 + Git 대조)
- [active_context.md](../active_context.md)

## L1 핵심 아키텍처 및 규칙 (`01_Core_Rules/`)
- [system_architecture.md](../01_Core_Rules/system_architecture.md) — 레포 구성, 실행 환경, 레이어 경계
- [data_schema.md](../01_Core_Rules/data_schema.md) — 핵심 엔티티, ERD, 상태 전이 규칙
- [coding_standards.md](../01_Core_Rules/coding_standards.md) — 기술 스택별 에이전트 주의사항 및 검증 명령어

## L2 도메인 명세 및 구현 계획 (`02_Specs_and_Skills/`, `03_Plans/`)
- [feature_spec_sample.md](../02_Specs_and_Skills/feature_spec_sample.md) — 도메인별 요구사항(`REQ-nnn`) 및 Acceptance Criteria
- [plans_index.md](../03_Plans/plans_index.md) — 구현 계획서(`plan_<REQ-nnn>.md`) 목록 및 상태 관리

## L3 의사결정 및 트러블슈팅 로그 (`04_ADR_and_Logs/`)
- [decisions.md](../04_ADR_and_Logs/decisions.md) — 아키텍처 결정 이력 (`DEC-nnn`, 상단 인덱스 우선 조회)
- [troubleshooting.md](../04_ADR_and_Logs/troubleshooting.md) — 오류 원인 및 재발 방지 기록 (`ERR-nnn`, 상단 인덱스 우선 조회)

---

## Related
- [AGENTS.md](../../../AGENTS.md)
- [knowledge_moc.md](../../../20_Knowledge_Base/knowledge_moc.md)
