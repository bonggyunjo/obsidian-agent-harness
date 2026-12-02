---
description: 토큰 초기화(새 세션 전환) 전 문서 동기화 및 50줄 인수인계를 수행하는 필수 종료 루프.
layer: L0
related:
  - ../AGENTS.md
  - ../00_Global_Guardrails/security_and_cost.md
---

# Playbook 04: Session Handoff SOP (토큰 초기화 및 인수인계 루프)

기능 1개 또는 마일스톤을 완료했거나 컨텍스트가 길어져 **대화를 초기화(새 세션 전환)하기 직전**, 반드시 아래 4단계를 순서대로 수행한다.

---

## 종료 4단계 프로토콜

1. **L2 스펙 동기화 (`02_Specs_and_Skills/`)**:
   - 구현 과정에서 변경·확정된 API 시그니처, 상태 코드, 비즈니스 정책을 해당 도메인 `*_spec.md`에 즉시 반영해 코드와 문서의 불일치를 없앤다.
2. **L3 장기 기억 누적 (`04_ADR_and_Logs/` — Append)**:
   - 주요 기술·구조 선택이 있었다면 `decisions.md` 하단에 `DEC-nnn`을 추가한다.
   - 디버깅으로 해결한 비자명한 오류가 있었다면 `troubleshooting.md` 하단에 `ERR-nnn`을 추가한다. *(주의: 비밀번호·키·토큰·내부 IP는 반드시 `<REDACTED>` 마스킹)*
3. **범용 지식 승격 여부 판단 (`20_Knowledge_Base/` — 선택)**:
   - 방금 기록한 `ERR-nnn` 중 다른 프로젝트에서도 재사용 가치가 높은 핵심 기술 원리가 있다면 일반화하여 `20_Knowledge_Base/`에 노트로 승격한다.
4. **L0.5 `activeContext.md` 덮어쓰기 (`Overwrite`, 50줄 이내 엄수)**:
   - 지나간 과거 히스토리는 과감히 비우고 **현재 단계 / 방금 완료한 일 / 다음 할 일(Next) / 주의사항(참조할 `DEC`/`ERR` 번호)**만 **50줄 이내**로 덮어쓴다.
   - 이후 새 대화 세션에서는 깨끗한 토큰 상태에서 `activeContext.md`만 읽고 즉시 다음 작업을 이어간다.
