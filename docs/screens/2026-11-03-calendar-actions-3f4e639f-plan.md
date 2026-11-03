# 9번 · Calendar 완료 날짜의 복사·공유·좋아요·이미지 · 계획 v1

## 출처·승인

- Notion [캘린더 > 복사, 공유, 이미지 등록](https://app.notion.com/p/3f4e639fc7a480de8625cff94440d08d), ID `3f4e639f-c7a4-80de-8625-cff94440d08d`, 상태 In progress, iOS/기능/높음. 페이지 본문은 비어 있다. 2026-10-28 SooJi 댓글은 완료 날짜의 좋아요·이미지 등록·이미지 보기를 누르면 Home으로 이동하는 제보를 적으면서 “iOS는 정상작동 중!!”이라고 명시한다. Android 언급은 원문 보존용이며 iOS UI 기준으로 쓰지 않는다.
- 사용자 “나머지도 순차적으로 바로 진행해줘 한번에 보고서 받아볼게”에 따라 이 계획을 먼저 보여주고 9번의 독립 재확인·필요 시 수정·검증을 진행한다. 시작 HEAD `be3d680`, 1~8번 미커밋 변경을 보존한다. Notion 상태 변경 없음.

## Figma·현 설계

- [Figma 파일](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X), 완료 날짜 Light 전체 [`2987:22796`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2987-22796), Dark 전체 [`3051:899`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3051-899), 각각 360×1101 긴 프레임. 완료 카드 작업 행 Light `2987:22957` 복사/`2987:22962` 공유/`2987:22967` 좋아요/`2987:22972` 이미지 등록, Dark `3051:1056`/`3051:1061`/`3051:1066`/`3051:1071`. 각 버튼 높이 42pt이며 카드/질문/3탭 조립 화면을 기준으로 한다.
- [Calendar 화면 계획](3_calendar.md)은 선택 날짜의 완료 상태, 좋아요 선택, 이미지 미등록·등록 후 보기/변경/삭제를 구분한다. `CalendarSelectedQuoteSection`은 네 버튼을 선언하고 `CalendarView`가 선택 기록의 복사 pasteboard, 공유 화면, `likeTapped`, `imageTapped`로 연결한다. 코드 존재만으로 실제 동작을 완료 판정하지 않는다.
- 기존 5번 캐릭터 겹침 수정은 미필사 상태만 바꿨으므로 9번 완료 날짜와 화면 상태를 분리한다.

## 해결 설계·순서

1. Notion 빈 본문·댓글 2건과 Figma 전체/하위 노드를 보존하고, 현 완료 날짜 Light/Dark 실행 AS-IS를 확보한다. 화면 계획에 9번 Figma·상태·QA 링크를 기록한다.
2. 회원 완료 fixture에서 복사 버튼의 안내와 실제 pasteboard 문자열, 공유 버튼의 공유 화면 진입, 좋아요 탭 뒤 Calendar 유지/선택 변화, 이미지 등록 버튼의 기존 dialog를 각각 확인한다. 이미지가 이미 등록된 상태의 보기/변경/삭제는 별도 fixture/실데이터가 없으면 미검증으로 남긴다.
3. 실패가 현재 stage에서 재현되면 해당 TCA action/effect와 UI 연결의 원인만 수정한다. Calendar 완료 카드의 명언 본문 탭에 있는 Home 이동은 Figma/기존 기획의 별도 동작이므로 버튼과 구분한다. SwiftUI Button은 Compose 클릭 핸들러에, TCA `likeTapped`/`imageTapped`는 Android MVI 이벤트에 대응한다.
4. Light/Dark 하위 액션과 조립 화면을 최대 5차 Figma 비교한다. 기능 테스트와 실제 서버 계정 흐름을 구분한다.
5. 보고 직전 Notion 재조회 후 별도 QA Markdown 및 AS-IS/TO-BE HTML을 만든다. Notion 상태는 변경하지 않는다.

Figma 360×1101 긴 프레임과 Simulator 390×844 viewport, fixture 데이터 차이로 전체 화면이 달라지면 컴포넌트 부분 통과와 전체 화면 Blocked를 구분한다.
