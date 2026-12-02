---
description: 구현 완료 후 원본 스펙(REQ)과 git diff를 대조해 통과/반려를 판정하는 Gate 2 코드 리뷰 체크리스트.
layer: L0
related:
  - ../00_Global_Guardrails/code_hygiene_rules.md
  - ../00_Global_Guardrails/security_and_cost.md
---

# Playbook 02: Gate 2 — Code Reviewer Checklist (Read-Only)

> **권한 제약**: 리뷰 에이전트는 파일을 직접 수정하지 않고(`Read-Only`), 스펙 대비 누락·결함·가드레일 위반 사항만 파일:라인 단위로 지적해 **PASS / REJECT**를 판정한다.

---

## 1. 스펙 충족 및 범위 이탈 대조 (`git diff` vs `L2 Spec`)
- [ ] 대상 스펙 문서의 모든 요구사항(`REQ-nnn`)과 예외 조건이 빠짐없이 구현되었는가?
- [ ] 계획서(`plan.md`) 범위 밖의 불필요한 주변 파일 수정이나 임의 리팩토링이 섞이지 않았는가?
- [ ] 새로 작성·수정된 파일이 코드 위생 기준(단일 파일 300줄 이내, 명확한 책임 분리)을 지켰는가?

## 2. 코드 품질 및 보안 점검
- [ ] 하드코딩된 시크릿, 로컬 절대 경로, 미검증 사용자 입력(SQL Injection, XSS, Path Traversal 등)이 없는가?
- [ ] 동시성 이슈(중복 요청, 카운트 증감, 상태 전이 등)에 적절한 방어 로직이 적용되었는가?
- [ ] 빈 `catch` 블록으로 예외를 삼키지 않고 명확한 에러 응답/처리를 수행하는가?

## 3. 정직한 검증 증빙 (Anti-Cheating)
- [ ] 실패한 테스트를 통과시키기 위해 `@Disabled`/`.skip` 처리하거나 단언문(`assert`)을 훼손한 흔적이 없는가?
- [ ] 명시된 테스트 및 빌드 명령어가 **실제 실행되어 `Exit Code 0`**을 통과했는가?
