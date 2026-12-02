---
description: 현재 기술 스택에서 에이전트가 자주 범하는 실수 방지 규칙 및 검증 명령어를 정의하는 L1 문서.
layer: L1
related:
  - ./system_architecture.md
---

# Stack-Specific Coding Standards & Test Commands

> 기본 언어 명명규칙 나열은 생략하고, **이 프로젝트 스택에서 에이전트가 반드시 지켜야 할 함정(Gotchas)과 실행 명령어**만 간결하게 유지한다.

## 1. 검증 명령어 (Verification Commands)
- **단일 테스트 실행 (권장)**: `<명령어 기입>`
- **전체 테스트 / 타입 체크**: `<명령어 기입>`
- **프로덕션 빌드 확인**: `<명령어 기입>`

## 2. 스택별 에이전트 필수 주의사항 (Stack Gotchas)
- **트랜잭션 / 비동기 처리**: 
- **에러 응답 규격**: 
- **`Do Not Touch` 경로**: 
