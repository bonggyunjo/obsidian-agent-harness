---
description: 비밀키 유출 방지, 공개 문서 내 민감정보 마스킹(<REDACTED>), 과금 안전장치를 정의한 보안 규칙.
layer: L0
---

# Security & Cost Guardrails (보안 및 비용 안전장치)

코드 레포지토리와 옵시디언 문서 볼트 양쪽에서 보안 사고 및 예상치 못한 과금을 막기 위한 절대 수칙이다.

---

## 1. 시크릿 및 인증 정보 보호 (Secret Hygiene)
- API Key, DB 비밀번호, JWT Secret, 개인키 등을 소스 코드나 마크다운 문서에 절대 하드코딩하지 않는다. 반드시 환경 변수(`.env`) 또는 시크릿 매니저로 분리하고 `.env.example`에는 빈 키 이름만 남긴다.
- 인증·인가 검증 시 클라이언트가 보낸 헤더나 요청 바디의 `userId`/`role` 값을 그대로 신뢰하지 않고, 반드시 서버 측 검증된 세션/토큰 주체(Principal)로부터 식별자를 추출한다.

## 2. 문서 기록 시 민감정보 마스킹 (`<REDACTED>` Rule)
- 이 볼트가 Public 레포지토리로 운영될 수 있음을 항상 전제한다.
- 트러블슈팅(`ERR-nnn`), 의사결정(`DEC-nnn`), 성능 로그 기록 시 에러 스택트레이스나 설정 예시에 포함된 **실제 비밀번호, 토큰 원문, API Key, 내부 비공개 IP/도메인, 개인정보는 반드시 `<REDACTED>` 또는 플레이스홀더(`<DB_HOST>`)로 치환**해 기록한다.
- 볼트 커밋 전 `scripts/validate_harness.ps1`(Windows) 또는 `scripts/validate_harness.sh`(macOS/Linux)를 실행해 시크릿 패턴 잔존 여부를 자동 검증한다.

## 3. 비용·인프라 안전 브레이크 (Cost & Infrastructure Brake)
- 외부 유료 API(LLM·임베딩·문자·결제 등) 대량 호출 스크립트 실행, 무한 재시도 루프, 클라우드 유료 리소스 프로비저닝, 실제 결제 연동 테스트 등 **금전적 비용이 발생할 수 있는 작업은 임의로 실행하지 않고 즉시 중단 후 사용자 승인을 받는다.**
- 핵심 DB 트랜잭션 내부에 외부 네트워크/LLM API 동기 호출을 묶어 커넥션 풀이 고갈되는 구조를 만들지 않는다.

---

## Related
- [AGENTS.md](../AGENTS.md)
- [02_gate2_code_reviewer.md](../30_Agent_Playbooks/02_gate2_code_reviewer.md)
- [04_session_handoff_sop.md](../30_Agent_Playbooks/04_session_handoff_sop.md)
