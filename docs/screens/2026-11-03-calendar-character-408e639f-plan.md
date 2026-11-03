# 5번 · Calendar 미필사 캐릭터와 텍스트박스 겹침 · 계획 v1

## 선택·승인 기록

- Notion: [textbox 위의 캐릭터 위치 수정](https://app.notion.com/p/textbox-408e639fc7a4804dbcacd70a077de99f), ID `408e639f-c7a4-804d-bcac-d70a077de99f`. 상태 `Not started`, 본문 빈 페이지, 2026-10-29 08:56 UTC SooJi 댓글 1건·HEIC 첨부 2개. 2026-11-03 조회.
- v1 단계: 수정·검증·보고 완료, 전체 화면 Figma 수용 Blocked. 사용자 “나머지도 순차적으로 바로 진행해줘 한번에 보고서 받아볼게” 요청에 따라 이 계획의 Markdown·HTML 링크를 수정 전에 전달하고 5번 범위만 수정·검증했다.
- Android 언급은 댓글 원문 보존용이며 UI 기준으로 사용하지 않는다.

## 원문·Figma·재현

- 댓글 원문: “캐릭터가 필사가 있는 textbox 위로 올라와야 합니당!\n안드로이드는 정확히 위치하고 있어서, iOS만 확인 부탁드리겠습니다”. [Light 첨부](../design-qa/assets/2026-11-03-calendar-character-408e639f/notion-1.png), [Dark 첨부](../design-qa/assets/2026-11-03-calendar-character-408e639f/notion-2.png). 두 화면은 선택 날짜가 **미필사**인 상태다.
- Figma 파일: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. 목표 Light 미필사 [`2985:21952`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2985-21952) 360×816 [PNG](../design-qa/assets/2026-11-03-calendar-character-408e639f/figma-light-2985-21952.png), Dark 미필사 [`3039:24906`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3039-24906) 360×816 [PNG](../design-qa/assets/2026-11-03-calendar-character-408e639f/figma-dark-3039-24906.png). 루트·status bar·하단 3탭/광고 포함.
- 하위: Light 캐릭터/안내 `2985:22183`, 그림 `3039:28637` 100×100, 카드 `2985:22146` x20/y601 320×80. Dark 캐릭터/안내 `3039:25079`, 그림 `3039:25080` 100×100, 카드 `3039:25074` x20/y601 320×80. 안내는 y517부터 시작해 카드 상단과 16pt 겹치며 그림의 발이 카드 테두리 위에 그려진다.
- 현재 `CalendarSelectedDaySection`은 두 컴포넌트를 `VStack(spacing:-16)`으로 조립한다. **좌표는 맞지만 뒤에 선언한 카드가 앞에 선언한 캐릭터 위에 그려져** 발이 카드 상단/배경에 가려진다. [수정 전 Light 전체](../design-qa/assets/2026-11-03-calendar-character-408e639f/runtime-asis-light-full.png)·[Dark 전체](../design-qa/assets/2026-11-03-calendar-character-408e639f/runtime-asis-dark-full.png), iPhone 17e 390×844pt fixture에서 제보 경계를 확인했다.
- 시작 HEAD `be3d680`, 1~4번 미커밋 변경. 5번 코드는 `CalendarSelectedQuoteSection.swift`에 분리한다.

## 해결 설계

1. `CalendarNoWritingMessage`의 100pt 그림, 문구, `VStack`의 -16pt 간격과 80pt 카드 크기는 Figma 수치대로 유지한다. 캐릭터 안내의 시각적 z 순서만 카드보다 높인다. Figma 소스도 카드 뒤에 캐릭터 안내 레이어가 있어 위에 그려진다.
2. 겹치는 안내 이미지/문구는 탭을 받지 않게 해 카드 상단을 눌러 Home으로 가는 기존 동작을 유지한다. TCA의 상태·액션·효과와 도메인/API는 변경하지 않는다. SwiftUI의 `zIndex`는 Compose의 `zIndex`와 같은 그리기 순서 지정이다.
3. 대안인 그림을 아래로 내리거나 카드 위 여백을 넓히는 방식은 Figma의 16pt 겹침·카드 위치를 바꾸므로 사용하지 않는다.

## 변경 순서·검증

1. 현 Light/Dark 전체 실행 캡처와 Notion/Figma 이미지를 보존한다. 카드 상단 겹침 픽셀을 확인하는 표적 UI 테스트를 추가해 수정 전 실패를 기록한다. 기존 카드 탭 동작도 확인한다.
2. `docs/screens/3_calendar.md`에 Figma URL·프레임/하위 노드·기준 이미지·상태·컴포넌트·QA 링크를 기록한다.
3. 미필사 분기의 안내에 `zIndex`와 탭 통과만 적용한다. 완료 분기는 건드리지 않는다.
4. 같은 fixture의 Light/Dark 전체 캡처, 픽셀·카드 이동 UI 테스트와 관련 회귀를 실행한다. 컴포넌트부터 조립 화면까지 최대 5차 Figma 비교를 QA Markdown에 기록한다.
5. 보고 직전 Notion 본문·댓글·첨부를 재조회하고 독립 AS-IS/TO-BE HTML을 작성한다. Notion 상태는 변경하지 않는다.

## 2026-11-03 후속 재검증 계획 · 카드 상단 터치

- `stage` 병합 후 Calendar UI 12건 통과, Light/Dark 캐릭터 발 픽셀과 카드 중앙 이동을 재확인했다. 기존 QA의 상단 5pt 미작동은 새 전용 UI 테스트에서도 두 테마 모두 재현했다(`/tmp/Fiilsa-Reverify-05-edge-red.xcresult`).
- 수정 범위는 `CalendarSelectedQuoteSection`의 카드 `Button` 라벨뿐이다. 보이는 카드의 전체 사각형에 `contentShape(Rectangle())`를 지정해 기존 세로 패딩 영역도 탭을 받게 한다. Figma 카드 모양·겹침·문구와 TCA 상태는 그대로 유지한다.
- 수정 후 상단 5pt Light/Dark 이동 테스트, 캐릭터 발 픽셀·중앙 이동, 완료 카드의 복사/공유/좋아요/이미지 액션을 실행한다. 캡처에서 미필사 카드와 캐릭터의 레이어가 그대로인지 확인한다. 결과와 잔여 전체 프레임 제약은 독립 QA 및 통합 보고서에 구분해 기록한다.

## 완료 판정

- 두 테마 모두 100pt 캐릭터의 발이 카드 상단선 위에 보여야 한다. 안내/카드의 16pt 겹침과 카드 크기·문구는 유지한다. 카드 탭은 기존 Home 이동을 유지한다.
- Figma 360×816과 Simulator 390×844, 데이터/광고 차이가 남으면 컴포넌트 부분 검증과 전체 화면 `Blocked`를 구분한다.
