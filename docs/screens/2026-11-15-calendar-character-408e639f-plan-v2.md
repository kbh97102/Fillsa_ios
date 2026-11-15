# 5번 · Calendar 미필사 캐릭터 위치 재검증 · 계획 v2

## 선택·승인 기록

- Notion: [textbox 위의 캐릭터 위치 수정](https://app.notion.com/p/textbox-408e639fc7a4804dbcacd70a077de99f), page ID `408e639f-c7a4-804d-bcac-d70a077de99f`. `In progress` / 우선순위 `중간` / `iOS`. 페이지 속성의 마지막 수정은 2026-11-03 13:03 UTC이고, 최신 댓글은 2026-11-04 13:37 UTC다. 원문·댓글·첨부 재조회: 2026-11-15 KST.
- 사용자 발언 “5,6번은 플랜세워볼래”는 두 계획의 작성 요청이다. 이후 두 v2 계획을 제시했고 사용자 **“둘다 수정하고 보고서에 코드레벨로 어디서부터 어디까지 왜 수정되었고 기획은 뭐고 의도는뭔지 모두 설명하는 보고서를 만들어줘”**로 승인받았다. **v2 단계: 재검증·보고 완료, 최종 QA Blocked. 승인 범위:** 현 빌드/테스터 빌드 대조, 재현될 경우 미필사 캐릭터·카드 겹침의 최소 수정, 관련 회귀·Figma 검증, 독립 코드 수준 보고서. [기존 v1](2026-11-03-calendar-character-408e639f-plan.md)의 이전 승인·수정 결과는 별도로 보존한다.
- 기준 리비전 `3529baf711eee5d139017c9fce0d8e3b77035cce`. 기존 사용자 작업: Xcode 개인 UI 상태 파일 수정, 2026-11-08 배포 전 QA 산출물 미추적. 이 계획은 그 파일을 변경하지 않는다.
- 실제 결과: 현재 소스의 Light/Dark 캐릭터·탭 2/2 통과, 제품 코드 변경 없음. [v2 QA](../design-qa/2026-11-15-calendar-character-408e639f-qa.md) · [독립 보고서](../design-qa/2026-11-15-calendar-character-408e639f-report.html). 테스터 빌드 동일성과 전체 Figma 프레임은 Blocked. 다음 행동은 테스터의 빌드·기기·날짜 확보 후 같은 조건 재검증이다. Notion 상태 변경은 요청 범위에 없다.

## 문제·근거와 AS-IS

- Notion 본문은 비어 있다. 2026-10-29 댓글은 “캐릭터가 필사가 있는 textbox 위로 올라와야” 한다며 iOS 위치 수정을 요청했고 [Light](../design-qa/assets/2026-11-03-calendar-character-408e639f/notion-1.png)·[Dark](../design-qa/assets/2026-11-03-calendar-character-408e639f/notion-2.png) 화면을 첨부했다. 2026-11-04 최신 댓글은 “아직 iOS 에 적용되지 않은 것으로 보여 확인 부탁드립니다!”다. 최신 댓글에는 앱 버전·빌드·기기·재현 날짜가 없다.
- [기존 QA](../design-qa/2026-11-03-calendar-character-408e639f-qa.md)는 수정 전 캐릭터 발이 카드 경계에 가려진 것을 실제 캡처로 재현했다. 기존 수정은 `CalendarSelectedDaySection`의 미필사 안내에 `.zIndex(1).allowsHitTesting(false)`를 적용했고, 카드 버튼에 `.contentShape(Rectangle())`를 적용했다. [이전 수정 후 Light](../design-qa/assets/2026-11-03-calendar-character-408e639f/runtime-tobe-light-full.png)·[Dark](../design-qa/assets/2026-11-03-calendar-character-408e639f/runtime-tobe-dark-full.png)는 iPhone 17e / 390×844pt의 전체 캡처다. 이 캡처는 11월 4일 테스터가 본 빌드의 증거가 아니다.
- 현재 코드에는 두 수정이 모두 존재한다. 2026-11-15 현 리비전의 iPhone 17e / iOS 26.5에서 캐릭터 발 픽셀·카드 상단 탭 두 UI 테스트가 **2/2 통과**했다. [테스트 요약](../design-qa/assets/2026-11-15-calendar-character-408e639f/preplan-test-summary.json)에는 함께 실행한 Share 화면 검사까지 총 3/3 통과로 기록된다. [현 Light 전체](../design-qa/assets/2026-11-15-calendar-character-408e639f/preplan-attachments/B7D2D269-6E7B-4B29-B66F-6A4FF5AA2C2C.png)·[현 Dark 전체](../design-qa/assets/2026-11-15-calendar-character-408e639f/preplan-attachments/DD990AFD-15F1-4949-AC7E-FCD73B9059C1.png)에서 발이 카드 선 앞에 보인다. 테스터가 본 빌드와의 동일성은 아직 확인되지 않았다.
- **재현 순서:** 회원 Calendar에서 필사 기록이 없는 날짜를 선택 → Light와 Dark 각각 캐릭터 발과 명언 카드 상단선의 겹침 확인 → 카드 중앙과 상단 5pt 탭으로 Home 이동 확인. 실제 테스터 빌드가 확보되면 같은 날짜·상태·테마로 비교한다.

## Figma 기준과 컴포넌트

- 파일: [Fillsa Figma](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X). 전체 미필사 Light [`2985:21952`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2985-21952) [360×816 PNG](../design-qa/assets/2026-11-03-calendar-character-408e639f/figma-light-2985-21952.png), Dark [`3039:24906`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3039-24906) [360×816 PNG](../design-qa/assets/2026-11-03-calendar-character-408e639f/figma-dark-3039-24906.png). 두 기준 이미지는 루트·상태바·하단 탐색/광고 영역을 포함한다. 이전 Figma MCP 추출물을 재사용한다.
- 캐릭터·안내 Light `2985:22183`, 그림 `3039:28637`; Dark `3039:25079`/`3039:25080`. 그림 100×100pt. 명언 카드 Light `2985:22146`, Dark `3039:25074`, 320×80pt. 안내와 카드가 16pt 겹치고 캐릭터 발이 카드 상단선 앞에 보인다.
- 대상은 미필사 Light/Dark다. 완료 카드의 액션, 월간 데이터·API, 캐릭터 자산·문구는 이번 범위가 아니다. 화면별 기준·컴포넌트와 기존 QA 링크는 [Calendar 화면 계획](3_calendar.md)에 있다.

## 원인 판단과 해결 설계

1. **확인된 이전 원인:** SwiftUI `VStack`에서 뒤에 놓인 카드가 캐릭터를 덮었다. 기존 `zIndex` 수정이 그리기 순서를 바꿨다. `zIndex`는 Android Compose의 `Modifier.zIndex`와 대응한다. 카드 빈 패딩의 탭 영역은 `contentShape`로 지정했다.
2. **현재 미확정:** 최신 테스터 댓글이 이전 수정이 빠진 빌드인지, 다른 날짜·기기·상태에서 남은 레이아웃 결함인지 알 수 없다. 현재 소스의 결함으로 단정하지 않는다.
3. **권장 TO-BE:** 먼저 현재 리비전의 두 테마 전체 캡처와 테스터 빌드 식별을 대조한다. 캐릭터 겹침·탭이 Figma와 맞으면 코드 수정 없이 재검증 증거와 테스터 확인 조건을 보고한다. 현 빌드에서도 차이가 재현되면 `CalendarSelectedDaySection`의 안내/카드 배치와 그리기 순서만 Figma 수치에 맞춰 최소 수정한다. 새 상태·문구·자산·API를 추가하지 않는다.
4. **대안:** 확인 없이 간격·크기를 다시 조정하면 이미 맞는 16pt 겹침을 깨뜨릴 수 있다. 단순 재배포만으로는 다른 기기의 잔여 결함을 배제하지 못한다. 따라서 재현과 빌드 대조가 선행한다.
5. **상태·동작:** `CalendarFeature`의 날짜 선택 상태와 `bottomQuoteTapped` 액션, Home 이동 계약은 유지한다. 그림은 터치를 받지 않고 카드 상단/중앙 탭은 유지한다. 실패·경계 조건은 긴 명언, 다른 미필사 날짜, Light/Dark, 화면 폭 차이와 캐릭터 발이 카드 터치를 가리는 경우다.

## 실행 순서와 완료 조건

1. [기존 QA](../design-qa/2026-11-03-calendar-character-408e639f-qa.md)의 수정 전/후 증거와 최신 Notion 댓글을 분리해 보존한다. 테스터의 앱 버전·빌드·기기·선택 날짜가 확보되면 현 소스와 비교한다.
2. 같은 fixture로 `CalendarUITests.testNoWritingCharacterIsDrawnAboveQuoteCardInBothAppearances`와 `testNoWritingQuoteCardTopEdgeNavigatesHomeInBothAppearances`를 재실행하고 Light/Dark 전체 런타임 캡처를 보존한다. 현재 코드에서 실패하면 그 실패를 수정 전 증거로 삼는다.
3. 재현된 차이에 한해 `Fiilsa/Presentation/Calendar/CalendarSelectedQuoteSection.swift`의 `CalendarSelectedDaySection`/`CalendarNoWritingMessage` 배치 또는 겹침 순서를 수정한다. `CalendarView`의 조립과 `CalendarUITests`의 픽셀·탭 기준을 함께 확인한다. 호출자인 `CalendarView`, 완료 카드, 데이터 모델/API 변경 필요 여부를 먼저 재확인한다.
4. 캐릭터 → 카드 → Calendar 전체를 Figma Light/Dark와 비교한다. 최초 비교를 1차로 세고 최대 5차까지 기록한다. 관련 Calendar 완료 카드 액션을 회귀 검증한다. 360×816pt 동일 전체 프레임과 실행 캡처를 비교하지 못하면 전체 화면은 `Blocked`로 기록한다.
5. 이슈별 QA·AS-IS/TO-BE HTML을 최신 Notion 댓글 재조회 뒤 갱신한다. 코드 변경이 없으면 보고서에 `코드 변경 없음`을 명시한다.

**완료 조건:** 현재 빌드와 테스터가 확인할 빌드에서 두 테마 캐릭터 발이 카드 선 앞에 보이고 카드 탭이 작동하며, 영향 컴포넌트와 조립 화면의 Figma 비교 증거가 있다. 테스터 빌드를 확인하지 못하거나 전체 프레임 비교가 불가능하면 해결·최종 UI 수용을 완료로 표시하지 않는다.

## 위험·복구·판단 필요 사항

- `zIndex`나 탭 통과를 다시 바꾸면 카드 선택이 막힐 수 있다. 수정 시 미필사 카드 중앙/상단과 완료 카드 액션을 재검증하고, 실패하면 이 이슈의 변경만 되돌린다. 기존 사용자 작업은 보존한다.
- 필요한 사용자 판단: 없음. 테스터 빌드 식별 정보가 없다면 이를 미확인 조건으로 기록하고 현 소스 검증은 진행한다.
