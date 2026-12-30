---
description: 구현 완료 후 원본 스펙(REQ/AC)과 git diff를 독립 Read-Only 컨텍스트로 대조해 통과/반려를 판정하는 Gate 2 코드 리뷰 체크리스트.
layer: L0
---

# Playbook 02: Gate 2 — Code Reviewer Checklist (Read-Only Blind Audit)

> **권한 및 격리 원칙**:
> 1. 리뷰 에이전트는 파일을 직접 수정하지 않고(`Read-Only`), 결함·누락·가드레일 위반 사항만 `파일:라인` 단위로 지적한다.
> 2. **블라인드 리뷰(Blind Input)**: 구현 에이전트와 분리된 **독립 서브에이전트 또는 새 세션**에서 오직 **`git diff` + `L2 스펙(REQ/AC)` + `03_Plans/plan_*.md` + `테스트/린트 실행 원문`**만 기준으로 심사한다.

---

## 1. 스펙 충족 및 범위 이탈 대조 (`git diff` vs `L2 Spec`)
- [ ] 대상 스펙 문서의 모든 요구사항(`REQ-nnn`), 수용 기준(`Acceptance Criteria`), 예외 조건이 빠짐없이 구현되었는가?
- [ ] 계획서(`plan_*.md`) 범위 밖의 불필요한 주변 파일 수정이나 임의 리팩토링이 섞이지 않았는가?
- [ ] 새로 작성·수정된 프로덕션 소스 파일이 코드 위생 기준(단일 파일 300줄·함수 50줄, 명확한 책임 분리, 합리적 예외 준수)을 지켰는가?

## 2. 코드 품질 · 정적 분석 · 보안 점검
- [ ] 프로젝트의 **린터·포매터·타입 체커**가 에러 0건으로 통과했는가?
- [ ] 하드코딩된 시크릿, 로컬 절대 경로, 미검증 사용자 입력(SQL Injection, XSS, Path Traversal 등)이 없는가?
- [ ] 동시성 이슈(중복 요청, 카운트 증감, 상태 전이 등)에 적절한 방어 로직이 적용되었는가?
- [ ] 빈 `catch {}` 블록으로 예외를 삼키지 않고 명확한 에러 응답/처리를 수행하는가?

## 3. 정직한 검증 증빙 및 자동 검증기 (Anti-Cheating)
- [ ] 실패한 테스트를 통과시키기 위해 `@Disabled`/`@Ignore`/`.skip`/`xit` 처리하거나 단언문(`assert`)을 훼손한 흔적이 없는가?
- [ ] 볼트 자동 검증 스크립트(`scripts/validate_harness.ps1 -CodeRepo <path>` 또는 `scripts/validate_harness.sh --code-repo <path>`) 및 명시된 테스트·빌드 명령어가 **실제 실행되어 `Exit Code 0`**을 통과했는가?

---

## 4. 판정 기준 및 에스컬레이션 (Severity & Circuit Breaker)
- **`BLOCKER`**: 스펙/AC 미충족, 보안 취약점, 테스트 조작/스킵, 빌드·린트 실패, 범위 밖 `Do Not Touch` 침범 → **즉시 `REJECT`**
- **`MAJOR`**: 300줄 초과 방치, 동시성/에러 처리 결함, 엣지 케이스 테스트 누락 → **`REJECT`**
- **`NIT`**: 사소한 가독성·네이밍 제안 → **`PASS` 허용**
- **반려 핑퐁 상한 (Circuit Breaker)**: 동일 구현이 **2회 연속 `REJECT`**되면 즉시 중단하고 **사용자에게 에스컬레이션**한다.

## 5. 필수 출력 포맷 (Review Report Format)
```markdown
- **Verdict**: PASS | REJECT
- **Spec Coverage**: `REQ-001` (OK/MISS), `REQ-002` (OK/MISS) ...
- **Findings**:
  - `[BLOCKER|MAJOR|NIT]` `path/to/file:line` — 문제 요약 및 수정 기준
- **Verification Evidence**: 실행한 테스트/린트/검증기 명령어와 실제 `Exit Code`
- **Unknowns / Residual Risks**: 실행 환경 제약 등으로 미검증된 범위
```

---

## Related
- [AGENTS.md](../AGENTS.md)
- [code_hygiene_rules.md](../00_Global_Guardrails/code_hygiene_rules.md)
- [security_and_cost.md](../00_Global_Guardrails/security_and_cost.md)
- [anti_bias_and_cheating.md](../00_Global_Guardrails/anti_bias_and_cheating.md)
- [03_qa_test_agent.md](./03_qa_test_agent.md)
