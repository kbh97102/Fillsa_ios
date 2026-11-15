# 1번 Calendar 월간 집계 List 이동 제거 · iOS QA

## 출처와 환경

- Notion [캘린더 > List 화면 이동가능](https://app.notion.com/p/List-414e639fc7a480dd9646ceccc8c954cb), page ID `414e639f-c7a4-80dd-9646-ceccc8c954cb`. Android 저장소의 계획 v1을 사용자 `ㄱㄱ`로 승인.
- Figma [Calendar](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-13366): Light 전체 `2985:21952`/통계 `2987:23057`, Dark 전체 `3039:24906`/통계 `3039:25035`. 기준 전체 프레임 [Light](assets/ios-qa-preplan-2026-10-09/figma-calendar-incomplete.png) · [Dark](assets/calendar-figma/2026-09-20/calendar-no-handwriting-3039-24906-reference.png), 각 360×816pt.
- 실제 실행: iPhone 17e Simulator, iOS 26.5, 390×844pt/1170×2532px, `ui-testing-calendar`, Light/Dark, `no-writing` fixture, 월 집계 하트 2·필사 3. 실제 사용자 계정/API는 사용하지 않았다.
- 기준 리비전 `1aaa3e5892b9095fc11897545a0c76435528b020`; 기존 Xcode UI state 및 2026-11-08 산출물은 보존했다.

## AS-IS → TO-BE

- 수정 전 `CalendarCountSection`의 하나의 `Button`이 두 집계를 감싸고 `CalendarFeature.countTapped` → `quoteListSelected` → `AppFeature` List 탭 전환으로 이어졌다. [수정 전 Light 전체 화면](assets/2026-11-15-calendar-list-414e639f/ios-asis-light.png)은 390×844pt fixture다.
- [수정 전 XCTest 로그](artifacts/2026-11-15-calendar-list-414e639f/ios-asis-ui-test.log): 같은 회귀 테스트에서 Light 하트/불꽃, Dark 하트/불꽃 **4회 모두 List 이동으로 실패**. 제보 당시 [Notion 첨부](../../../../AndroidStudioProjects/Fillsa/docs/design-qa/assets/2026-11-15-calendar-list-414e639f/notion-1.png)는 별도 원본이다.
- 수정 후 표시용 `HStack`만 남기고 `countTapped`/delegate/수신 분기를 제거했다. [수정 후 Light](assets/2026-11-15-calendar-list-414e639f/ios-tobe-light.png) · [Dark](assets/2026-11-15-calendar-list-414e639f/ios-tobe-dark.png) 전체 화면을 확보했다. Light 수정 전/후 PNG의 SHA-256은 둘 다 `c78d9c10267adcca01c7d344cf28273342f26faddd71544304fba54e8c0b3d2a`로 시각 결과가 픽셀 단위로 같다.

## 검증 결과 · 2026-11-15 KST

| 항목 | 명령/절차 | 실제 결과 | 증거 |
|---|---|---|---|
| 하트·불꽃 탭, Light/Dark | `xcodebuild test ... -only-testing:FiilsaUITests/CalendarUITests/testMonthlyCountsDoNotOpenListInBothAppearances` | 수정 전 Fail 4/4 → 수정 후 Pass 4/4; Calendar 유지 | [AS-IS 로그](artifacts/2026-11-15-calendar-list-414e639f/ios-asis-ui-test.log) · [TO-BE 로그](artifacts/2026-11-15-calendar-list-414e639f/ios-tobe-ui-test.log) |
| Calendar 명언 카드 Home 이동 | `testNoWritingQuoteCardTopEdgeNavigatesHomeInBothAppearances` | Pass Light/Dark | [회귀 로그](artifacts/2026-11-15-calendar-list-414e639f/ios-regression-ui-test.log) |
| List 화면 별도 fixture | `testLightCardsFillTheTwoColumnGridBetweenHorizontalInsets` | Pass; List 화면 자체 유지 | [회귀 로그](artifacts/2026-11-15-calendar-list-414e639f/ios-regression-ui-test.log) |
| 빌드 | `xcodebuild ... -scheme Fiilsa ... build` 및 위 XCTest 빌드 | Pass | XCTest 로그 |

## 컴포넌트 → 전체 화면 · Round 1

| 범위 | 비교와 실제 결과 | 판정 |
|---|---|---|
| Light `CalendarCountSection` `2987:23057` | 하트·불꽃 16pt 및 숫자/정렬은 수정 전후 PNG 동일. 입력만 제거 | 기능 Pass, 시각 부분 확인 |
| Dark `CalendarCountSection` `3039:25035` | [Dark 런타임 전체](assets/2026-11-15-calendar-list-414e639f/ios-tobe-dark.png)에 수치 표시, 탭 2회 후 Calendar 유지 | 기능 Pass, 시각 부분 확인 |
| 전체 Light/Dark Calendar | Figma는 360×816pt, Simulator는 390×844pt. 기존 날짜·시스템 surface와 Dark 미필사 캐릭터 표현 차이도 남음 | 최종 Figma Blocked |

## 최종 판정과 남은 항목

- **기능 수정 Pass:** 동일 UI 테스트에서 수정 전 4회 실패, 수정 후 4회 통과. 명언 카드 Home과 List fixture 회귀 2/2 통과. 별도 List 경로는 유지했다.
- **전체 Figma 화면 Blocked:** 화면 크기가 다르고 기존 시각 차이가 남아 전체 프레임 일치를 주장하지 않는다. 실계정/0건 집계와 물리 iPhone은 이번 fixture 검증 범위 밖이다.
