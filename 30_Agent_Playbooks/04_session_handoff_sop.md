---
description: 중도 체크포인트, 세션 종료 4단계 동기화, 50줄 인수인계 및 새 세션 Cold-Start 복구 프로토콜.
layer: L0
---

# Playbook 04: Session Handoff & Crash Recovery SOP

세션 기억 상실(Session Amnesia)은 정상 종료 시점뿐 아니라 **작업 도중 컨텍스트 초과·자동 압축·오류 중단**에서도 발생한다. 이 SOP는 **중도 체크포인트 + 정상 종료 루프 + 새 세션 재개 검증** 3가지를 모두 규율한다.

---

## 1. 중도 체크포인트 규칙 (Mid-Task Crash Recovery)
- 기능 완료 전이라도 아래 시점마다 `active_context.md`의 메타데이터(`phase`, `last_commit`)와 **진행 체크박스(5줄 이내)**를 가볍게 갱신한다:
  1. `Gate 1 PASS` 직후 (`phase: IMPLEMENTING`)
  2. 주요 파일 구현/중간 WIP 커밋 완료 시
  3. 대화 컨텍스트가 약 **60~70% 이상** 차올랐거나 사용자가 작업을 잠시 멈출 때
- **단일 활성 작업 원칙**: 하나의 프로젝트에서 서로 다른 브랜치의 작업을 동시에 `active_context.md`에 덮어쓰지 않는다. 병렬 작업이 필요하면 작업별 상태는 `03_Plans/plan_<REQ-nnn>.md`에 분리 기록하고 `active_context.md`에는 현재 주력 브랜치만 기록한다.

---

## 2. 정상 종료 4단계 프로토콜 (Graceful Handoff)

기능 1개 또는 마일스톤을 완료하고 **대화를 초기화(새 세션 전환)하기 직전**, 아래 4단계를 순서대로 수행한다.

1. **L2 스펙 & 플랜 동기화 (`02_Specs_and_Skills/`, `03_Plans/`)**:
   - 구현 과정에서 확정·변경된 API 시그니처, 상태 코드, 정책을 해당 도메인 `*_spec.md`에 즉시 반영한다.
   - 완료된 `03_Plans/plan_<REQ-nnn>.md`의 `status`를 `implemented`(또는 `archived`)로 갱신한다.
2. **L3 장기 기억 누적 (`04_ADR_and_Logs/` — Append + 인덱스 갱신)**:
   - 주요 기술·구조 선택이 있었다면 `decisions.md` 상단 인덱스 1줄과 하단 `DEC-nnn` 본문을 추가한다.
   - 디버깅으로 해결한 비자명한 오류가 있었다면 `troubleshooting.md` 상단 인덱스 1줄과 하단 `ERR-nnn` 본문을 추가한다. *(비밀번호·키·토큰·내부 IP는 반드시 `<REDACTED>` 마스킹)*
   - 누적 항목이 25~30건을 넘으면 오래된 완료 항목은 `archive/` 하위 파일로 이동하고 상단 인덱스만 유지한다.
3. **범용 지식 승격 판단 (`20_Knowledge_Base/` — 선택)**:
   - 방금 기록한 `ERR-nnn`/`DEC-nnn` 중 다른 프로젝트에서도 재사용 가치가 높은 핵심 원리는 일반화해 `20_Knowledge_Base/` 노트로 승격하고 [knowledge_moc.md](../20_Knowledge_Base/knowledge_moc.md) 인덱스에 1줄 추가한다.
4. **안전 게이트 확인 후 L0.5 `active_context.md` 덮어쓰기 (`Overwrite`, 50줄 이내 엄수)**:
   - **Pre-Overwrite Gate**: 위 1~2단계 반영 여부, 코드 레포 `git status` 클린(또는 WIP 커밋 SHA 기록), 그리고 볼트 검증 스크립트(`scripts/validate_harness.*`) 통과를 먼저 확인한다.
   - 지나간 과거 히스토리는 비우고 `updated`, `phase`, `git_branch`, `last_commit`, `active_req`, `active_plan`, **현재 단계 / 방금 완료한 일 / 다음 할 일 / 주의사항(`DEC`/`ERR` 번호)**만 **50줄 이내**로 덮어쓴다.

---

## 3. 새 세션 재개 검증 (Cold-Start Resume Protocol)
새 대화창을 열면 아래 순서로 작업을 이어받는다:
1. `AGENTS.md` + `00_Global_Guardrails/` + 대상 프로젝트의 `active_context.md` + `00_MOC/project_moc.md`만 먼저 읽는다.
2. 대상 코드 레포에서 `git status`, `git log -n 3`, `git diff --stat`을 실행해 `active_context.md`의 `git_branch`/`last_commit`과 실제 워킹트리를 대조한다.
3. 문서와 실제 Git 상태가 어긋나면(미커밋 수정·사람의 수동 변경·비정상 중단 흔적) 즉시 코드를 덮어쓰지 않고 불일치 내역을 사용자에게 보고해 기준점을 확정한다.

---

## Related
- [AGENTS.md](../AGENTS.md)
- [security_and_cost.md](../00_Global_Guardrails/security_and_cost.md)
- [knowledge_moc.md](../20_Knowledge_Base/knowledge_moc.md)
- [03_qa_test_agent.md](./03_qa_test_agent.md)
