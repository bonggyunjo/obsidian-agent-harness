---
description: 프로젝트 전체 시스템 구조, 레포지토리 경계 및 런타임 환경을 정의하는 L1 문서.
layer: L1
status: draft
updated: YYYY-MM-DD
---

# System Architecture

## 1. 시스템 개요 및 레포지토리 구성
- **프로젝트 목적**: <한 줄 요약>
- **레포지토리 구조**: <단일 레포 또는 `server` / `web` 분리 경로 기재>

## 2. 기술 스택 (Tech Stack)
- **Backend / API**:
- **Frontend / Client**:
- **Database / Cache**:
- **Infra / Runtime**:

## 3. 레이어 책임 및 경계 규칙
- 컨트롤러/프레젠테이션 계층과 비즈니스 도메인 계층, 영속성 계층 간의 호출 방향 및 금지 규칙을 명시한다.

---

## Related
- [project_moc.md](../00_MOC/project_moc.md)
- [data_schema.md](./data_schema.md)
- [coding_standards.md](./coding_standards.md)
