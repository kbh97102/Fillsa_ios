# Home 날짜 영역 좌우 스크롤 · 이슈별 설계와 계획 v1

## 선택과 승인 기록

- Notion: [Home > 날짜 영역 > 스크롤 필요](https://app.notion.com/p/Home-407e639fc7a48023a54fece5aa7bb156), ID `407e639f-c7a4-8023-a54f-ece5aa7bb156`.
- 원본 상태: `Not started`, 우선순위 `중간`, Device `iOS`·`Android`, Category `기능`; 마지막 수정 `2026-10-29 06:25 UTC`. iOS 범위만 다룬다.
- 선택: 사용자 발언 “명확한 4가지만 먼저 진행하자”의 첫 항목. 이후 사용자 답변 “v1 승인”으로 이 계획 v1을 승인받았다. 승인 범위는 스크롤 시 표시 주만 7일 이동하고, 날짜 탭 시 명언을 변경하는 동작이다.
- 기준: `stage` `2c99ab1`, 독립 브랜치 `codex/qa-20261101-home-date`. 다음 행동은 이 계획 검토 후 승인된 범위의 구현이다.

## 원문 요구와 수정 전 증거

- Notion 본문은 비어 있다. 2026-10-28 12:17 UTC 댓글 1건(SooJi): “Home > 날짜 영역 좌우 스크롤이 필요합니다!”와 [Figma 전체 프레임](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-13556). [댓글 첨부](../design-qa/assets/qa-home-date-407e639f-20261101/notion-comment-image.png)는 제보자가 표시한 주간 날짜 영역과 개발 주석이다.
- Figma의 주간 날짜 노드 [`3204:2435`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3204-2435) 주석: 한 주 7일 노출, 기본 상태에서 오늘을 가장 오른쪽에 배치, 날짜 줄 좌우 스크롤 가능. 기준 전체 프레임은 Light [`2929:13556`](../design-qa/assets/qa-home-date-407e639f-20261101/figma-home-light.png), Dark [`3039:26518`](../design-qa/assets/qa-home-date-407e639f-20261101/figma-home-dark.png), 각 360×821pt. [주간 컴포넌트](../design-qa/assets/qa-home-date-407e639f-20261101/figma-week-strip.png)는 240×40pt다. 기준 캡처에는 루트 배경, 상태바, 하단 내비게이션과 홈 영역을 포함한다.
- 현재 `HomeWeekStrip.visibleDates(endingAt:)`는 선택 날짜까지 7일만 만들고 `HStack`에 배치한다. 스크롤 컨테이너나 주 이동 액션이 없어 이전 주를 날짜 줄에서 탐색할 수 없다. 월 선택 팝업과 명언 카드 날짜 이동은 별도 경로다.
- 수정 전 iPhone 17e / iOS 26.4.1 / 390×844pt Light fixture 전체 [캡처](../design-qa/assets/qa-home-date-407e639f-20261101/as-is-home-light.png). `HomeUITests.testHomeDateAndStreakUseFigmaInsets`는 1건 통과했지만 스크롤은 검사하지 않는다. 결과 `/tmp/fiilsa-qa-20261101-home-date-baseline.xcresult`는 임시 경로이므로 이후 QA에 지속 증거를 별도 기록한다. Figma와 런타임의 크기가 달라 현재 캡처를 전체 화면 Pass로 간주하지 않는다.

## 원인과 해결 설계

확인된 원인은 `HomeFigmaComponents.swift`의 `HomeWeekStrip`이 고정 배열을 `HStack`으로 그리는 것이다. `HomeFeature.State.date`는 현재 명언 날짜와 주간 표시의 끝 날짜 역할을 동시에 한다. 이 때문에 스크롤만 해도 명언 날짜를 바꾸지 않고 과거 한 주를 보여주는 상태를 표현할 수 없다.

**권장안:** 주간 표시 끝 날짜를 명언 선택 날짜와 분리해 TCA `HomeFeature.State`에 둔다. 이는 Android MVI의 화면 상태 필드와 같다. 날짜 줄의 좌우 제스처는 `Action`으로 reducer에 전달한다. 한 번의 제스처에 7일을 이동시키고, 초기 상태는 오늘이 오른쪽 끝이다. 사용자가 날짜를 탭해야 현재 명언 날짜와 조회가 바뀐다. 미래는 오늘, 과거는 서비스 시작일에서 멈춘다. 보이는 주의 완료 표시 데이터는 기존 주간 조회/캐시 계약으로 가져오며, 이전 요청이 늦게 끝나도 최신 표시 주를 덮어쓰지 않게 한다.

대안은 모든 날짜를 긴 수평 `ScrollView`에 넣는 것이다. 자연스럽게 움직이지만 “한 주씩 노출”을 유지하기 어렵고, 멀리 스크롤할수록 날짜 뷰와 완료 데이터 조회 범위가 커진다. 권장안은 7일 단위 경계를 명확히 유지한다. **제품 결정 확인:** 스크롤만 할 때 명언은 그대로 두고 날짜 탭에서만 바꾸는 동작을 이 계획의 승인 범위로 요청한다. Figma 주석은 스크롤과 주 표시를 명시하지만, 스크롤만으로 명언을 바꿀지는 명시하지 않는다.

### 컴포넌트와 데이터 책임

| 영역 | Figma 노드 | 책임 / 대상 상태 |
|---|---|---|
| 월 선택 | `2929:15667` | 현재 선택 날짜의 연·월 표시와 기존 달력 팝업. 날짜 줄 제스처와 분리 |
| 주간 날짜 | `3204:2435` | 7일, 기본/선택/필사 완료, 이전·다음 주 제스처, 양 끝 경계 |
| Home 조립 | Light `2929:13556`, Dark `3039:26518` | 주간 줄을 Home 상단에 배치하고 전체 화면·두 색상 모드 검증 |

## 파일별 변경 순서

1. `Fiilsa/Presentation/Home/HomeFeature.swift`: 표시 주 상태와 이전/다음 주 액션을 추가한다. 선택 날짜 변경·명언 카드 이동·달력 선택 시 표시 주가 해당 날짜를 포함하도록 동기화한다. `weeklyWindows` 캐시와 서버 기준 7일 창을 재사용하며 필요한 주만 조회한다.
2. `Fiilsa/Presentation/Home/HomeFigmaComponents.swift`: `HomeDateControls`에서 월 선택은 고정하고 `HomeWeekStrip`에 표시 주·제스처 액션을 전달한다. 날짜 원형 버튼·완료 아이콘·간격은 Figma 기준을 유지한다.
3. `Fiilsa/Presentation/Home/HomeView.swift`: TCA 상태와 액션을 뷰에 연결한다. SwiftUI View는 Jetpack Compose처럼 상태를 화면에 그린다.
4. `FiilsaTests/HomeFeatureTests.swift`, `FiilsaUITests/HomeUITests.swift`: 7일 이동·경계·선택과 표시 분리·주간 캐시/요청·실제 좌우 제스처를 검증한다. API/Domain/Data 계약 변경이 필요한지 확인하고 필요하지 않으면 추가하지 않는다.
5. [화면 기획](2_home.md)과 [이슈별 QA 기록](../design-qa/2026-11-01-home-date-scroll-407e639f-qa.md)을 실제 결과로 갱신하고 이슈 단독 AS-IS/TO-BE HTML을 작성한다.

## 검증과 완료 조건

- 수정 전과 같은 Home fixture에서 왼쪽 스와이프로 이전 7일, 오른쪽 스와이프로 복귀. 기본 오른쪽 끝은 오늘. 시작일 이전·오늘 이후로 이동하지 않는다.
- 스크롤만 한 경우 명언·선택 날짜가 유지되고 날짜 탭에서만 해당 날짜의 명언을 표시한다. 월 팝업, 명언 카드의 이전/다음, 완료 아이콘도 회귀 확인한다.
- 주간 조회는 필요한 창에서만 1회 발생하고 기존 창 복귀는 캐시를 사용한다. 요청 순서가 바뀌어도 현재 표시 주가 유지된다.
- Light/Dark에서 주간 컴포넌트를 먼저, 전체 Home을 다음으로 Figma와 대조한다. 동일 상태의 전체 런타임 캡처에 상태바·safe area·하단 영역을 포함하고 최대 5차 검증한다. Figma 360×821pt와 현재 시뮬레이터 390×844pt 차이는 명시하며, 크기·상태가 맞는 최종 비교가 불가능하면 `Blocked`로 기록한다.

## 위험과 복구

- 스크롤용 주간 조회가 현재 명언 조회 상태를 덮어쓸 위험이 있다. 표시 전용 데이터와 명언 선택 요청을 분리하고 요청 ID/캐시를 검증한다.
- 이 계획 브랜치에서만 수정하며 `stage`와 다른 워크트리의 미커밋 변경은 건드리지 않는다. 문제가 생기면 이슈 브랜치 변경만 되돌릴 수 있다.
- 사용자 판단 결과: 위의 **스크롤 시 명언 유지, 날짜 탭 시 변경** 동작은 “v1 승인”에 포함된다.
