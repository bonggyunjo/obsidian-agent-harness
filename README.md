# obsidian-agent-harness

> **AI 코딩 에이전트의 컨텍스트 오염, 확증 편향, 코드 비대화, 세션 기억 상실을 구조적·기계적으로 통제하는 옵시디언(Obsidian) 기반 개발 하네스**

🌐 **Language**: **한국어** | [English (`README.en.md`)](./README.en.md)

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)
![Obsidian Ready](https://img.shields.io/badge/Obsidian-Zero--Config-7C3AED)
![Agent Agnostic](https://img.shields.io/badge/Agents-Claude_Code_%7C_Antigravity_%7C_Cursor_%7C_Codex-10B981)

---

## 1. 이 레포지토리의 목적 (Why `obsidian-agent-harness`?)

AI 에이전트로 실제 소프트웨어 프로젝트를 구현하다 보면, 단순히 프롬프트를 입력해 결과물만 받아 붙이는 방식(바이브 코딩)은 금방 아래 **4가지 한계**에 부딪힙니다.

1. **컨텍스트 오염과 토큰 폭발 (Context Rot)**: 대화가 길어지거나 프로젝트 문서를 통째로 읽히면 토큰이 급격히 소모되고, 에이전트의 주의력이 분산되어 핵심 제약사항을 잊어버립니다.
2. **확증 편향과 검증 우회 (Confirmation Bias & Verification Bypass)**: 구현을 맡은 에이전트가 자기 설계를 스스로 합리화하거나, 실패한 테스트를 `@Disabled`/`.skip`으로 가리고 "통과했다"고 보고합니다.
3. **코드 비대화와 범위 이탈 (God Files & Scope Creep)**: 명확한 제동 장치가 없으면 단일 파일에 1,000줄짜리 스파게티 코드를 작성하거나, 요청하지 않은 주변 파일까지 임의로 리팩토링해 부작용을 만듭니다.
4. **세션 초기화 및 중도 중단 시 기억 단절 (Session Amnesia)**: 새 대화창을 열거나 작업 도중 컨텍스트 압축·오류로 세션이 끊기는 순간, 이전 결정 의도와 진행 상태가 증발합니다.

**`obsidian-agent-harness`**는 사람에게 가장 직관적인 시각적 대시보드인 **Obsidian**과, AI 에이전트가 가장 정확하게 다루는 **로컬 표준 마크다운(`.md`)**, 그리고 **자동 검증 스크립트(Hard Enforcement)**를 결합해 이 문제를 해결합니다.

---

## 2. 아키텍처 및 디렉토리 구성 (What's Inside?)

### 작동 흐름 (End-to-End Workflow Loop)

```mermaid
flowchart LR
    Start["세션 시작<br/>L0 + active_context + Git 상태 대조"] --> Spec["기획·설계 (00b SOP)<br/>L1/L2 REQ·AC 확정 & 03_Plans/plan_*.md"]
    Spec --> Gate1{"Gate 1 블라인드 감사<br/>(독립 Read-Only 세션)"}
    Gate1 -- "REJECT (2회 연속 시 에스컬레이션)" --> Spec
    Gate1 -- "PASS" --> Impl["코드 구현 & 중도 체크포인트<br/>(300줄 캡 · 린트/타입체크)"]
    Impl --> Gate2{"Gate 2 블라인드 리뷰 & QA<br/>(git diff vs AC + validate_harness)"}
    Gate2 -- "REJECT (2회 연속 시 에스컬레이션)" --> Impl
    Gate2 -- "PASS (Exit Code 0)" --> Handoff["세션 종료 Handoff<br/>L2 동기화 · L3 누적 · 50줄 덮어쓰기"]
    Handoff --> Reset["토큰 초기화 (새 세션)"]
    Reset --> Start
```

### 디렉토리 구조

```txt
obsidian-agent-harness/
├── AGENTS.md                        # [L0 허브] 전역 라우팅 지도, Cold-Start 검증 및 5대 표준 (SSOT)
├── .obsidian/
│   ├── app.json                     # [무설정 프리셋] 상대 경로 링크 ON · i18n/Templates/scripts 그래프 필터링
│   └── graph.preset.json            # [선택 프리셋] L0/Playbooks/KB/Projects 계층별 그래프 색상 그룹
├── 00_Global_Guardrails/            # [L0 전역 금기사항] 언어·프레임워크 무관 에이전트 통제 헌법
│   ├── code_hygiene_rules.md        # 300줄/50줄 캡 + 합리적 예외, 정적 분석 필수 통과, 범위 엄수
│   ├── anti_bias_and_cheating.md    # 모호성 질문, Pre-Mortem, 블라인드 감사, 테스트 조작 절대 금지
│   └── security_and_cost.md         # 시크릿 보호, <REDACTED> 마스킹 + 자동 스캔, 과금 브레이크
├── 10_Projects/                     # 프로젝트별 독립 문서 작업 공간 (초기 상태는 깨끗하게 비워둠)
├── 20_Knowledge_Base/               # 프로젝트 간 재사용할 검증된 실전 오답노트 승격소
│   └── knowledge_moc.md             # 조회 트리거, 승격 기준 및 검증된 노트 인덱스 테이블
├── 30_Agent_Playbooks/              # 단계별 에이전트 실행 SOP 및 독립 감사 체크리스트 6종
│   ├── 00_project_bootstrap.md      # 신규 프로젝트 스택 스캔 및 L1 규칙 초안 부트스트랩
│   ├── 00b_spec_and_plan_authoring.md # 초기 기획 → 모호성 인터뷰 → REQ/AC → 03_Plans/plan_*.md 작성
│   ├── 01_gate1_plan_auditor.md     # 구현 전 블라인드 설계 감사 (심각도/Circuit Breaker/출력 스키마)
│   ├── 02_gate2_code_reviewer.md    # 구현 후 git diff vs AC 블라인드 코드 리뷰 (심각도/자동 검증기)
│   ├── 03_qa_test_agent.md          # AC 매핑 Happy/Edge 테스트, 정적 분석 및 회귀 검증 절차
│   └── 04_session_handoff_sop.md    # 중도 체크포인트, 종료 4단계 동기화 및 Cold-Start Git 복구 SOP
├── 90_Templates/                    # 복사 한 번으로 새 프로젝트를 세팅하는 표준 양식 세트
│   ├── _project_skeleton/           # 10_Projects/<이름>/ 으로 통째로 복사해 쓰는 프로젝트 기본 뼈대
│   │   ├── active_context.md        # L0.5 단기 기억 (Git 브랜치/커밋/phase 메타 + 체크포인트, <=50줄)
│   │   ├── 00_MOC/                  # project_moc.md (프로젝트 라우팅 지도)
│   │   ├── 01_Core_Rules/           # system_architecture.md, data_schema.md, coding_standards.md
│   │   ├── 02_Specs_and_Skills/     # feature_spec_sample.md (Non-Goals + Given-When-Then AC)
│   │   ├── 03_Plans/                # plans_index.md (plan_<REQ-nnn>.md 저장소 및 수명주기)
│   │   └── 04_ADR_and_Logs/         # decisions.md, troubleshooting.md (상단 빠른 검색 인덱스 포함)
│   ├── plan_template.md             # 대안 비교 + Pre-Mortem 2종 포함 구현 계획서 양식
│   └── knowledge_note_template.md   # 공통 지식 베이스 승격용 기술 노트 양식
├── scripts/                         # [기계적 강제] 볼트 & 코드 diff 자동 검증기 (의존성 0)
│   ├── validate_harness.ps1         # Windows PowerShell 5.1+ 검증 스크립트
│   ├── validate_harness.sh          # macOS / Linux POSIX 검증 스크립트
│   └── pre-commit.sample            # Git pre-commit 훅 샘플
└── i18n/en/                         # 글로벌 사용자를 위한 1:1 영문 볼트 팩 (명령어 한 줄로 전환 가능)
```

### 컨텍스트 계층 구조 (`L0 ~ L3` Progressive Disclosure)

| 계층 | 경로 | 역할 | 에이전트 열람 시점 | 갱신 방식 |
| :--- | :--- | :--- | :--- | :--- |
| **L0** | `AGENTS.md`, `00_Global_Guardrails/`, `00_MOC/` | 전역 헌법 및 라우팅 지도 | 세션 시작 시 진입점 열람 | 규칙 개정 시에만 수정 |
| **L0.5** | `10_Projects/<project>/active_context.md` | 단기 기억 + Git 기준점 인수인계서 | 시작 시 열람 + `git status` 대조 | 중도 체크포인트 & 종료 시 **50줄 이내 덮어쓰기** |
| **L1** | `10_Projects/<project>/01_Core_Rules/` | 아키텍처, 데이터 스키마, 스택 함정 | 구조 설계·변경 시 선택 열람 | 아키텍처 변경 시 갱신 |
| **L2** | `02_Specs_and_Skills/`, `03_Plans/` | 도메인 명세(`REQ-nnn`+AC) & 구현 계획 | 해당 기능 기획·구현 시 선택 열람 | 구현 완료 시 스펙·플랜 상태 동기화 |
| **L3** | `10_Projects/<project>/04_ADR_and_Logs/` | 의사결정(`DEC-nnn`) · 오류(`ERR-nnn`) | 상단 인덱스 확인 후 `grep -n` 발췌 | 세션 종료 시 인덱스+본문 **누적(Append)** |

---

## 3. 정의된 핵심 규칙 및 자동 강제 장치 (Guardrails & Hard Enforcement)

### ① 3대 전역 금기사항 (`00_Global_Guardrails/`)
* **코드 비대화 및 정적 품질** ([code_hygiene_rules.md](./00_Global_Guardrails/code_hygiene_rules.md)): 프로덕션 파일 **300줄** / 함수 **50줄** 상한(단, 스키마·마이그레이션·상수 등 합리적 예외 및 무의미한 줄 맞추기 쪼개기 금지), 린터·타입체커 에러 0건 통과 필수, 범위 밖 수정 및 무단 패키지 설치 금지.
* **확증 편향 및 테스트 조작 차단** ([anti_bias_and_cheating.md](./00_Global_Guardrails/anti_bias_and_cheating.md)): 모호한 요구사항 추측 금지, 허수아비 없는 **현실적 대안 2개 이상 + Pre-Mortem 실패 시나리오 2개** 비교, **독립 블라인드 감사(`BLOCKER/MAJOR/NIT` + 2회 연속 REJECT 시 사용자 에스컬레이션)**, `.skip`/`@Disabled` 검증 우회 절대 금지.
* **보안 마스킹 및 과금 브레이크** ([security_and_cost.md](./00_Global_Guardrails/security_and_cost.md)): 시크릿 하드코딩 금지, 문서 내 **`<REDACTED>` 마스킹**, 유료 외부 API 대량 호출 및 DB 트랜잭션 내부 외부 동기 호출 차단.

### ② 기계적 자동 검증기 (`scripts/validate_harness.*`)
텍스트 약속에만 의존하지 않고 아래 항목을 커맨드 한 줄로 기계적 검사합니다(`Exit Code 0` = PASS, `1` = FAIL):
* **볼트 검사**: `active_context.md` 50줄 초과 여부, 시크릿/토큰/개인키 패턴 잔존 여부, 깨진 상대 마크다운 링크, 필수 YAML Frontmatter(`description`, `layer`), `snake_case.md` 파일명 규칙.
* **코드 레포 diff 검사 (선택 인자 `-CodeRepo` / `--code-repo`)**: 변경된 프로덕션 파일 300줄 초과 여부, `git diff` 내 신규 `.skip`/`@Disabled`/`xit`/빈 `catch {}` 추가 탐지.

```powershell
# Windows (PowerShell) — 볼트 단독 검사 / 코드 레포 diff 연동 검사
.\scripts\validate_harness.ps1
.\scripts\validate_harness.ps1 -CodeRepo ..\my-service-server
```

```bash
# macOS / Linux
./scripts/validate_harness.sh
./scripts/validate_harness.sh --code-repo ../my-service-server
```

---

## 4. 사용 방법 (How to Use)

### Step 1. 볼트 복제 및 옵시디언 연결
1. 이 레포지토리 우측 상단의 **`Use this template`**(권장) 또는 **`Fork`** 후 로컬에 클론합니다.
2. **Obsidian** 실행 → `폴더를 보관함으로 열기(Open folder as vault)` → 클론한 폴더 선택.
   * `.obsidian/app.json`에 상대 경로 링크와 `i18n/`·`90_Templates/`·`scripts/` 그래프 제외 필터가 내장되어 있습니다.
   * *(선택)* 계층별 그래프 색상 프리셋을 쓰려면 `.obsidian/graph.preset.json`을 `.obsidian/graph.json`으로 복사하세요.

> **🇺🇸 영문 볼트 전환(선택)**: 영문 볼트로 사용하려면 덮어쓰기 후 중복 검색을 막기 위해 `i18n/` 폴더를 정리하세요.
> - macOS / Linux: `cp -rf i18n/en/* . && rm -rf i18n`
> - Windows (PowerShell): `Copy-Item -Path .\i18n\en\* -Destination . -Recurse -Force; Remove-Item -Recurse -Force .\i18n`

### Step 2. 새 프로젝트 생성 및 코드 레포지토리 연동
1. `90_Templates/_project_skeleton/` 폴더를 복사해 `10_Projects/<내_프로젝트명>/`으로 이름을 바꿉니다 (`snake_case` 권장, 2단계 깊이 유지).
2. 코드 레포지토리와 볼트를 같은 상위 폴더에 나란히 배치합니다.

```txt
workspace/
├── obsidian-agent-harness/            # 본 에이전트 하네스 볼트
├── my-service-server/                 # 백엔드 코드 레포지토리
└── my-service-web/                    # 프론트엔드 코드 레포지토리
```

3. 각 코드 레포 루트의 `AGENTS.md`(또는 `CLAUDE.md`, `.cursor/rules/harness.mdc`)에 아래 진입점 스니펫을 추가합니다.

```markdown
# Project Agent Instructions

작업 시작 전 반드시 아래 순서로 아키텍처 볼트를 확인하고 규칙을 준수한다.
1. 전역 헌법 및 라우팅 지도: `../obsidian-agent-harness/AGENTS.md` 및 `../obsidian-agent-harness/00_Global_Guardrails/`
2. 세션 상태 및 목차: `../obsidian-agent-harness/10_Projects/<내_프로젝트명>/active_context.md` 및 `00_MOC/project_moc.md`
3. Cold-Start 검증: `git status`와 `git log -n 3`을 실행해 `active_context.md`의 브랜치·커밋과 대조한 뒤 작업을 시작한다.
4. 모든 문서를 통독하지 말고 현재 도메인의 L1/L2 문서와 L3 상단 인덱스만 선택 열람한다.
```

### Step 3. AI 코딩 도구별 외부 볼트(`../`) 접근 브릿지 가이드
많은 에이전트는 보안상 현재 열린 코드 레포 바깥(`../obsidian-agent-harness`) 경로 접근을 제한합니다. 사용 중인 도구에 맞춰 아래 중 하나를 설정하세요.

| 도구 | 외부 볼트 연결 권장 방식 |
| :--- | :--- |
| **Cursor / VS Code** | `File → Add Folder to Workspace`로 코드 레포와 `obsidian-agent-harness`를 **Multi-root Workspace**(`.code-workspace`)로 함께 열기 |
| **Claude Code** | 실행 시 `--add-dir ../obsidian-agent-harness` 플래그 또는 프로젝트 설정의 `additionalDirectories`에 볼트 경로 등록 |
| **Antigravity** | 상위 `workspace/` 폴더를 워크스페이스로 열거나, 코드 레포 내부에 `.harness` 심볼릭 링크/읽기 권한 연동 |
| **원격 에이전트 / CI** | 볼트를 코드 레포 내 Git Submodule(`.docs/harness`)로 마운트하거나, Filesystem/Obsidian MCP 서버의 허용 디렉토리에 볼트 추가 |

### Step 4. 실전 개발 5단계 프롬프트 예시

| 단계 | 에이전트에게 내리는 지시 예시 |
| :--- | :--- |
| **① 초기 세팅** | *"볼트의 `30_Agent_Playbooks/00_project_bootstrap.md` 절차에 따라 현재 코드 레포의 스택을 스캔하고 `10_Projects/my_app/01_Core_Rules/`와 `active_context.md`를 채워줘."* |
| **② 기획 & 계획 작성** | *"`30_Agent_Playbooks/00b_spec_and_plan_authoring.md`에 따라 모호한 점을 먼저 질문한 뒤, `02_Specs_and_Skills/`에 `REQ-001`(AC 포함)을 정의하고 `03_Plans/plan_req001.md`를 작성해줘."* |
| **③ Gate 1 블라인드 감사** | *(새 Read-Only 서브에이전트/세션에서)* *"`01_gate1_plan_auditor.md` 기준으로 내 이전 대화 맥락 없이 `01_Core_Rules/`, `REQ-001` 스펙, `03_Plans/plan_req001.md`만 보고 블라인드 감사 리포트(`PASS/REJECT`)를 작성해줘."* |
| **④ 구현 & Gate 2 리뷰** | *"승인된 `plan_req001.md`대로 구현하고 QA(`03_qa_test_agent.md`)를 실행해줘. 이후 **별도 Read-Only 리뷰어**로 `02_gate2_code_reviewer.md`와 `scripts/validate_harness.*` 기준 감사를 진행해줘."* |
| **⑤ 세션 종료 (토큰 초기화)** | *"`04_session_handoff_sop.md`의 4단계(L2/플랜 동기화 → L3 인덱스+본문 누적 → 자동 검증기 실행 → `active_context.md` 50줄 덮어쓰기)를 수행해줘."* |

---

## 5. 효율을 극대화하는 운영 가이드 (Best Practices)

1. **개인 통합 볼트(`1 볼트 = N 프로젝트`) vs 팀 전용 볼트**: 혼자 여러 프로젝트를 할 때는 통합 볼트 1개 아래 `10_Projects/` 폴더만 늘려 `20_Knowledge_Base/`를 복리로 축적하고, 팀·외주·보안 협업 시에만 `Use this template` → `Private`로 분리하세요.
2. **중도 체크포인트 + 50줄 리셋 습관**: 기능 1개 단위가 끝날 때마다 `04_session_handoff_sop.md`로 세션을 리셋하되, 큰 기능 구현 중 컨텍스트가 60~70%에 도달하면 `active_context.md`의 체크박스만 중간 갱신해 갑작스런 세션 끊김에 대비하세요.
3. **블라인드 감사 & 2회 반려 에스컬레이션**: 같은 세션 자가 리뷰는 확증 편향을 막지 못합니다. 반드시 독립 Read-Only 컨텍스트로 Gate 1/2를 실행하고, 2회 연속 `REJECT` 시 에이전트 고집을 끊고 사람이 개입하세요.
4. **실전 트러블슈팅의 지식 자산화 (`ERR-nnn` → `20_Knowledge_Base`)**: 피 보며 해결한 `ERR-nnn` 중 재사용할 원리만 일반화해 `20_Knowledge_Base/`로 승격하고 `knowledge_moc.md` 인덱스에 올려두면 다음 프로젝트의 Gate 1에서 자동 예방됩니다.

---

## 6. 실전 풀스택 적용 사례 (Real-World Full-Stack Showcase)

이 `L0 ~ L3` 볼트 아키텍처가 실제 멀티 레포 풀스택 프로젝트(`Spring Boot` + `Nuxt 3` + `PostgreSQL pgvector RAG` + `Redis`)에서 어떻게 확장되는지 참고 레포에서 확인할 수 있습니다.

* 🔗 **Live Reference Vault**: [bonggyunjo/dev-obsidian-base (`10_Projects/roomora`)](https://github.com/bonggyunjo/dev-obsidian-base)

---

## License

This project is licensed under the [MIT License](./LICENSE). 누구나 자유롭게 Fork 및 복제하여 개인·상용 프로젝트 스타일에 맞게 수정해 사용할 수 있습니다.
