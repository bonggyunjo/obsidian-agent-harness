---
description: 핵심 데이터베이스 테이블/컬렉션 구조, 관계 제약조건, 상태 전이를 정의하는 L1 문서.
layer: L1
related:
  - ./system_architecture.md
---

# Data Schema & Domain Model

## 1. 핵심 엔티티 관계 (ERD)
```mermaid
erDiagram
    USER ||--o{ SAMPLE_ITEM : owns
```

## 2. 주요 테이블 및 제약조건 요약
- 복합 유니크 인덱스, 외래키 정책, 소프트 삭제(`deleted_at`) 여부, 낙관적/비관적 락 적용 대상을 명시한다.
