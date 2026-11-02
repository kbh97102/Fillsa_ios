# 온보딩 화면 안나옴 · 이슈별 해결 설계와 계획 v1

## 선택과 승인 기록

- Notion: [온보딩 화면 안나옴](https://app.notion.com/p/3ffe639fc7a4805db27dc6ee06e671be), ID `3ffe639f-c7a4-805d-b27d-c6ee06e671be`. 상태 `In progress`, 우선순위 `중간`, iOS UI, 마지막 수정 `2026-10-31 07:05 UTC`. 본문 2블록과 댓글 2건을 2026-11-02 재조회했다.
- 사용자 선택: “명확한 4가지만 먼저 진행하자”의 세 번째 이슈. 사용자 답변 **“v1 승인”**으로 이 계획을 승인받았다. 승인 범위는 새 설치→가이드→로그인→Home, 1페이지 뒤로가기→로그인, Dark 1페이지 쉼표 제거를 포함한다. 다음 행동은 이 브랜치에서만 구현·검증하는 것이다.
- 기준: `stage` `2c99ab1`, 독립 브랜치 `codex/qa-20261101-onboarding`. 다른 QA 브랜치 변경을 포함하지 않는다. 수정 전 화면 3개 캡처와 Figma 3개 Light 프레임을 확보했다.

## Notion 원문과 정책 충돌

- 본문 체크된 할 일은 “로그인 후 바로 Home 화면 이동 → 신규 설치 후 온보딩 화면”이다. 2026-10-28 SooJi 댓글의 iOS 요청은 (1) 세 화면 리뉴얼 문구 적용, (2) 뒤로가기에서 Home이 아니라 직전 화면으로 이동, (3) “매일” 뒤 쉼표 제거다. 같은 댓글의 Android 항목은 iOS UI 결정 근거로 사용하지 않는다.
- 2026-10-31 다영 이 댓글은 신규 설치 시 가이드 노출은 확인했고, **로그인 성공 후 가이드가 다시 뜨는 것**을 오류라고 밝혔다. 의도한 순서는 **신규 설치 → 온보딩 3페이지 → 로그인 → Home**이다.
- 기존 [가이드 화면 문서](0_onboarding_guide.md)와 [개발 진행](../development-progress.md)은 2026-10-25 사용자 확정 정책을 “설치 후 첫 로그인 성공 → 가이드 → Home”으로 기록한다. 최신 Notion 댓글은 이 정책을 뒤집는다. 사용자 계획 승인이 이 변경에 대한 새 결정을 뜻하도록 명시한다.
- Figma Light 1페이지 제목 `3088:30101`은 쉼표 없는 “매일 나를 위한 문장을 만나요.”이다. 기존 Dark [전체 프레임 `3110:31987`](../design-qa/onboarding-guide-dark-figma/page-1-figma.png)에는 “매일, 나를 위한…”으로 쉼표가 남아 있다. 쉼표 제거는 Figma Dark 원본과 다른 **Notion 문구 수정 요청**이며, v1 승인 시 Dark 예외도 승인받는 범위로 한다.

## 기준 이미지와 수정 전 재현

- Figma 파일: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. Light 전체 `3088:30089`, `3088:30215`, `3088:30412`; Dark 전체 `3110:31987`, `3110:32359`, `3110:32112`, 각 360×720pt. Light 기준 [1](../design-qa/assets/qa-onboarding-3ffe639f-20261101/figma-onboarding-light-1.png) · [2](../design-qa/assets/qa-onboarding-3ffe639f-20261101/figma-onboarding-light-2.png) · [3](../design-qa/assets/qa-onboarding-3ffe639f-20261101/figma-onboarding-light-3.png). Dark 기준 [1](../design-qa/onboarding-guide-dark-figma/page-1-figma.png) · [2](../design-qa/onboarding-guide-dark-figma/page-2-figma.png) · [3](../design-qa/onboarding-guide-dark-figma/page-3-figma.png).
- Figma 페이지별 제목·설명: ① “매일 나를 위한 문장을 만나요.” / “잠시 멈추고 오늘의 질문에 답변하는 시간을 가져요.” ② “한 글자씩 내 속도로 필사해요.” / “한글과 영어 문장을 바꿔가며 필사할 수 있어요.” ③ “꾸준히 필사하여 기록을 쌓아요.” / “달력에서 필사, 좋아요, 연속기록을 확인할 수 있어요.”
- 컴포넌트: 상단 진행바 Light `3088:30091`, `3110:33733`, `3110:33738`; 문구 묶음 `3088:30713`, `3088:30714`, `3088:30727`; 뒤로가기 `3088:30676`, `3088:30697`, `3088:30725`; 이미지 `3110:31993`, `3110:32702`, `3110:33500`; 하단 버튼과 전체 프레임. 상세 역할은 [화면 문서](0_onboarding_guide.md), 차수 기록은 [QA](../design-qa/2026-11-02-onboarding-3ffe639f-qa.md).
- iPhone 17e / iOS 26.4.1 / 390×844pt 수정 전 Light [1](../design-qa/assets/qa-onboarding-3ffe639f-20261101/as-is-onboarding-light-1.png) · [2](../design-qa/assets/qa-onboarding-3ffe639f-20261101/as-is-onboarding-light-2.png) · [3](../design-qa/assets/qa-onboarding-3ffe639f-20261101/as-is-onboarding-light-3.png), Dark [1](../design-qa/assets/qa-onboarding-3ffe639f-20261101/as-is-onboarding-dark-1.png) · [2](../design-qa/assets/qa-onboarding-3ffe639f-20261101/as-is-onboarding-dark-2.png) · [3](../design-qa/assets/qa-onboarding-3ffe639f-20261101/as-is-onboarding-dark-3.png). 세 페이지 모두 상단에 “필사, 이렇게 사용하면 편리해요🖋️”만 나오고 Figma 설명이 없다. 기존 UI 테스트로 6장 모두 재현했다.
- 코드 확인: `OnboardingGuideIndicatorSection`이 고정 옛 제목을 표시한다. `OnboardingGuideView`는 뒤로가기와 건너뛰기에 모두 `finish`를 연결한다. `SplashFeature.resolveDestination`은 최초 실행 플래그를 가이드 전에 false로 기록하고 로그인 여부만으로 진입을 선택한다. `AppFeature`는 로그인 성공 후 `checkOnboarding()`을 호출해 완료 전 회원을 가이드로 보낸다. 이 호출 흐름이 제보의 로그인 후 재노출을 설명한다.

## 권장 해결 설계 · TO-BE

**진입 흐름:** 새 설치이고 가이드 미완료이면 Splash가 가이드로 이동한다. 가이드에서 건너뛰기 또는 마지막 “필사 시작하기”를 누르면 완료를 영구 기록하고 로그인 화면으로 이동한다. 로그인 성공은 가이드를 다시 열지 않고 Home으로 이동한다. 이미 가이드를 완료한 재실행·로그아웃·계정 전환은 가이드 없이 로그인 또는 Home으로 간다. 가이드 도중 앱을 종료하면 다음 시작 때 가이드를 다시 연다. 세션이 이미 복원된 신규 설치는 가이드 후 Home으로 간다. 로그인 세션을 일부러 지우거나 재로그인을 강제하지 않는다.

**뒤로가기:** 2페이지는 1페이지, 3페이지는 2페이지로 간다. 1페이지에는 이전 가이드 페이지가 없고 Splash로 돌아가면 즉시 같은 가이드로 재진입하므로, 1페이지 뒤로가기는 가이드를 종료하고 로그인 화면으로 이동한다. 건너뛰기와 같은 영구 완료 기록을 남긴다. 이 첫 페이지 처리는 Figma에 화면 전환이 명시되지 않은 제품 동작이므로 v1 승인에 포함한다.

**문구와 레이아웃:** Light/Dark 세 페이지에서 위 Figma 제목·설명을 상단 공통 위치에 표시한다. Dark 1페이지의 쉼표도 Notion 최신 문구대로 제거한다. 기존 앱 이미지 리소스, 진행바, 하단 버튼은 재사용하고 Figma 360×720pt의 제목 y=115, 설명 y=149, 이미지 y=195, 버튼 y=641을 컴포넌트 기준으로 맞춘다. Android 화면·자산은 UI 근거로 사용하지 않는다.

**상태와 책임:** `SplashFeature`는 first-open/완료/세션 상태를 읽고 가이드·로그인·Home 목적지만 결정한다. `AppFeature`는 목적지와 완료 저장 효과를 담당한다. 새 `OnboardingGuideFeature`는 현재 페이지, 다음·뒤로·건너뛰기·시작 액션과 종료 delegate를 관리한다. `OnboardingGuideView`와 문구/이미지 하위 뷰는 상태를 렌더한다. TCA의 State/Action/Reducer는 Android MVI의 UI state/event/ViewModel 처리에 해당한다. `SessionClient`는 기존 UserDefaults 기반 첫 실행/완료 계약을 재사용한다.

**실패·경계 조건:** 완료 기록 저장 실패 시 로그인으로 이동하지 않고 가이드에 남겨 재시도한다. 최초 실행 조회 실패 시 기존 안전한 로그인 경로를 사용하며 Home을 열지 않는다. 비회원이 가이드를 마쳐도 Home을 열지 않는다. 늦은 완료 응답이 로그아웃 이후 Home을 열지 못하도록 현재 화면과 세션을 확인한다.

대안 1은 로그인 뒤 가이드를 유지하고 문구·뒤로가기만 고치는 것이다. 기존 사용자 확정 기록은 지키지만 최신 Notion의 핵심 재노출 오류를 해결하지 못한다. 대안 2는 첫 실행 여부 대신 가이드 완료 플래그만으로 진입하는 것이다. 예전 설치에서 미완료 플래그인 사용자가 다시 가이드를 보게 되어 “신규 설치 시” 범위를 벗어날 수 있다. 권장안은 기존 플래그 두 개를 함께 사용한다.

## 파일별 변경 순서와 검증

1. `SplashFeature.swift` / `SplashFeatureTests.swift`: 신규 설치·완료·세션 조합을 목적지로 분기하고 첫 실행 기록을 가이드 완료 후에만 닫는다. 실패 시 로그인 fallback을 검증한다.
2. `AppFeature.swift` / `AppView.swift` / `AppFeatureTests.swift`: 가이드 진입·완료·로그인 성공 경로를 분리한다. 회원 상태 가드와 완료 저장 실패 동작을 검증한다.
3. `OnboardingGuideFeature.swift`, `OnboardingGuideView.swift`, `OnboardingGuideIndicatorSection.swift`, `OnboardingGuideImageSection.swift`: 페이지 상태를 TCA로 이동하고 Figma 페이지별 제목·설명과 뒤로가기 동작을 적용한다. 첫 페이지·중간 페이지·마지막 페이지를 각각 검사한다.
4. `OnboardingGuideUITests.swift`: 수정 전 조건을 같은 시뮬레이터에서 재실행한다. 세 페이지 Light/Dark 전체 캡처, 문구·쉼표·뒤로가기·건너뛰기·로그인 후 Home 경로를 확인한다.
5. [가이드 화면 문서](0_onboarding_guide.md), [랜딩 문서](0_onboarding.md), [개발 진행](../development-progress.md), [QA](../design-qa/2026-11-02-onboarding-3ffe639f-qa.md)를 실제 결과로 갱신하고 이 이슈만의 AS-IS/TO-BE HTML을 작성한다.

UI는 하위 문구·진행바·이미지·버튼을 먼저 비교하고 Light/Dark 6개 전체 프레임을 최대 5차까지 대조한다. 360×720pt와 390×844pt 크기 차이 또는 잔여 배치 차이가 있으면 전체 화면을 `Blocked`로 기록한다. CLI 시뮬레이터·XCTest만 사용하고 Computer 권한은 요청하지 않는다.

## 위험과 사용자 결정

- **승인할 결정:** 기존 2026-10-25 “첫 로그인 후 가이드” 기록을 최신 Notion의 “신규 설치 후 가이드 → 로그인 → Home”으로 바꾼다. 첫 페이지 뒤로가기는 로그인으로 종료한다. Dark 1페이지 쉼표는 Figma 원본과 다르게 제거한다.
- 완료 저장 시점이 바뀌면 기존 설치의 미완료 기록이 남을 수 있다. first-open 플래그로 신규 설치만 가이드를 띄우고 재로그인 회귀 테스트로 보호한다.
- 코드 변경은 독립 브랜치에 한정한다. 승인된 범위 외의 UI나 다른 QA 이슈는 수정하지 않는다.
