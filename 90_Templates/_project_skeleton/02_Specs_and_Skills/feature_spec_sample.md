---
description: 특정 도메인 기능의 요구사항(REQ-nnn), 수용 기준(AC), 범위 외(Non-Goals), 예외 조건을 정의하는 L2 명세 샘플.
layer: L2
status: draft
updated: YYYY-MM-DD
---

# Feature Spec — <Domain Name>

## 1. 범위 및 Non-Goals
- **포함 범위 (In-Scope)**: <이 도메인에서 구현할 핵심 책임>
- **범위 외 (Non-Goals)**: <이번 단계에서 의도적으로 제외하는 기능 — 범위 이탈 방지>

## 2. 요구사항 목록 (`REQ-nnn`) 및 수용 기준 (Acceptance Criteria)

### REQ-001: <핵심 기능 제목>
- **설명**: <기능 동작 요약>
- **Acceptance Criteria (Given / When / Then)**:
  - **AC-1 (정상)**: `Given` <사전 조건> / `When` <사용자·시스템 동작> / `Then` <검증 가능한 기대 결과>
  - **AC-2 (예외)**: `Given` <권한 없음·유효성 오류> / `When` <요청> / `Then` <명확한 에러 코드 및 상태 보존>

## 3. 인터페이스 / API 규격
- 엔드포인트, 요청/응답 스키마, 상태 코드 또는 UI 상태 흐름을 간결하게 기술한다.

## 4. 경계 조건 및 동시성 고려사항
- 중복 요청(Idempotency), 빈 결과, 최대 길이, 권한 부족, 동시 수정 시 반환할 명확한 동작을 정의한다.

---

## Related
- [project_moc.md](../00_MOC/project_moc.md)
- [plans_index.md](../03_Plans/plans_index.md)
