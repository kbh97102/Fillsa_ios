# Home 날짜 스크롤 Figma UI QA

- Notion: [Home > 날짜 영역 > 스크롤 필요](https://app.notion.com/p/Home-407e639fc7a48023a54fece5aa7bb156), ID `407e639f-c7a4-8023-a54f-ece5aa7bb156`. 보고 전 본문 0개, 댓글 1개, 추가 변경 없음 재확인.
- 계획: [Markdown](../screens/2026-11-01-home-date-scroll-407e639f-plan.md) · [HTML](../screens/2026-11-01-home-date-scroll-407e639f-plan.html), 사용자 “v1 승인”. 스크롤로 표시 주만 7일 이동하고 날짜 탭에서 명언 변경.
- 결과: [이슈 단독 AS-IS/TO-BE HTML](2026-11-01-home-date-scroll-407e639f-report.html). 기준 `stage` `2c99ab1`, 브랜치 `codex/qa-20261101-home-date`.

## Reference

- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X
- Target: Home Light `2929:13556`, Dark `3039:26518`, 주간 날짜 `3204:2435`, 월 선택 `2929:15667`.
- Full-frame reference: [Light](assets/qa-home-date-407e639f-20261101/figma-home-light.png), [Dark](assets/qa-home-date-407e639f-20261101/figma-home-dark.png), 각 360×821pt. 루트 배경·status bar·하단 영역 포함.
- Component reference: [주간 날짜](assets/qa-home-date-407e639f-20261101/figma-week-strip.png), 240×40pt.
- Runtime: iPhone 17e / iOS 26.4.1 / 390×844pt / `-ui-testing-home` fixture, Light·Dark. 동일 기기 크기의 iOS 런타임은 확보하지 못했다.
- AS-IS: [Light 전체 프레임](assets/qa-home-date-407e639f-20261101/as-is-home-light.png). TO-BE: [Light 초기](assets/qa-home-date-407e639f-20261101/to-be-home-light.png), [Light 이전 주](assets/qa-home-date-407e639f-20261101/to-be-home-older-week-light.png), [Dark 초기](assets/qa-home-date-407e639f-20261101/to-be-home-dark.png). 모두 crop 없는 전체 화면.
- Comparison method: 각 Figma 전체 프레임과 같은 색상 모드의 런타임 전체 프레임을 나란히 비교하고 날짜 영역을 확대 확인. 360×821pt 대 390×844pt이므로 전체 화면 픽셀 overlay·Pass 판정은 불가.
- Notion 제보: [댓글 첨부](assets/qa-home-date-407e639f-20261101/notion-comment-image.png).

## 기능 검증

| 검사 | 결과 | 증거 |
|---|---|---|
| 수정 전 Home 날짜 위치 UI 테스트 | 1 통과, 스크롤 검사는 없음 | `/tmp/fiilsa-qa-20261101-home-date-baseline.xcresult` |
| 새 스와이프 UI 테스트 수정 전 | 1 실패, 9일 미표시·16일 유지 | `/tmp/fiilsa-qa-20261101-home-date-red.xcresult` |
| 실제 날짜 줄 가로 드래그 | 통과. 10~16일 → 3~9일 → 복귀, 명언 유지, Dark 캡처 | `/tmp/fiilsa-qa-20261101-home-date-final-ui.xcresult` 및 저장한 TO-BE 전체 프레임 |
| 날짜 버튼 탭 회귀 | 통과. 캐시된 15일·14일 버튼 탭 시 해당 명언으로 변경, 로딩 오버레이 없음 | `/tmp/fiilsa-qa-20261101-home-date-tap-regression.xcresult` |
| 전체 단위 테스트 | 145건 중 142 통과, 3 실패. 실패는 별도 `SessionPersistenceTests`의 Keychain `unhandledStatus(-34018)` | `/tmp/fiilsa-qa-20261101-home-date-unit-suite.xcresult` |
| Home 단위 테스트만 재실행 | xcresult 기준 35 통과, 0 실패. `xcodebuild`는 종료 코드 65를 반환했으나 결과 번들의 `result`는 `Passed` | `/tmp/fiilsa-qa-20261101-home-date-home-unit.xcresult` |

## Component inventory

| Component | Figma node | Target state | Final result |
|---|---|---|---|
| 월 선택 | `2929:15667` | Light/Dark, 날짜 줄 제스처와 분리 | 안정된 캡처에서 아이콘·`2026.08` 표시. 소스 변경 없음. 크기 차이로 부분 통과 |
| 주간 날짜 | `3204:2435` | 초기 오늘 오른쪽 끝, 완료/선택, 이전·다음 주 | 기능 통과. 7일 이동과 명언 유지 확인. 240pt 기준보다 넓은 런타임 기기에서 간격이 늘어나 시각 부분 통과 |
| 전체 Home | `2929:13556`, `3039:26518` | 두 색상 모드, 전체 프레임 | **Blocked**. 크기 360×821pt 대 390×844pt, Figma의 하단 광고 영역이 현재 iOS 런타임에 없음 |

## Validation rounds

### Round 1 · 2026-11-01

| Scope | Difference | Fix | Result |
|---|---|---|---|
| 주간 날짜 Light 초기/이전 주 | 버튼·완료 아이콘·선택 상태는 Figma 구조 유지. 날짜 간격은 기기 폭 차이로 더 큼 | 표시 주 TCA 상태와 가로 드래그 적용 | 기능 Pass, 시각 부분 통과 |
| 월 선택 Dark | 즉시 캡처에서는 내용이 비었지만 안정 후 캡처에는 Figma와 같은 아이콘·날짜 표시 | 캡처 전 0.5초 대기. 앱 UI 변경 불필요 | 부분 통과 |
| 전체 Home Light/Dark | 크기 차이. Figma의 하단 `AD`·광고 문구가 런타임에 없음. 시스템 chrome와 하단 배치도 다름 | 동일 크기 iOS 대상과 광고 상태 필요. 날짜 스크롤 밖의 UI는 이 이슈에서 수정하지 않음 | **Blocked** |

각 이미지는 crop 없는 전체 프레임이다. [Figma Light](assets/qa-home-date-407e639f-20261101/figma-home-light.png) ↔ [런타임 Light](assets/qa-home-date-407e639f-20261101/to-be-home-light.png), [Figma Dark](assets/qa-home-date-407e639f-20261101/figma-home-dark.png) ↔ [런타임 Dark](assets/qa-home-date-407e639f-20261101/to-be-home-dark.png)를 루트 배경·status/navigation chrome·아이콘까지 비교했다. 동일 크기 조건이 없어 시각 Pass를 선언하지 않는다. 2~5차 코드 수정을 통해 해결할 수 있는 날짜 컨트롤 차이는 확인되지 않았다.

## Final assembled-screen result

- Full-frame reference/capture comparison: 위 Light/Dark 전체 프레임 쌍, 나란히 비교.
- Final runtime capture: [Light 초기](assets/qa-home-date-407e639f-20261101/to-be-home-light.png), [Light 이전 주](assets/qa-home-date-407e639f-20261101/to-be-home-older-week-light.png), [Dark 초기](assets/qa-home-date-407e639f-20261101/to-be-home-dark.png).
- Result: **Blocked** (전체 조립 화면 Figma 최종 수용). 승인된 날짜 스크롤 기능은 UI 테스트 통과.
- Remaining differences: 기준/런타임 크기 30×23pt 차이, 광고 영역과 하단 배치 차이, 폭에 따른 날짜 간격 차이.

## 2026-11-03 시뮬레이터 재검증

- Computer Use의 Simulator 접근이 거부되어 `xcodebuild`/XCTest로 iPhone 17e iOS 26.4.1 앱을 새로 빌드·실행했다. `HomeUITests.testHomeWeekSwipeShowsOlderDaysWithoutChangingQuote` **1건 통과, 0 실패**. 결과: `/tmp/fiilsa-qa-20261103-home.xcresult`.
- 새 전체 캡처: [Light 초기](assets/qa-home-date-407e639f-20261101/recheck-20261103-home-light.png) → [Light 이전 주](assets/qa-home-date-407e639f-20261101/recheck-20261103-home-older-week-light.png), [Dark 초기](assets/qa-home-date-407e639f-20261101/recheck-20261103-home-dark.png). 직접 확인 결과 10~16일에서 3~9일로 이동했고 명언은 그대로였다. Dark 월 선택과 날짜도 보인다.
- 조립 화면의 Figma 판정은 기존과 같이 **Blocked**다. 기준 360×821pt와 실행 390×844pt 및 하단 광고 상태가 달라 전체 일치를 확인할 수 없다.
