---
description: 여러 프로젝트에서 검증된 재사용 가능 실전 기술 노트 목차, 조회 트리거 및 승격 규칙.
layer: L0
---

# Knowledge Base MOC (공통 실전 지식 베이스)

이 공간은 단순 언어 문법이나 공식 문서 요약집이 아니다. 실제 프로젝트를 진행하며 겪은 **트러블슈팅(`ERR-nnn`)이나 의사결정(`DEC-nnn`) 중 다른 프로젝트에서도 그대로 재사용할 수 있는 검증된 기술 원리만 승격(Promote)해 보관**하는 오답노트 저장소다.

---

## 조회 트리거 (When to Read)
- **설계 전 (Gate 1 이전)**: 신규 아키텍처·트랜잭션·캐시·인증·AI 파이프라인을 설계할 때 아래 인덱스에서 관련 노트가 있는지 먼저 훑는다.
- **디버깅 중**: 동일 프레임워크/인프라에서 비자명한 오류가 발생했을 때 검색 우선순위에 포함한다.

---

## 승격 기준 (Promotion Criteria)
1. **백과사전식 나열 금지**: LLM이 이미 알고 있는 기본 명명규칙·기초 문법은 적지 않는다.
2. **실전 함정 중심**: 프레임워크 내부 동작 이슈, 동시성/트랜잭션 경계, 성능 병목 해결 패턴 등 에이전트가 반복해서 실수하기 쉬운 패턴만 [knowledge_note_template.md](../90_Templates/knowledge_note_template.md) 양식으로 정리한다.
3. **민감정보 제거**: 특정 프로젝트의 비즈니스 기밀이나 실제 호스트·키는 모두 제거하고 일반화해 기록한다.

---

## 검증된 노트 인덱스 (Promoted Notes Index)

| 카테고리 | 노트 링크 | 핵심 트리거 (언제 읽는가) |
| :--- | :--- | :--- |
| *(아직 승격된 노트 없음)* | — | 실전 `ERR-nnn`/`DEC-nnn` 승격 시 1줄씩 추가 |

### 권장 카테고리 폴더 (필요 시 생성)
- `Backend/` — 트랜잭션·ORM 영속성·인증/인가·비동기 처리 패턴
- `Frontend/` — 상태 관리·렌더링 최적화·디자인 시스템 패턴
- `Data_Infra/` — DB 인덱스·캐시 정합성·컨테이너/네트워크 이슈
- `AI_Engineering/` — 프롬프트·RAG 파이프라인·외부 LLM 장애 격리 패턴

---

## Related
- [AGENTS.md](../AGENTS.md)
- [04_session_handoff_sop.md](../30_Agent_Playbooks/04_session_handoff_sop.md)
- [knowledge_note_template.md](../90_Templates/knowledge_note_template.md)
