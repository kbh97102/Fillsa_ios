# 온보딩 화면 Figma QA · 계획 v1 검토 대기

- Notion: [온보딩 화면 안나옴](https://app.notion.com/p/3ffe639fc7a4805db27dc6ee06e671be), ID `3ffe639f-c7a4-805d-b27d-c6ee06e671be`. 2026-11-02 재조회: 본문 2블록, 댓글 2건, 첫 댓글 이미지 1개.
- 기준 `stage` `2c99ab1`, 독립 브랜치 `codex/qa-20261101-onboarding`. [계획 Markdown](../screens/2026-11-02-onboarding-3ffe639f-plan.md) · [HTML](../screens/2026-11-02-onboarding-3ffe639f-plan.html) v1은 승인 전이다.
- Figma 파일 https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. Light `3088:30089`, `3088:30215`, `3088:30412`; Dark `3110:31987`, `3110:32359`, `3110:32112`, 360×720pt. 첫 화면 제목 Light는 쉼표 없음, Dark 원본은 쉼표 있음. Notion의 쉼표 제거 요청은 사용자 승인 전 미적용.
- 런타임: iPhone 17e / iOS 26.4.1 / 390×844pt, 페이지 1–3, Light/Dark. 수정 전 UI 테스트 둘 다 통과하며 총 6장 캡처. 기존 테스트는 페이지 표시만 확인하고 리뉴얼 문구·뒤로가기 흐름은 검증하지 않는다.

## 컴포넌트 목록

| 컴포넌트 | Figma 노드 | 수정 전 관찰 | 현재 판정 |
|---|---|---|---|
| 진행바 | `3088:30091`, `3110:33733`, `3110:33738` | 1·2·3 페이지 진행 표시 | 기준 보존, 재검증 예정 |
| 제목·설명 | `3088:30713`, `3088:30714`, `3088:30727` | 옛 제목 고정, 설명 없음 | Fail |
| 뒤로가기 | `3088:30676`, `3088:30697`, `3088:30725` | 세 페이지 모두 가이드 종료 | Fail |
| 앱 이미지 | `3110:31993`, `3110:32702`, `3110:33500` | Light/Dark 기존 자산 표시 | 기준 보존, 재검증 예정 |
| 새 설치 흐름 | 전체 6개 프레임과 Notion 댓글 | 로그인 성공 후 가이드 재노출 | Fail |
| 조립 화면 | Light/Dark 전체 6개 | Figma 360×720pt / 런타임 390×844pt | 최종 검증 전 |

## 수정 전 증거

- Figma Light [1](assets/qa-onboarding-3ffe639f-20261101/figma-onboarding-light-1.png) · [2](assets/qa-onboarding-3ffe639f-20261101/figma-onboarding-light-2.png) · [3](assets/qa-onboarding-3ffe639f-20261101/figma-onboarding-light-3.png); Dark [1](onboarding-guide-dark-figma/page-1-figma.png) · [2](onboarding-guide-dark-figma/page-2-figma.png) · [3](onboarding-guide-dark-figma/page-3-figma.png).
- AS-IS Light [1](assets/qa-onboarding-3ffe639f-20261101/as-is-onboarding-light-1.png) · [2](assets/qa-onboarding-3ffe639f-20261101/as-is-onboarding-light-2.png) · [3](assets/qa-onboarding-3ffe639f-20261101/as-is-onboarding-light-3.png), Dark [1](assets/qa-onboarding-3ffe639f-20261101/as-is-onboarding-dark-1.png) · [2](assets/qa-onboarding-3ffe639f-20261101/as-is-onboarding-dark-2.png) · [3](assets/qa-onboarding-3ffe639f-20261101/as-is-onboarding-dark-3.png).
- Light UI 테스트 `/tmp/fiilsa-qa-20261102-onboarding-as-is.xcresult`, Dark `/tmp/fiilsa-qa-20261102-onboarding-as-is-dark.xcresult`. 별도 기능 재현은 코드와 기존 `AppFeatureTests.test_firstLoginShowsGuideAndCompletionSurvivesAnotherLogin`의 현행 기대값으로 확인했다.

## 검증 차수와 최종 결과

계획 승인 후 각 컴포넌트와 전체 Light/Dark 프레임을 최대 5차까지 대조한다. 현 단계는 설계·계획 검토 대기이며 구현·TO-BE 판정은 없다.

HTML 계획은 상대 링크 13개 모두 존재하고 미치환 템플릿 토큰이 없는 것을 정적으로 확인했다. 브라우저 도구가 이 세션에서 사용 불가하여 HTML의 넓은/좁은 화면 시각 점검은 하지 않았다. 앱 화면 증거는 CLI 시뮬레이터 UI 테스트로 확보했다.
