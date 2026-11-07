# 4번 Home 선택 날짜 불꽃 Figma UI QA · 부분 통과

## 2026-11-07 · 실기기 실제 API 검증

- 대상: iPhone 15 Pro / iOS 26.7.1, 실제 로그인 계정, 앱 1.0.6(11). 테스트 시작 전 월간 API `200` 응답에서 오늘 `2026-11-07`의 `completed=false`, `todayCompleted=false`를 확인했다.
- iOS 앱 UI 자동화로 Home 카드 → 필사 화면을 열고, 화면에 나온 오늘 문장을 끝까지 입력한 뒤 `저장하기`를 눌렀다. `연속 필사 완료!` 팝업, 확인 후 Home의 `home.weekFlame.2026-11-07` 표시가 모두 통과했다. 재실행해도 같은 불꽃이 보인다. [실기기 Home 전체 캡처](assets/2026-11-06-home-streak-40de639f/live-home-2026-11-07-iphone15pro.png).
- 앱 재실행 후 실제 월간 API `200` 응답에서 오늘 `completed=true`, `todayCompleted=true`를 확인했다. 콘솔에서는 날짜·완료 값·HTTP 상태만 추출했으며 인증 헤더와 응답 원문은 보고서에 넣지 않았다.
- 이 검증은 **오늘의 실제 완료 흐름**을 증명한다. 2026-11-03 원 제보 당시 서버 값 및 Figma에 없는 선택+완료 조합의 픽셀 수용 판정은 여전히 알 수 없다.

## 2026-11-07 · v2 당일 완료 데이터·Dark 선택 원 검증

- Notion 근거: [연속필사 기획](https://www.notion.so/293e639fc7a480089621fa884d2d00c0)의 “오늘의 문장 당일 완료”, [월간 API](https://www.notion.so/28de639fc7a4808c894bdfbf80b77f39)의 `todayCompleted`. 주간 `completed`/`state`는 일반 완료이며 불꽃 근거가 아니다. 아래 v1 기록의 주간 완료 기준은 교체됐다.
- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. 대상 Light 전체 `2929:13556`, Dark 전체 `3039:26518`, 날짜 `3204:2435`, 선택 `3204:2439`, 완료 `3204:2445`. [Light 360×821 기준](assets/2026-11-06-home-streak-40de639f/figma-home-light.png) · [Dark 360×821 기준](assets/2026-11-06-home-streak-40de639f/figma-home-dark.png) · [날짜 240×40 기준](assets/2026-11-06-home-streak-40de639f/figma-week-strip.png). 각 전체 기준에 status bar, 루트, 탭, 광고 영역 포함.
- 실행 대상: iPhone 17e / iOS 26.4.1 QA 시뮬레이터, 390×844pt, Light/Dark, 선택 2026-08-16. 완료 날짜 10·11, 선택 16의 당일 완료 true/false fixture. 크롭 없는 전체 캡처: [Light 미완료](assets/2026-11-06-home-streak-40de639f/v2-states-attachments/3BBDA885-9104-47EA-8400-94D1C702903D.png) · [Dark 미완료](assets/2026-11-06-home-streak-40de639f/v2-states-attachments/B4A6ABCD-3C8C-4CDB-A09E-B0EC885DFA4F.png) · [Light 완료](assets/2026-11-06-home-streak-40de639f/v2-states-attachments/4ED52045-2557-4FA1-B587-11BA24BE46F1.png) · [Dark 완료](assets/2026-11-06-home-streak-40de639f/v2-states-attachments/0AB49419-CB71-4301-A016-A0441DF2B136.png). Figma 전체와 실행 전체를 원본 비율로 나란히 육안 비교했다.

### 컴포넌트·전체 비교, 1차

| 범위 | Figma와 실제 비교 | 결과 |
|---|---|---|
| 날짜 `3204:2435`, Light/Dark | 비선택 완료 10·11은 보라 원·흰 숫자·불꽃, 미완료 12~15는 투명 원. 선택 미완료 16은 두 모드 모두 흰 원·보라 테두리·짙은 숫자·불꽃 없음. 이전 Dark 회색 원이 흰 원으로 보정됨. | 보이는 날짜 컴포넌트 부분 통과 |
| 선택+완료 16 | 흰 원·보라 테두리 위 기존 불꽃. Figma에는 이 조합이 없으며 사용자가 승인한 조합. | 동작 확인, Figma 직접 수용 대상 없음 |
| 조립된 Home 전체 | 실행 390×844pt와 Figma 360×821pt, 광고 영역 차이. status bar/하단 탭 포함한 전체를 대조. | Blocked. 날짜 외 화면은 이 이슈 범위에서 변경하지 않음 |

- TCA 리듀서 테스트: 주간 일반 완료 true/월간 당일 완료 false인 10일에는 불꽃 날짜가 없고, 반대인 11일에는 들어가는 검사 통과. 월 경계 7일에서 두 달 월간 조회 검사 통과. Home 전체 테스트 최종 실행 통과. 반복 실행에서 주간 API 요청 테스트가 정적 요청 스트림의 이전 실행 데이터를 읽던 문제는 테스트 시작 시 스트림을 초기화해 해결했다.
- UI 테스트: 선택 미완료/완료 × Light/Dark 4상태 캡처 및 선택 날짜 불꽃 존재 조건 1/1 통과. 실제 계정의 2026-11-03 제보 당시 `todayCompleted` 값은 확보되지 않았다.
- 최종 판정: 날짜 데이터 연결과 Dark 선택 원 수정은 구현·부분 검증 완료. Figma에 없는 선택+완료 조합과 전체 화면 크기·광고 차이 때문에 전체 화면 최종 수용은 **Blocked**. 1차에서 이번 범위의 추가 불일치는 발견하지 않아 2~5차 수정은 진행하지 않았다. [HTML 보고서](2026-11-07-home-streak-40de639f-report.html).

## 이전 v1 기록

## Reference

- Notion: [40de639f](https://app.notion.com/p/Home-40de639fc7a4803ca620ed225eba2a24), [제보 Dark 전체 첨부](assets/2026-11-06-home-streak-40de639f/notion-comment-attachment.png) 1170×2532px. 이 이미지는 현재 빌드 AS-IS가 아니다.
- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X
- Target nodes: Light 전체 `2929:13556`, Dark 전체 `3039:26518`, 주간 날짜 `3204:2435`, 완료 날짜 `2929:17161`/`3204:2445`, 선택 날짜 `3204:2439`.
- Full-frame reference images: [Light](assets/2026-11-06-home-streak-40de639f/figma-home-light.png), [Dark](assets/2026-11-06-home-streak-40de639f/figma-home-dark.png), 각 360×821; status bar·하단 탭·광고 포함. [날짜 줄](assets/2026-11-06-home-streak-40de639f/figma-week-strip.png) 240×40.
- Runtime target: iPhone 17e / iOS 26.4.1 QA 시뮬레이터, 390×844pt·1170×2532px, Light/Dark. 고정 데이터: 선택 2026-08-16 + 완료 `2026-08-10`, `11`, `16`; `-ui-testing-home-selected-completed` fixture.
- Runtime full-frame captures: 수정 전 [Light](assets/2026-11-06-home-streak-40de639f/red-attachments/14962E8D-3C2B-47F3-B030-9EC2E4AC194D.png) · [Dark](assets/2026-11-06-home-streak-40de639f/red-attachments/A6FB601D-8EED-42B2-8DCD-CB43C23C3996.png); 수정 후 [Light](assets/2026-11-06-home-streak-40de639f/green-attachments/704B0395-FBA2-4537-90EA-82DF1A1F3263.png) · [Dark](assets/2026-11-06-home-streak-40de639f/green-attachments/069DACF7-05C6-49AE-9B22-AF75D7A1F202.png). 모두 status bar·루트·탭 포함, 크롭 없음.
- Crop / comparison method: Figma 360×821pt 전체와 런타임 390×844pt 전체를 원본 비율로 나란히 육안 대조. 날짜 줄은 각각 전체 캡처 속 동일 영역에서 비교했다. 동일 크기 픽셀 overlay는 하지 않았다. Figma에는 선택+완료 조합 자체가 없다.
- 승인: 사용자가 12건 계획을 보고 “진행”이라고 답해 [계획 v1](../screens/2026-11-06-home-streak-40de639f-plan.md)의 “흰 선택 원+기존 상단 불꽃” 제안을 승인한 것으로 기록했다. 이후 사용자는 2번 이슈만 범위에서 제외했다. 4번은 유지한다.
- Notion 2026-11-07 05:48 UTC 재조회: `Not started`, 본문 0개. SooJi 2026-11-03 10:26 UTC 댓글 “대상 : iOS/Android (라이트/블랙)\n당일 연속필사를 한 경우, 불꽃 표시가 나타나지 않고 있습니다!” 및 HEIC 첨부 1개. 원문 변경 없음. [원본 첨부 PNG](assets/2026-11-06-home-streak-40de639f/notion-comment-attachment.png)는 제보 당시 화면이며 이번 AS-IS가 아니다.

## Component inventory

| Component | Figma node | Target state | Current result |
|---|---|---|---|
| 완료 날짜 | `2929:17161`/`3204:2445` | 비선택+완료 | Light/Dark에서 기존 보라 원+18pt 불꽃 유지, 부분 통과 |
| 선택 날짜 | `3204:2439` | 선택+미완료 | 흰 원+보라 테두리 기준 유지, 별도 실행 입력 미검증 |
| 선택+완료 | Figma 조합 없음 | 승인된 흰 선택 원+기존 상단 불꽃 | Light/Dark 실행에서 표시 확인, Figma 직접 수용 불가 |
| 전체 Home | `2929:13556`/`3039:26518` | Light/Dark | 전체 캡처 확보, Figma 360×821pt/실행 390×844pt·광고 영역 차이로 Blocked |

## Validation rounds

### Round 1 · 수정 전 재현

| Scope | Difference | Fix | Result |
|---|---|---|---|
| 날짜 줄 Light/Dark | 완료 10·11의 불꽃은 있지만, 완료 데이터에 포함된 선택 16에는 불꽃 없음. 코드가 `.selected`를 우선 판정한 뒤 `.completed`에만 이미지를 그림 | 선택 원 스타일은 보존하고 불꽃 조건만 `isComplete(day)`로 바꿈 | [RED 결과](assets/2026-11-06-home-streak-40de639f/red-summary.json) 0/1, 전체 캡처 2개에서 결함 육안 확인 |
| 전체 Home | Figma는 360×821pt 및 광고 영역, 런타임은 390×844pt이고 광고 영역이 다름 | 날짜 외 기존 화면은 수정하지 않음 | 전체 화면 수용 Blocked |

### Round 2 · 수정 후 재검증

| Scope | Difference | Fix | Result |
|---|---|---|---|
| 날짜 줄 Light/Dark | 선택 16의 흰 원·보라 테두리를 유지하면서 기존 18pt 불꽃이 상단에 표시됨. 비선택 완료 10·11도 그대로 | 추가 수정 없음 | [GREEN 결과](assets/2026-11-06-home-streak-40de639f/green-summary.json) 1/1, 전체 캡처 2개와 Figma 날짜 줄 나란히 비교 시 승인된 조합 부분 통과 |
| 전체 Home | 프레임·광고 영역 차이, Figma에 선택+완료 조합 부재 | 추가 수정 없음 | Blocked. 3~5차 수정 라운드 불필요 |

## 기능·회귀

- `HomeWeekStrip` 호출자 `HomeDateControls`는 같은 `completedWritingDates`와 선택 날짜를 전달한다. 새 API·TCA 상태 변경 없음. `FiilsaApp` UI 테스트 fixture에서만 16일 완료 값을 추가한다. 날짜별 접근성 식별자는 테스트 관찰용이며 보이는 UI는 바꾸지 않는다.
- [Home 단위+UI 회귀 결과](assets/2026-11-06-home-streak-40de639f/regression-summary.json): 56건 중 55건 통과. 실패 1건 `HomeUITests.testStreakTooltipArrowIsAnchoredToStatusButton()`의 화살표 위치 82pt vs 90.33pt는 기존 2026-11-03 기록에도 있는 다른 컴포넌트의 불일치다. 이번 불꽃 수정 성과나 회귀로 단정하지 않는다.
- 제보 당시 API의 선택 날짜 `completed`/`state` 값은 확인할 수 없다. 완료 데이터가 없는 경우는 불꽃을 표시하지 않으며, 원 제보의 데이터 누락 여부는 미확정이다.

## Final assembled-screen result

- Full-frame reference/capture comparison: 위 Light/Dark Figma 전체와 전후 런타임 전체를 나란히 대조했다. crop 없음.
- Final runtime capture: 위 green Light/Dark 전체 PNG.
- Result: **날짜 컴포넌트 부분 통과, 조립 화면 Blocked / 이슈 미완료.** 선택+완료 조합은 사용자 승인 제안이며 Figma 직접 상태가 아니다. 기기 크기와 광고 영역 차이 및 툴팁 기존 불일치가 남는다. [독립 AS-IS/TO-BE 보고서](2026-11-07-home-streak-40de639f-report.html).
