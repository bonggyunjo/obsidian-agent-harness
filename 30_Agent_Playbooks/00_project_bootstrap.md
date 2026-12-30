---
description: 신규 프로젝트 시작 시 기술 스택을 스캔해 프로젝트 전용 L1 규칙과 초기 스켈레톤을 세팅하는 부트스트랩 SOP.
layer: L0
---

# Playbook 00: Project Bootstrap SOP (신규 프로젝트 초기 세팅)

새로운 프로젝트를 시작하거나 기존 코드 레포지토리에 이 하네스를 처음 연결할 때 1회 수행한다.

---

## 수행 절차

1. **스켈레톤 복제**:
   - `90_Templates/_project_skeleton/` 폴더 전체를 `10_Projects/<project_name>/` 경로로 복사한다 (`<project_name>`은 `snake_case` 권장, 2단계 깊이 `10_Projects/<project_name>/` 유지).
2. **코드베이스 기술 스택 스캔 (코드 레포가 이미 있는 경우)**:
   - 코드 레포의 설정 파일(`package.json`, `build.gradle`, `pyproject.toml`, `Cargo.toml`, `CMakeLists.txt`, `docker-compose.yml` 등)만 가볍게 확인해 언어·프레임워크·버전·린터·테스트 실행 명령어를 파악한다.
3. **L1 핵심 문서 초안 작성 (`01_Core_Rules/`)**:
   - `system_architecture.md`: 레포 구성(단일 레포 또는 `server`/`web` 멀티 레포), 실행 환경, 레이어 경계를 기록한다.
   - `coding_standards.md`: 일반적인 명명규칙 나열은 생략하고, **해당 기술 스택과 버전에서 AI 에이전트가 가장 자주 범하는 치명적 실수 Top 5~10**과 **Narrowest 테스트 / 린트 / 타입체크 명령어**만 압축해 적는다.
4. **코드 레포 진입점 연결**:
   - 각 코드 레포 루트의 `AGENTS.md`(또는 `CLAUDE.md`, `.cursor/rules/`)에 본 볼트의 `AGENTS.md` 및 `10_Projects/<project_name>/` 상대 경로를 참조하도록 연결한다.
5. **초기 상태 기록 (`active_context.md`)**:
   - `active_context.md`에 현재 `git_branch`, `last_commit`, `phase: BOOTSTRAP`, 첫 번째 목표 작업을 **50줄 이내**로 작성한다.
6. **초기 기획·스펙 단계로 이동**:
   - 이후 기능 정의와 구현 계획은 [00b_spec_and_plan_authoring.md](./00b_spec_and_plan_authoring.md) 절차로 이어간다.

---

## Related
- [AGENTS.md](../AGENTS.md)
- [00b_spec_and_plan_authoring.md](./00b_spec_and_plan_authoring.md)
- [project_moc.md](../90_Templates/_project_skeleton/00_MOC/project_moc.md)
