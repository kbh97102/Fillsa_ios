# Fillsa 기획서

필사(Fillsa) 앱의 전체 기획 문서.  
화면별 상세 기획은 `docs/screens/` 하위 파일에서 관리한다.

## 2026-11-15 · Notion Calendar 월간 집계 List 이동 QA

- 1번 `414e639f…54cb`: 사용자 계획 v1 승인 후 iOS/Android의 하트·불꽃 집계를 표시 전용으로 바꿨다. [Calendar 화면 문서](screens/3_calendar.md) · [iOS QA](design-qa/2026-11-15-calendar-list-414e639f-qa.md). 기능 검증 통과, 전체 Figma 수용은 Blocked, Notion 상태는 변경하지 않았다.

---

## 주요 기능 목록

| # | 기능명 | 설명 |
|---|--------|------|
| 1 | 필사 사진 업로드 | 종이에 필사한 내용을 사진으로 업로드 가능 |
| 2 | 타이핑 필사 | 사용자가 직접 명언을 따라 타이핑 가능 |
| 3 | 명언 제공 | 하루 한 문장씩 명언 제공 (랜덤 or 주제별) |
| 4 | 위젯 제공 | 앱 외 다른 화면에 명언 자동 표시 (잠금화면, 알림바 등) |
| 5 | 기록 저장 | 필사한 내용을 모아볼 수 있는 다이어리 기능 |
| 6 | 달력 요약 기능 | 필사한 내용을 달력 형태로 제공하여 한 달 단위로 기록 요약 |
| 7 | 명언 즐겨찾기 | 좋아하는 명언을 즐겨찾기로 저장하고 나중에 다시 확인 |
| 8 | 명언 언어별 제공 | 명언을 언어별로 제공 (한국어, 영어 등) |
| 9 | 명언 사진 저장 | 명언을 다양한 사이즈의 이미지 파일로 저장하여 사진 앱에 저장 |
| 10 | 명언 저자 정보 제공 | 저자에 대한 위키백과 링크 제공 |
| 11 | SNS 공유 | 필사한 내용을 SNS (인스타그램, 카카오톡 등) 공유 가능 |
| 12 | 푸시 알림 | 매일 필사를 독려하는 알림 제공 |
| 13 | 간편 로그인 | 구글, 카카오톡 간편 로그인 기능 제공 |
| 14 | 필사 감상평 | 필사 후 감상평을 추가하여 기록에 저장 |

---

## 화면별 기획 문서

> 각 화면의 상세 기획(기능 명세, API, 상태 정의)은 아래 파일에서 관리한다.

| 파일 | 화면 |
|------|------|
| [common.md](screens/common.md) | 공통 UI (헤더, 하단 바, 광고 영역) |
| [0_onboarding.md](screens/0_onboarding.md) | 랜딩 페이지 (알림 허용) |
| [0_onboarding_guide.md](screens/0_onboarding_guide.md) | 가이드 페이지 |
| [1_login.md](screens/1_login.md) | 온보딩 / 로그인 |
| [1_login_member_only_followup_implementation_plan.md](screens/1_login_member_only_followup_implementation_plan.md) | 회원 화면 진입·세션 종료 후속 계획 |
| [1_login_guest_cleanup_implementation_plan.md](screens/1_login_guest_cleanup_implementation_plan.md) | 비회원 화면·저장 분기 정리 계획 |
| [2_home.md](screens/2_home.md) | Home (명언, 타이핑, 사진, 공유) |
| [3_calendar.md](screens/3_calendar.md) | Calendar |
| [4_list.md](screens/4_list.md) | List (목록, 상세, 메모) |
| [5_mypage.md](screens/5_mypage.md) | My Page |
| [5_1_notice.md](screens/5_1_notice.md) | 공지사항 |
| [5_2_inform.md](screens/5_2_inform.md) | 알림 설정 / 회원 탈퇴 |
| [5_3_theme.md](screens/5_3_theme.md) | 테마 (V2) |

---

## 개발 작업 문서

| 파일 | 내용 |
|------|------|
| [ui-redesign-workflow.md](ui-redesign-workflow.md) | Figma 단일 기준 UI 개발·컴포넌트별 검증·최대 5회 수정 절차 |
| [ios-development-plan.md](ios-development-plan.md) | iOS 전환 개발 계획과 Clean Architecture/TCA 레이어 기준 |
| [unfinished-features.md](unfinished-features.md) | 미완성 기능과 구현 우선순위 추적 |
| [async/README.md](async/README.md) | Swift 비동기 처리 학습 로드맵 |
| [async/basics.md](async/basics.md) | Swift 비동기 처리 기초 상세 설명 |
| [async/interview.md](async/interview.md) | Swift 비동기 처리 면접 질문과 심화 주제 |
| [tca-learning-roadmap.md](tca-learning-roadmap.md) | TCA 학습 로드맵 |

---

## API 문서

- [api_overview.md](api_overview.md) — 전체 API 목록 (endpoint, 인증 구분, 화면 연결)

---

## 참고

- UI의 화면 구조, 문구, 자산, 상태, 상호작용이 불명확한 경우 대상 Figma 프레임/노드를 기준으로 삼는다.
- 모든 UI 작업은 [Figma 기반 UI 개편 워크플로우](ui-redesign-workflow.md)를 따른다.
