# [가이드 페이지] `0.onboarding_guide`

## 2026-11-02 Notion QA · 계획 v1 승인

- Notion: [온보딩 화면 안나옴](https://app.notion.com/p/3ffe639fc7a4805db27dc6ee06e671be), ID `3ffe639f-c7a4-805d-b27d-c6ee06e671be`.
- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. Light 전체 `3088:30089`, `3088:30215`, `3088:30412`; Dark 전체 `3110:31987`, `3110:32359`, `3110:32112`. 모두 360×720pt.
- 대상 컴포넌트: Light 진행바 `3088:30091` / `3110:33733` / `3110:33738`; 제목·설명 `3088:30713` / `3088:30714` / `3088:30727`; 뒤로가기 `3088:30676` / `3088:30697` / `3088:30725`; 앱 이미지 `3110:31993` / `3110:32702` / `3110:33500`; 마지막 버튼 각 전체 프레임.
- 대상 상태: 신규 설치 첫 진입, 페이지 1·2·3, Light/Dark, 뒤로가기·건너뛰기·다음·완료. Figma Light 1페이지 제목은 쉼표 없는 “매일 나를 위한 문장을 만나요.”이고 Dark 1페이지 Figma 원본에는 쉼표가 있다. 사용자 계획 v1 승인에 따라 Dark도 쉼표를 제거했다.
- 관련 [Markdown 계획 v1](2026-11-02-onboarding-3ffe639f-plan.md) · [HTML 계획 v1](2026-11-02-onboarding-3ffe639f-plan.html) · [QA 기록](../design-qa/2026-11-02-onboarding-3ffe639f-qa.md). 사용자 “v1 승인”으로 기존 2026-10-25 정책 대신 최신 Notion 흐름을 적용한다.

### 컴포넌트 분해 · 이번 이슈

| 컴포넌트 | Figma 노드 | 책임 | 대상 상태 | 검증 상태 |
|---|---|---|---|---|
| 진행바 | `3088:30091`, `3110:33733`, `3110:33738` | 현재 1·2·3 페이지 | Light/Dark | 수정 전 캡처 확보 |
| 제목·설명 | `3088:30713`, `3088:30714`, `3088:30727` | 페이지별 신규 문구와 동일한 상단 위치 | 3페이지 | 수정 전 옛 문구 확인 |
| 뒤로가기·건너뛰기 | `3088:30676`, `3088:30697`, `3088:30725` | 이전 페이지/가이드 종료 | 1·2·3 페이지 | 계획 승인 대기 |
| 앱 이미지 | `3110:31993`, `3110:32702`, `3110:33500` | 화면별 Figma 원본 자산 | 3페이지 Light/Dark | 기존 자산 보존 |
| 조립 화면 | Light/Dark 전체 6개 노드 | 상태바·safe area·하단 버튼 포함 | 6개 상태 | 계획 승인 대기 |

## 2026-10-25 노출 정책 (2026-11-02 승인 정책으로 대체)

- 설치 후 첫 로그인 성공 시 기존 3페이지 가이드 표시. 완료·건너뛰기는 동일한 영구 완료 기록을 남긴다.
- 로그아웃·세션 만료·계정 전환으로 완료 기록을 지우지 않는다. 가이드 도중 앱 종료 시 다음 회원 진입 때 계속 안내한다.
- 컴포넌트/Light·Dark 기준은 아래 Figma 참조를 유지한다. 진입, 완료, 건너뛰기, 재로그인, 미로그인 접근을 검증한다.
- QA: [2026-10-25 iOS QA](../design-qa/2026-10-25-ios-qa.md)

## 회원 전용 전환 — 이전 구현 (2026-10-11)

프로덕션 스플래시는 이 가이드로 이동하지 않는다. 비회원 시작 액션을 제거했고, UI 테스트 fixture에서 가이드를 건너뛰거나 마쳐도 미로그인 상태라면 로그인 화면으로 이동한다. 기존 가이드 화면과 fixture는 보존한다. [검증 기록](../design-qa/2026-10-11-member-only-qa.md).

## Figma UI 기준

- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3088-30089
- 대상 프레임/노드: `0.onboarding_new_01` (`3088:30089`), `0.onboarding_new_02` (`3088:30215`), `0.onboarding_new_03` (`3088:30412`)
- 대상 기기/프레임 크기: 360×720, light mode, guide pages 1–3
- 검증 상태: Round 1 full-frame RED — the runtime root used `#FFEFCC`, while all three Figma frames use `#FFFFFF`. Round 2 captured all three guide pages with a white runtime root, but final assembled-frame acceptance is Blocked because the available iPhone 17 Pro capture is 402×874 points (1206×2622 pixels), not the Figma 360×720 target, and existing content/copy geometry diverges outside this correction’s scope.
- 기준 이미지: full-frame Figma PNGs, including the white root surface, status bar, safe areas, and home indicator — `../design-qa/2026-08-29-onboarding-guide-page-{1,2,3}-figma.png` (360×720)
- QA 기록: [2026-08-29-onboarding-guide-assets-qa.md](../design-qa/2026-08-29-onboarding-guide-assets-qa.md)

### Dark mode extension (2026-08-29)

- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3110-31987
- Target frames/nodes: `0.onboarding_guide01` (`3110:31987`), `0.onboarding_guide02` (`3110:32359`), `0.onboarding_guide03` (`3110:32112`); dark `app_visual` nodes `3110:32587`, `3088:30233`, `3110:33268`
- Target device/frame: 360×720, dark mode, guide pages 1–3; Figma root `#212121`, primary-container `#424242`.
- Reference images: [`page-1-figma.png`](../design-qa/onboarding-guide-dark-figma/page-1-figma.png), [`page-2-figma.png`](../design-qa/onboarding-guide-dark-figma/page-2-figma.png), [`page-3-figma.png`](../design-qa/onboarding-guide-dark-figma/page-3-figma.png) (each full frame, including Figma status/home chrome).
- Verification status: focused dark UI test and direct Figma exports are verified; assembled full-frame result is Blocked because the available 402×874 runtime target and retained copy/layout do not exactly match the 360×720 Figma frames.
- QA record: [2026-08-29-onboarding-guide-dark-mode-qa.md](../design-qa/2026-08-29-onboarding-guide-dark-mode-qa.md)

### 컴포넌트 분해

| 컴포넌트 | Figma 노드 | 책임 | 조립 위치 | 검증 상태 |
|---|---|---|---|---|
| GuidePhoneMock page 1 | `3110:31993` (`app_visual`) | Home guide screenshot asset | `OnboardingGuideImageSection` page 0 | asset compilation passed |
| GuidePhoneMock page 2 | `3110:32702` (`app_visual`) | List guide screenshot asset | `OnboardingGuideImageSection` page 1 | asset compilation passed |
| GuidePhoneMock page 3 | `3110:33500` (`app_visual`) | Calendar guide screenshot asset | `OnboardingGuideImageSection` page 2 | asset compilation passed |
| Guide full-frame surface | `3088:30089`, `3088:30215`, `3088:30412` | White root background behind all guide content and iOS chrome | `OnboardingGuideView` | root color partial pass; exact assembled-frame comparison Blocked |
| Dark GuidePhoneMock pages 1–3 | `3110:32587`, `3088:30233`, `3110:33268` | Figma-exported dark illustrations selected by asset-catalog luminosity appearance | `OnboardingGuideImageSection` pages 0–2 | partial pass: focused runtime captures |
| Dark guide root / primary-container | `3110:31987`, `3110:32359`, `3110:32112` | `#212121` root with `#424242` guide buttons | `OnboardingGuideView` | partial pass: focused runtime captures; assembled frame Blocked |

## 기능

- Home / List / Calendar 화면의 가이드 이미지가 순차적으로 노출된다.

## 버튼

| 버튼 | 동작 |
|------|------|
| 건너뛰기 | 완료를 기록한 뒤 로그인으로 이동. 복원된 회원 세션은 Home |
| 다음 | 다음 가이드 화면으로 이동 |
| 필사 시작하기 | 완료를 기록한 뒤 로그인으로 이동. 복원된 회원 세션은 Home |
| 뒤로가기 | 2·3페이지는 직전 가이드 페이지, 1페이지는 완료 기록 후 로그인 |
