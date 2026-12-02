# obsidian-agent-harness

> **AI 코딩 에이전트의 컨텍스트 오염, 확증 편향, 코드 비대화를 구조적으로 통제하는 옵시디언(Obsidian) 기반 개발 하네스**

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
4. **세션 초기화 시 기억 단절 (Session Amnesia)**: 토큰을 아끼려고 새 대화창을 여는 순간, 이전 세션에서 결정한 아키텍처 의도와 트러블슈팅 맥락이 증발합니다.

**`obsidian-agent-harness`**는 사람에게 가장 직관적인 시각적 대시보드인 **Obsidian**과, AI 에이전트가 가장 정확하게 다루는 **로컬 표준 마크다운(`.md`)**을 결합해 이 문제를 해결합니다. 단순한 프롬프트 모음집이 아니라 **점진적 컨텍스트 라우팅(`L0 ~ L3`), 전역 금기사항, `Read-Only` 감사 게이트, 50줄 세션 인수인계 SOP**가 하나로 맞물려 돌아가는 **에이전트 통제 본진(Harness)**입니다.

---

## 2. 아키텍처 및 디렉토리 구성 (What's Inside?)

### 작동 흐름 (Workflow Loop)

```mermaid
flowchart LR
    Start["세션 시작<br/>L0 규칙 + L0.5 activeContext 열람"] --> Plan["설계 작성 (plan.md)<br/>필요한 L1/L2 문서만 선택 로드"]
    Plan --> Gate1{"Gate 1 설계 감사<br/>(Read-Only)"}
    Gate1 -- "REJECT (편향/규칙 위반)" --> Plan
    Gate1 -- "PASS" --> Impl["코드 구현 & 단위 검증<br/>(파일 300줄 상한 준수)"]
    Impl --> Gate2{"Gate 2 코드 리뷰 & QA<br/>(git diff vs REQ-nnn)"}
    Gate2 -- "REJECT (스펙 누락/검증 우회)" --> Impl
    Gate2 -- "PASS (Exit Code 0)" --> Handoff["세션 종료 Handoff<br/>L2 동기화 · L3 누적 · L0.5 50줄 덮어쓰기"]
    Handoff --> Reset["토큰 초기화 (새 세션)"]
    Reset --> Start
```

### 디렉토리 구조

```txt
obsidian-agent-harness/
├── AGENTS.md                        # [L0 진입점] 볼트 전역 라우팅 규칙 및 문서 작성 5대 표준 (SSOT)
├── .obsidian/app.json               # [무설정 프리셋] 상대 경로 링크 ON · 위키링크 OFF 자동 적용
├── 00_Global_Guardrails/            # [L0 전역 금기사항] 언어·프레임워크 무관 에이전트 통제 헌법
│   ├── code_hygiene_rules.md        # 파일 300줄/함수 50줄 상한, 범위 밖 수정 금지, 무단 패키지 설치 금지
│   ├── anti_bias_and_cheating.md    # 모호성 추측 금지, 대안 비교 강제, 테스트 조작/검증 우회 절대 금지
│   └── security_and_cost.md         # 시크릿 보호, 문서 내 <REDACTED> 마스킹, 과금/외부 API 안전 브레이크
├── 10_Projects/                     # 프로젝트별 독립 문서 작업 공간 (초기 상태는 깨끗하게 비워둠)
├── 20_Knowledge_Base/               # 프로젝트 간 재사용할 검증된 실전 오답노트 승격소
│   └── knowledge_moc.md             # 공식문서 요약 배제 원칙 및 실전 기술 노트 승격 기준
├── 30_Agent_Playbooks/              # 단계별 에이전트 실행 SOP 및 감사 체크리스트 5종
│   ├── 00_project_bootstrap.md      # 신규 프로젝트 스택 스캔 및 L1 규칙 초안 부트스트랩
│   ├── 01_gate1_plan_auditor.md     # 구현 전 설계 감사 체크리스트 (Read-Only, PASS/REJECT)
│   ├── 02_gate2_code_reviewer.md    # 구현 후 스펙 대조 및 보안·품질 리뷰 (Read-Only, PASS/REJECT)
│   ├── 03_qa_test_agent.md          # 정상/엣지 케이스 및 회귀 빌드 검증 절차
│   └── 04_session_handoff_sop.md    # 토큰 초기화 전 스펙 동기화 · 로그 누적 · 50줄 인수인계 SOP
├── 90_Templates/                    # 복사 한 번으로 새 프로젝트를 세팅하는 표준 양식 세트
│   ├── _project_skeleton/           # 10_Projects/<이름>/ 으로 통째로 복사해 쓰는 프로젝트 기본 뼈대
│   ├── plan_template.md             # 작업 착수 전 구현 계획서 양식
│   └── knowledge_note_template.md   # 공통 지식 베이스 승격용 기술 노트 양식
└── i18n/en/                         # 글로벌 사용자를 위한 1:1 영문 볼트 팩 (명령어 한 줄로 전환 가능)
```

### 컨텍스트 계층 구조 (`L0 ~ L3` Progressive Disclosure)

에이전트가 모든 문서를 한꺼번에 읽어 토큰을 낭비하지 않도록 열람 시점과 갱신 방식을 엄격히 분리합니다.

| 계층 | 경로 | 역할 | 에이전트 열람 시점 | 갱신 방식 |
| :--- | :--- | :--- | :--- | :--- |
| **L0** | `AGENTS.md`, `00_Global_Guardrails/`, `00_MOC/` | 전역 헌법 및 문서 라우팅 지도 | 세션 시작 시 진입점 열람 | 규칙 개정 시에만 수정 |
| **L0.5** | `10_Projects/<project>/activeContext.md` | 세션 간 단기 기억 인수인계서 | 세션 시작 시 필수 열람 | 세션 종료 시 **50줄 이내 덮어쓰기(Overwrite)** |
| **L1** | `10_Projects/<project>/01_Core_Rules/` | 아키텍처, 데이터 스키마, 스택 함정 | 구조 설계·변경 시 선택 열람 | 아키텍처 변경 시 갱신 |
| **L2** | `10_Projects/<project>/02_Specs_and_Skills/` | 도메인별 기능 요구사항 (`REQ-nnn`) | 해당 기능 구현 시 선택 열람 | 구현 완료 시 스펙 동기화 |
| **L3** | `10_Projects/<project>/04_ADR_and_Logs/` | 의사결정(`DEC-nnn`) · 오류(`ERR-nnn`) | 디버깅·설계 검토 시 발췌 열람 | 세션 종료 시 하단 **누적(Append)** |

---

## 3. 정의된 핵심 규칙 및 표준 (Defined Rules & Guardrails)

### ① 3대 전역 금기사항 (`00_Global_Guardrails/`)
특정 프로그래밍 언어의 뻔한 문법 설명 대신, **어떤 스택에서든 에이전트가 가장 자주 저지르는 치명적 사고**만 차단합니다.
* **코드 비대화 및 범위 이탈 차단** ([code_hygiene_rules.md](./00_Global_Guardrails/code_hygiene_rules.md)): 단일 파일 **300줄** / 단일 함수 **50줄** 초과 시 즉시 책임 단위로 분리합니다. 현재 요구사항 범위 밖의 주변 코드 리팩토링, 승인 없는 외부 패키지 추가, 과도한 조기 추상화를 금지합니다.
* **확증 편향 및 테스트 조작 차단** ([anti_bias_and_cheating.md](./00_Global_Guardrails/anti_bias_and_cheating.md)): 스펙이 모호할 때 임의로 추측해 구현하지 않고 먼저 질문합니다. 주요 설계 선택 시 최소 **2가지 대안의 트레이드오프**를 비교하며, 실패한 테스트를 `.skip`/`@Disabled` 처리하거나 단언문을 약화시켜 통과시키는 행위를 절대 금지합니다.
* **보안 마스킹 및 과금 브레이크** ([security_and_cost.md](./00_Global_Guardrails/security_and_cost.md)): 시크릿 하드코딩을 금지하며, 공개 볼트에서도 안전하도록 트러블슈팅(`ERR-nnn`) 등 문서 작성 시 비밀번호·API 키·토큰·내부 IP를 반드시 **`<REDACTED>`로 마스킹**합니다. 유료 외부 API 대량 호출 및 DB 트랜잭션 내부의 외부 네트워크 동기 호출을 차단합니다.

### ② 에이전트 친화적 문서 작성 5대 표준 (`AGENTS.md`)
1. **최소 YAML Frontmatter**: `description`(언제 읽을지 1줄 조건), `layer`, `related`만 작성해 메타데이터 오버헤드를 줄입니다.
2. **표준 상대 경로 마크다운 링크 (`Wikilinks OFF`)**: `[[문서]]` 대신 `[문서](./file.md)`를 사용해 옵시디언, GitHub 웹 뷰어, 에이전트의 파일 읽기 도구 어디서든 링크가 깨지지 않습니다.
3. **고유 추적 ID 부여 (`REQ-001`, `DEC-001`, `ERR-001`)**: 에이전트가 수백 줄짜리 로그 파일을 다 읽지 않고 `grep -n "ERR-002"`로 필요한 단락만 정확히 발췌할 수 있습니다.
4. **`snake_case.md` 파일명 통일**: 운영체제·터미널 스크립트 간 공백 및 인코딩 문제를 원천 배제합니다.
5. **1파일 1주제 (Atomic Note)**: 도메인 단위로 파일을 분리해 필요한 스펙만 최소 토큰으로 로드합니다.

---

## 4. 사용 방법 (How to Use)

### Step 1. 볼트 복제 및 옵시디언 연결 (설정 0초)
1. 이 레포지토리 우측 상단의 **`Use this template`** (비공개/새 레포 생성 시 권장) 또는 **`Fork`**를 눌러 복제한 뒤 로컬에 클론합니다.
2. **Obsidian** 실행 → `폴더를 보관함으로 열기(Open folder as vault)` → 클론한 폴더를 선택합니다.
   * `.obsidian/app.json`에 이미 상대 경로 마크다운 링크 설정이 내장되어 있어 별도의 수동 설정이 필요 없습니다.

> **🇺🇸 영문 볼트 전환(선택)**: 내부 규칙과 템플릿까지 모두 영문으로 사용하고 싶다면 루트 경로에서 아래 명령어 한 줄만 실행하세요.
> - macOS / Linux: `cp -rf i18n/en/* .`
> - Windows (PowerShell): `Copy-Item -Path .\i18n\en\* -Destination . -Recurse -Force`

### Step 2. 새 프로젝트 생성 및 코드 레포지토리 연동
1. `90_Templates/_project_skeleton/` 폴더를 복사해 `10_Projects/<내-프로젝트명>/`으로 이름을 바꿉니다.
2. 단일 레포이든 백엔드(`server`)·프론트엔드(`web`) 분리형 멀티 레포이든, 아래처럼 같은 상위 폴더에 나란히 배치하면 상대 경로로 깔끔하게 연결됩니다.

```txt
workspace/
├── obsidian-agent-harness/            # 본 에이전트 하네스 볼트
├── my-service-server/                 # 백엔드 코드 레포지토리
└── my-service-web/                    # 프론트엔드 코드 레포지토리
```

3. 각 코드 레포지토리 루트의 `AGENTS.md`(또는 `CLAUDE.md`, `.cursorrules`)에 아래 스니펫을 추가해 에이전트의 진입점을 연결합니다.

```markdown
# Project Agent Instructions

작업 시작 전 반드시 아래 순서로 아키텍처 볼트의 문서를 먼저 확인하고 규칙을 준수한다.
1. 전역 헌법 및 가드레일: `../obsidian-agent-harness/AGENTS.md` 및 `../obsidian-agent-harness/00_Global_Guardrails/`
2. 현재 세션 상태 및 라우팅 목차: `../obsidian-agent-harness/10_Projects/<내-프로젝트명>/activeContext.md` 및 `00_MOC/project_moc.md`
3. 모든 문서를 한꺼번에 읽지 말고 현재 작업 도메인에 해당하는 L1/L2 문서만 선택 열람한다.
```

### Step 3. 실전 개발 4단계 프롬프트 예시

| 단계 | 에이전트에게 내리는 지시 예시 |
| :--- | :--- |
| **① 초기 세팅** | *"볼트의 `30_Agent_Playbooks/00_project_bootstrap.md` 절차에 따라 현재 코드 레포의 스택을 스캔하고 `10_Projects/my-app/01_Core_Rules/` 문서 초안과 `activeContext.md`를 채워줘."* |
| **② 설계 & Gate 1 감사** | *"`REQ-001` 구현을 위한 `plan.md`를 작성한 뒤, 코딩하기 전에 `01_gate1_plan_auditor.md` 기준으로 Read-Only 자체 감사를 수행해 PASS/REJECT 결과를 먼저 보고해줘."* |
| **③ 구현 & Gate 2 리뷰** | *"승인된 계획대로 구현하고 테스트를 실행해줘. 완료 후 `02_gate2_code_reviewer.md`와 `03_qa_test_agent.md` 기준으로 `git diff`와 스펙을 대조해 검증 결과를 알려줘."* |
| **④ 세션 종료 (토큰 초기화)** | *"새 세션으로 넘어가기 전에 `04_session_handoff_sop.md`의 4단계에 따라 스펙 동기화, `DEC/ERR` 기록, 그리고 `activeContext.md` 50줄 덮어쓰기를 수행해줘."* |

---

## 5. 효율을 극대화하는 운영 가이드 (Best Practices)

### 1. '개인 통합 볼트(1 볼트 = N 프로젝트)' vs '팀 전용 볼트' 구분 운영
* **혼자 여러 사이드 프로젝트를 진행할 때**: 프로젝트마다 이 레포를 매번 새로 Fork하지 마세요. 내 '개인 통합 볼트' **딱 1개**만 두고 `90_Templates/_project_skeleton`을 복사해 `10_Projects/프로젝트A`, `10_Projects/프로젝트B`처럼 폴더만 추가하며 운영하는 것이 훨씬 효율적입니다. 그래야 `20_Knowledge_Base/`의 기술 노트와 다듬어진 가드레일이 한곳에 복리로 축적됩니다.
* **팀 프로젝트·외주·회사 업무를 할 때**: 다른 개인 프로젝트 문서를 공유할 수 없는 협업 상황에서만 이 템플릿 레포를 새로 복제(`Use this template` → `Private`)해 해당 팀 전용 단독 볼트로 분리해 사용하세요.

### 2. 토큰이 다 차기 전에 끊어주는 '50줄 리셋 습관'
* 한 대화창에서 기능 3~4개를 연달아 시키면 에이전트의 판단력이 눈에 띄게 흐려집니다.
* **기능(또는 PR) 1개 단위가 끝날 때마다** `04_session_handoff_sop.md`를 실행해 `activeContext.md`를 50줄 이내로 깔끔히 덮어쓰고 **과감하게 대화를 초기화(새 세션 시작)** 하세요. 새 세션의 에이전트는 50줄짜리 `activeContext.md`만 읽고도 10초 만에 최상의 컨디션으로 작업을 이어받습니다.

### 3. 작성자와 감사자(Auditor) 분리로 확증 편향 원천 차단
* 중요한 도메인 로직이나 DB 스키마 변경 시에는 구현 계획을 세운 세션과 별개로 **서브에이전트(Subagent) 또는 새 읽기 전용 세션**에 `01_gate1_plan_auditor.md` / `02_gate2_code_reviewer.md`를 맡기세요. 자기가 짠 코드가 아니기 때문에 훨씬 날카롭게 설계 허점과 엣지 케이스를 잡아냅니다.

### 4. 실전 트러블슈팅의 지식 자산화 (`ERR-nnn` → `20_Knowledge_Base`)
* 모든 언어의 기초 문법을 미리 적어두려 하지 마세요. 대신 개발 중 실제로 피 보며 해결한 `ERR-nnn` 중 *"이건 다음 프로젝트에서도 또 겪겠다"* 싶은 알짜 원리만 일반화해 `20_Knowledge_Base/`로 승격시키면, 시간이 갈수록 누구도 따라올 수 없는 나만의 엔지니어링 자산이 됩니다.

---

## 6. 실전 프로젝트 적용 레퍼런스 (Real-World Showcase)

빈 템플릿이 실제 풀스택 프로젝트에서 어떻게 채워지고 운영되는지 궁금하다면, 본 아키텍처의 프로토타입으로 **멀티 레포 풀스택 + AI RAG 플랫폼(`Spring Boot` + `Nuxt 3` + `PostgreSQL pgvector` + `Redis`)** 5단계 로드맵을 완주한 아래 실전 볼트 사례를 참고하세요.

* 🔗 **실전 적용 쇼케이스**: [bonggyunjo/dev-obsidian-base (`10_Projects/roomora`)](https://github.com/bonggyunjo/dev-obsidian-base)

---

## License

This project is licensed under the [MIT License](./LICENSE). 누구나 자유롭게 Fork 및 복제하여 개인·상용 프로젝트 스타일에 맞게 수정해 사용할 수 있습니다.
