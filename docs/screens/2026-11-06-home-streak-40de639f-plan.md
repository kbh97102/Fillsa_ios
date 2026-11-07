# 4번 · Home 선택 날짜의 연속필사 불꽃 · 계획 v2

## 2026-11-07 추가 조사 및 수정 범위

- [Notion 연속필사 기획](https://www.notion.so/293e639fc7a480089621fa884d2d00c0)은 그날의 오늘의 문장을 당일 완료한 날짜만 연속필사로 정의한다. [월간 API](https://www.notion.so/28de639fc7a4808c894bdfbf80b77f39)의 `memberQuotes[].todayCompleted`가 이 값이며 `completed`는 일반 완료다. 주간 API에는 `todayCompleted`가 없다. 아래 v1의 주간 `completed`/`state`를 불꽃 근거로 삼은 설계는 잘못됐으므로 교체한다.
- 대상 Figma는 Light [`2929:13556`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-13556), Dark [`3039:26518`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3039-26518), 주간 날짜 [`3204:2435`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3204-2435). [전체 Light](../design-qa/assets/2026-11-06-home-streak-40de639f/figma-home-light.png) · [전체 Dark](../design-qa/assets/2026-11-06-home-streak-40de639f/figma-home-dark.png) · [컴포넌트](../design-qa/assets/2026-11-06-home-streak-40de639f/figma-week-strip.png). Dark 선택 날짜도 흰 원·보라 테두리·짙은 숫자인데 현재 iOS는 회색 원·흰 숫자다.
- `HomeFeature`에 기존 `CalendarUseCases.loadMonth`를 연결한다. 현재 보이는 7일이 걸친 달의 월간 데이터를 조회해 `todayCompleted` 날짜만 불꽃 집합으로 만든다. 주간 응답은 명언 카드용으로 유지한다. 월별 캐시와 진행 중 요청을 기록해 중복 조회를 피하고, 실패 시 완료를 추정하지 않는다. 타이핑 후 Home 재생성 경로는 새 월간 값을 읽는다.
- `HomeWeekStrip`의 선택 스타일은 두 모드 모두 Figma의 흰 원·보라 테두리·짙은 숫자로 고친다. 선택+완료 불꽃은 사용자 승인 조합 그대로 유지한다. 대상 상태는 선택/비선택×당일 완료/미완료, Light/Dark, 월 경계와 주간 이동이다.
- 검증: 주간 일반 완료와 월간 당일 완료가 서로 다를 때 불꽃은 후자만 따르는 리듀서 테스트, 월 경계 두 달 조회, Light/Dark 날짜 컴포넌트와 전체 화면 캡처 비교. Figma 360×821과 시뮬레이터 크기·광고 차이는 별도 Blocked로 기록한다. [QA](../design-qa/2026-11-06-home-streak-40de639f-qa.md) 및 [HTML 보고서](../design-qa/2026-11-07-home-streak-40de639f-report.html)를 갱신한다.

## 이전 v1 기록

## 선택·승인 기록

- Notion: [Home > 날짜 영역 > 연속필사 표시안됨](https://app.notion.com/p/Home-40de639fc7a4803ca620ed225eba2a24), page ID `40de639f-c7a4-803c-a620-ed225eba2a24`; 마지막 수정 2026-11-03 10:26 UTC. `Not started` / `중간` / iOS·Android / 기능 / Home.
- 선택·승인: 사용자 “ios 전부”로 이슈 선택 후 12건 계획을 모두 본 뒤 2026-11-07 “진행”이라고 답했다. 이 계획의 iOS 범위와 Figma에 없는 선택+완료 조합을 **흰 선택 원+기존 상단 불꽃**으로 표시하는 제안을 승인한 것으로 기록한다. 이후 “2번의 이슈는 들어오면 안 돼”는 2번 알림만 제외하므로 4번은 유지한다. [HTML 계획](2026-11-06-home-streak-40de639f-plan.html) · [QA 기록](../design-qa/2026-11-06-home-streak-40de639f-qa.md) · [AS-IS/TO-BE 보고서](../design-qa/2026-11-07-home-streak-40de639f-report.html).

## 원문·Figma·수정 전 근거

- Notion 본문 0개. SooJi의 2026-11-03 10:26 UTC 댓글: “대상 : iOS/Android (라이트/블랙)\n당일 연속필사를 한 경우, 불꽃 표시가 나타나지 않고 있습니다!” [제보 당시 Dark 전체 화면](../design-qa/assets/2026-11-06-home-streak-40de639f/notion-comment-attachment.png), 1170×2532px. 화면 헤더는 `2일`, 29·30·31·2일은 불꽃, 선택된 3일은 불꽃이 없다. 첨부만으로 3일의 API 완료 값은 판독할 수 없다.
- Figma 파일: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. 대상 전체 Light [`2929:13556`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-13556) / Dark [`3039:26518`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3039-26518), 각각 360×821. [Light](../design-qa/assets/2026-11-06-home-streak-40de639f/figma-home-light.png) · [Dark](../design-qa/assets/2026-11-06-home-streak-40de639f/figma-home-dark.png) 전체 기준에 루트·status bar·하단 탭·광고 영역이 포함된다. [주간 날짜 `3204:2435`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3204-2435)의 [컴포넌트 기준](../design-qa/assets/2026-11-06-home-streak-40de639f/figma-week-strip.png)은 완료 날짜 10·11의 보라 원과 상단 불꽃, 선택된 오늘 16의 흰 원과 보라 테두리를 보여준다.
- Figma에서 **선택됨+완료됨 조합은 발견하지 못했다**. 아래 조합 표시 방식은 Figma에서 직접 읽은 값이 아니라 Notion 요구를 구현하기 위한 **제품 제안**이다. 사용자가 이 계획을 명시적으로 승인하면 해당 예외 상태에 대한 승인으로 기록한다. 다른 Figma 노드가 있다면 그 기준으로 계획을 갱신한다.
- 수정 전 리비전 `c11ac42568cc82d24a60bfbd6be2428ba1263870`. 해당 날짜 완료 상태의 현재 런타임 캡처는 아직 없다. 제보 첨부는 현재 빌드 재현 화면으로 간주하지 않는다.

## 원인 분석과 변경 전 흐름

- `HomeFeature`는 회원 주간 응답의 `completed == true` 또는 `state == "done"`인 날짜를 `completedWritingDates`에 넣는다. 헤더의 연속일 수는 별도의 `StreakClient.getCurrentCount()` 결과다. 따라서 헤더 `2일`만으로 선택 날짜 3일의 완료 여부를 증명할 수 없다.
- `HomeWeekStripDayState.resolve(isSelected:isCompleted:)`는 선택을 먼저 판정한다. `HomeWeekStrip`은 `.completed`인 날짜에만 상단 불꽃을 그린다. **완료 데이터가 있는 선택 날짜도 불꽃이 숨는 코드 경로는 확인**했다. 제보 당시의 실제 서버 완료 데이터는 확보하지 못했다.
- 이슈가 날짜 완료 데이터 미전달로 재현되면 별도의 API/캐시 원인이며 단순 표시 수정으로 완료 처리하지 않는다. 완료 데이터와 UI 렌더를 분리해 검사한다.

## 해결 설계 / TO-BE

1. **권장안·승인할 제품 상태:** 날짜의 선택 여부는 원·테두리·텍스트 색을 결정하고, 완료 여부는 상단 불꽃을 독립적으로 결정한다. 선택되었고 완료된 날짜는 Figma의 선택된 흰 원·보라 테두리를 유지하면서, Figma 완료 날짜의 기존 18pt 불꽃을 같은 상단 위치에 표시한다. 선택되지 않은 완료 날짜와 미완료 선택 날짜의 현재 모양은 유지한다.
2. `HomeFeature`는 서버 주간 완료 날짜 집합을 계속 소유한다. `HomeWeekStrip`만 표시 조건을 `isComplete(date)`로 분리한다. 새 TCA 상태·액션·효과나 API 계약은 필요 없다. Android MVI로 보면 ViewModel이 보유한 완료 날짜와 선택 날짜를 Compose에서 서로 독립적으로 렌더링하는 것과 같다.
3. 실패·경계: 주간 조회 실패/완료 데이터 없음이면 불꽃을 추측해 표시하지 않는다. 과거 날짜를 선택해도 완료 값이 있으면 불꽃을 표시한다. 주간 스크롤로 새 응답이 오면 새 날짜의 완료 값만 반영한다. 헤더 연속일 수와 날짜별 완료는 서로 다른 데이터로 유지한다.
4. 대안은 `selectedCompleted` 네 번째 상태를 추가하는 것인데, 기존 선택 원 모양을 그대로 쓰고 불꽃만 독립 표기하면 필요 없는 상태·분기가 늘어난다. 날짜를 완료 스타일의 보라 원으로 바꾸는 방식은 선택 스타일을 잃으므로 채택하지 않는다.
5. 8번 Home 한영변환 이슈와 같은 전체 화면을 공유하지만 날짜 컴포넌트 외의 터치 영역·명언 카드는 수정하지 않는다. 공통 화면 변경 이후 8번의 기능·시각 기준은 별도로 재검증한다.

## 변경 순서와 범위

1. 기존 `HomeWeekStrip` 호출자와 `HomeWeekStripDayState` 사용처를 확인한 뒤, 선택+완료 입력에서 불꽃이 없는 현상을 테스트/런타임 fixture로 재현하고 AS-IS 전체 화면을 캡처한다.
2. `Fiilsa/Presentation/Home/HomeFigmaComponents.swift`의 불꽃 표시 조건만 완료 여부에 연결한다. 원·테두리·텍스트의 선택 우선순위는 유지한다. 필요하면 기존 `HomeFeatureTests`와 `HomeUITests` 중 의미 있는 한 곳에 선택+완료 및 미완료 경계 검사를 추가한다.
3. Figma 주간 날짜 컴포넌트 → Light/Dark 전체 Home 순서로 최대 5차 비교한다. `docs/screens/2_home.md`, 독립 QA·보고서, `docs/development-progress.md`를 실제 결과로 갱신한다. Android 코드는 변경하지 않는다.

## 검증·완료 조건

- 동일한 완료 날짜 집합에서 선택+완료는 선택 원 위에 불꽃, 선택+미완료는 선택 원만, 비선택+완료는 보라 완료 원과 불꽃으로 표시된다. 서버 완료 값이 없는 날짜에는 불꽃이 없어야 한다.
- `xcodebuild test -project Fiilsa.xcodeproj -scheme Fiilsa -destination 'platform=iOS Simulator,id=9B78ECEC-FE02-4E25-982B-B323D537030C' -only-testing:FiilsaTests/HomeFeatureTests`와 해당 UI fixture를 실행한다. 실제 주간 응답에서 문제 날짜의 `completed`/`state`를 확인할 수 없으면 원 제보 데이터 조건은 미검증으로 둔다.
- Figma 기준과 같은 상태·크기로 Light/Dark 전체 런타임 캡처를 비교하고 컴포넌트·전체 화면의 차수별 증거를 QA에 기록한다. 현재 Figma 360×821과 시뮬레이터 390×844 차이를 무시해 Pass로 판정하지 않는다. 전체 캡처가 불가능하면 `Blocked`다.
- 선택+완료 조합은 Figma에 없는 상태이므로 **사용자가 위 표시 방식을 승인해야 수정 가능**하다. 승인이 없으면 계획만 보존한다.

## 위험·복구·판단 사항

- 완료 데이터가 잘못 들어오면 불꽃을 잘못 보여줄 수 있으므로 헤더 일수로 완료를 추론하지 않는다. 기존 사용자 필사 데이터는 쓰거나 삭제하지 않는다.
- 복구는 이 이슈의 날짜 불꽃 조건 변경만 되돌린다. 다른 선택 이슈의 변경은 보존한다.
- 사용자 판단: 선택+완료 날짜를 **흰 선택 원+상단 불꽃**으로 표시하는 제안은 모든 계획을 본 뒤의 “진행”으로 승인받았다. Figma에 직접 정의된 상태는 없으므로 전체 시각 수용은 여전히 별개다.

## 실행 결과 · 2026-11-07

- 선택+완료 16일을 고정한 Light/Dark 전체 화면에서 수정 전 불꽃 누락을 확인했다. `HomeWeekStrip`의 불꽃 조건 한 줄을 완료 데이터 기준으로 바꾸고 동일 입력 UI 테스트를 RED 0/1 → GREEN 1/1로 확인했다.
- Home 단위+UI 회귀 56건 중 55건 통과. 기존 기록과 같은 스트릭 툴팁 화살표 위치 검사 1건 실패. 원 제보 당시 완료 API 값은 확인되지 않았다.
- 날짜 컴포넌트는 승인된 조합으로 부분 통과. 전체 Home은 Figma 360×821pt와 실행 390×844pt, 광고 영역 차이 및 Figma 조합 상태 부재로 최종 수용 Blocked. Notion 변경 없음.
