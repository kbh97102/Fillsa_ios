# 온보딩 화면 Figma QA · 2026-11-02

- Notion: [온보딩 화면 안나옴](https://app.notion.com/p/3ffe639fc7a4805db27dc6ee06e671be), ID `3ffe639f-c7a4-805d-b27d-c6ee06e671be`. 생성 2026-10-20 04:11 UTC, 마지막 수정 2026-10-31 07:05 UTC. 보고 전 2026-11-02 재조회: 본문 2블록, 댓글 2건, 첫 댓글 첨부 1개, 추가 페이지 없음.
- 기준 `stage` `2c99ab1`, 독립 브랜치 `codex/qa-20261101-onboarding`. [계획 Markdown](../screens/2026-11-02-onboarding-3ffe639f-plan.md) · [HTML](../screens/2026-11-02-onboarding-3ffe639f-plan.html) v1을 사용자 “v1 승인”으로 승인받았다. [AS-IS/TO-BE 보고서](2026-11-02-onboarding-3ffe639f-report.html).
- Figma 파일 https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. Light `3088:30089`, `3088:30215`, `3088:30412`; Dark `3110:31987`, `3110:32359`, `3110:32112`, 각 360×720pt. Light 1페이지 제목은 쉼표 없음, Dark 원본은 쉼표 있음. 사용자 승인으로 Notion 문구를 우선해 Dark 쉼표도 제거했다.
- 런타임: iPhone 17e / iOS 26.4.1 / 390×844pt, 페이지 1–3 Light/Dark, 상태바와 하단 포함. 수정 전/후 각각 6장 전체 캡처를 보존한다.

## 원본과 AS-IS

Notion 본문 체크 항목은 “로그인 후 바로 Home 화면 이동 → 신규 설치 후 온보딩 화면”이다. SooJi 2026-10-28 11:28 UTC 댓글은 iOS 세 화면 새 문구, 직전 화면 뒤로가기, “매일” 뒤 쉼표 제거를 요구한다. 첨부는 [제보 이미지](assets/qa-onboarding-3ffe639f-20261101/notion-comment-1.png)로 보존했다. 같은 댓글의 Android 항목은 iOS UI 기준으로 사용하지 않았다. 다영 이 2026-10-31 06:57 UTC 댓글은 새 설치 가이드 노출을 확인했고 로그인 후 재노출을 오류로 정정하며 새 설치→가이드→로그인→Home 순서를 밝혔다.

AS-IS Light [1](assets/qa-onboarding-3ffe639f-20261101/as-is-onboarding-light-1.png) · [2](assets/qa-onboarding-3ffe639f-20261101/as-is-onboarding-light-2.png) · [3](assets/qa-onboarding-3ffe639f-20261101/as-is-onboarding-light-3.png), Dark [1](assets/qa-onboarding-3ffe639f-20261101/as-is-onboarding-dark-1.png) · [2](assets/qa-onboarding-3ffe639f-20261101/as-is-onboarding-dark-2.png) · [3](assets/qa-onboarding-3ffe639f-20261101/as-is-onboarding-dark-3.png). 세 페이지 모두 고정 옛 제목만 나오고 Figma 설명은 없다. 뒤로가기와 건너뛰기는 같은 종료 콜백이었다. `SplashFeature`는 first-open을 가이드 전에 false로 기록했고, `AppFeature`는 로그인 성공 후 미완료 회원을 가이드로 보냈다.

## 컴포넌트별 최종 대조

| 컴포넌트 | Figma 기준 | TO-BE | 판정 |
|---|---|---|---|
| 진행바 | `3088:30091`, `3110:33733`, `3110:33738` | 1·2·3 페이지에 맞춰 기존 표시 유지 | 해당 요구 Pass |
| 제목·설명 | `3088:30713`, `3088:30714`, `3088:30727` | 3페이지 Light/Dark 새 문구, 설명, 공통 상단 위치 | 해당 요구 Pass |
| 뒤로가기 | `3088:30676`, `3088:30697`, `3088:30725` | 3→2→1, 첫 페이지 로그인으로 종료 | 동작 Pass |
| 앱 이미지 | `3110:31993`, `3110:32702`, `3110:33500` | 기존 Light/Dark 자산 유지 | 해당 요구 Pass |
| 하단 버튼 | 전체 프레임 | Dark 1·2는 연보라, 3은 보라로 Figma 색 보정 | 해당 요구 Pass |
| 진입 흐름 | Notion 최신 댓글 | 신규 설치→가이드→로그인→Home, 로그인 후 재노출 없음 | 단위 검증 Pass |
| 전체 조립 | 360×720pt 6개 전체 프레임 | 390×844pt 6개 전체 프레임 | **Blocked** |

## Figma와 실행 화면 증거

- Figma Light [1](assets/qa-onboarding-3ffe639f-20261101/figma-onboarding-light-1.png) · [2](assets/qa-onboarding-3ffe639f-20261101/figma-onboarding-light-2.png) · [3](assets/qa-onboarding-3ffe639f-20261101/figma-onboarding-light-3.png); Dark [1](onboarding-guide-dark-figma/page-1-figma.png) · [2](onboarding-guide-dark-figma/page-2-figma.png) · [3](onboarding-guide-dark-figma/page-3-figma.png).
- TO-BE Light [1](assets/qa-onboarding-3ffe639f-20261101/to-be-onboarding-light-1.png) · [2](assets/qa-onboarding-3ffe639f-20261101/to-be-onboarding-light-2.png) · [3](assets/qa-onboarding-3ffe639f-20261101/to-be-onboarding-light-3.png); Dark [1](assets/qa-onboarding-3ffe639f-20261101/to-be-onboarding-dark-1.png) · [2](assets/qa-onboarding-3ffe639f-20261101/to-be-onboarding-dark-2.png) · [3](assets/qa-onboarding-3ffe639f-20261101/to-be-onboarding-dark-3.png).

## 검증 차수

1. 수정 전: Figma 6개 전체 프레임과 시뮬레이터 AS-IS 6개를 확보. 옛 제목·설명 누락 확인. 로그인 성공 후 가이드 재노출은 `AppFeatureTests.test_loginSuccessOpensHomeWithoutRepeatingOnboarding`이 기존 코드에서 `onboardingGuide != main`으로 실패해 재현됐다. `/tmp/fiilsa-qa-20261102-onboarding-red.xcresult`.
2. 수정 후 1차: Splash/App/Guide TCA 단위 테스트 33건 통과, Light/Dark UI 테스트 4건 통과. 세 페이지 새 문구와 뒤로가기·건너뛰기 확인. `/tmp/fiilsa-qa-20261102-onboarding-unit.xcresult`, `/tmp/fiilsa-qa-20261102-onboarding-ui-1.xcresult`. Figma 대조에서 Dark 1·2 버튼 색이 기존 회색으로 남은 차이를 발견.
3. 수정 후 2차: Dark 1·2 버튼을 Figma 연보라/검정 글자, 3페이지를 보라/흰 글자로 보정. Dark 3페이지 캡처 UI 테스트 통과. 경계 조건 추가 후 단위 테스트 36건 통과, 0 실패. `/tmp/fiilsa-qa-20261102-onboarding-ui-dark-2.xcresult`, `/tmp/fiilsa-qa-20261102-onboarding-unit-2.xcresult`.

## 최종 조립 화면과 제한

- 기능과 승인된 문구·뒤로가기의 시뮬레이터 검증은 통과. 신규 설치/재로그인/저장 실패는 TCA 단위 테스트로 검증했고 실제 앱을 재설치해 실계정 로그인하는 E2E는 수행하지 않았다.
- 전체 화면 Figma 판정은 **Blocked**. Figma 360×720pt와 실행 기기 390×844pt의 프레임·시스템 바·safe area가 다르며 Dark 1페이지는 승인된 문구 예외가 있다. 같은 크기·상태에서 전체 프레임을 다시 비교해야 한다. 5차까지 억지로 Pass로 바꾸지 않는다.
- HTML 계획의 로컬 링크 13개와 미치환 토큰을 정적으로 확인했다. 브라우저 도구가 이 세션에서 사용 불가하여 HTML 자체의 넓은/좁은 화면 시각 점검은 하지 않았다.
