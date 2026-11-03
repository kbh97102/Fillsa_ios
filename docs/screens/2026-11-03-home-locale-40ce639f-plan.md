# 4번 · Home 한영 전환 터치 영역 · 계획 v1

## 선택·승인 기록

- Notion [Home > 한영변환 버튼 클릭반경 확대요청](https://app.notion.com/p/Home-40ce639fc7a4804981e2f4b81e2c775d), ID `40ce639f-c7a4-8049-81e2-f4b81e2c775d`. 생성 2026-11-02, 마지막 수정 07:56 UTC. 2026-11-03 재조회, 댓글 0건, 이미지 첨부 1개.
- 계획 v1 · 단계 수정·검증·보고 완료, 전체 화면 Figma 수용은 Blocked. 사용자 발언 “나머지도 순차적으로 바로 진행해줘 한번에 보고서 받아볼게”에 따라 이 계획의 Markdown·HTML 링크를 수정 전 전달하고 4번 범위만 진행했다.
- Android는 원문 증상 설명일 뿐 UI 기준으로 사용하지 않는다. Figma가 유일한 시각 기준이다.

## 원문·Figma·AS-IS

- Notion 원문: “AOS 에 비해 iOS 변환 버튼 클릭 시, 입력화면으로 적용되는 경우가 빈번한것 같아”, “혹시 AOS 와 동일하게 터치반경이 적용되었는지 확인가능할까요?”, “가능하다면 터치반경을 확대시키고 싶습니다!” [첨부](../design-qa/assets/2026-11-03-home-locale-40ce639f/notion-attachment.png)는 스위치를 표시한다.
- Figma 파일: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. Light 전체 [`2929:13556`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-13556) 360×821 [PNG](../design-qa/assets/2026-11-03-home-locale-40ce639f/figma-home-light-2929-13556.png), 스위치 [`2929:13611`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-13611) 60×28 [PNG](../design-qa/assets/2026-11-03-home-locale-40ce639f/figma-locale-2929-13611.png), 카드 `2929:13642`. 기존 화면 문서의 Dark 전체 `3039:26518`도 회귀 기준이다.
- 현재 `HomeLocaleSwitch`는 60×28 캡슐을 Button 라벨로 사용하고 `HomeView`에서 그 바로 아래 카드와 4pt 간격을 둔다. `HomeQuoteCard`는 카드 탭으로 입력 화면을 연다. [현 stage Light 전체](../design-qa/assets/2026-11-03-home-locale-40ce639f/runtime-asis-light-full.png)는 iPhone 17e 390×844pt fixture이며, 좌표별 터치 결과는 아직 테스트 전이다.
- 시작 HEAD `be3d680`, 1~3번 미커밋 변경이 있다. 이 이슈는 Home 스위치/검증 문서로 범위를 분리한다.

## 해결 설계

1. `HomeLocaleSwitch`의 보이는 60×28pt 캡슐·색·텍스트·선택 상태를 유지한다. Figma가 표시하지 않는 시각 변화는 만들지 않는다.
2. 동일한 `selected` Binding을 토글하는 Button의 보이지 않는 hit shape만 좌우 8pt, 위 12pt, 아래 4pt 늘려 76×44pt로 한다. 아래 확장은 카드가 시작되는 4pt 간격에만 놓아 카드와 겹치지 않는다. `HomeView`의 레이아웃 높이·카드 위치는 그대로 둔다. SwiftUI `contentShape`는 Compose의 `clickable` 영역 지정과 가깝다.
3. 첫 구현은 스위치 Button의 `contentShape` 확장을 시도한다. 실제 좌표 탭에서 확장 영역이 인식되지 않으면 보이는 배치에 영향을 주지 않는 터치 오버레이로 보정한다. 두 방식 모두 같은 상태 바인딩을 사용해 TCA/도메인/API 동작을 바꾸지 않는다.
4. 카드 내부 좌표는 기존 필사 입력 이동을 유지해야 한다. 스위치 가장자리에서 카드로 이동하면 실패다. 스위치 외부와 카드 내부의 경계 테스트를 분리한다.

## 변경 순서와 검증

1. `FiilsaUITests/HomeUITests.swift`에 스위치 식별자·선택 상태 접근성 값으로 좌우 가장자리/아래 간격/카드 내부 좌표 탭을 검사한다. 수정 전 실패를 확인한다. Light 전체 캡처를 AS-IS로 보존한다.
2. `docs/screens/2_home.md`에 이 이슈의 Figma URL·전체/하위 노드·기준 이미지·대상 상태·QA 링크·컴포넌트 책임을 기록한다.
3. `HomeLocaleSwitch.swift`만 터치 hit shape에 맞게 수정한다. 시각 배치를 바꾸지 않는다.
4. 같은 fixture에서 Light/Dark 터치 테스트와 카드 이동 회귀를 실행하고 전체 화면 캡처를 저장한다. 스위치·카드 컴포넌트 후 조립 화면 순으로 Figma와 최대 5차 비교한다.
5. QA Markdown과 AS-IS/TO-BE HTML을 작성하기 직전 Notion 원문·댓글을 다시 읽는다. Notion 상태는 변경하지 않는다.

## 완료 판정

- 스위치 바깥 좌우 6pt와 아래 2pt 탭은 언어를 바꾸고 입력 화면으로 가지 않는다. 카드 안쪽 탭은 입력 화면을 연다. 보이는 60×28pt 크기, 4pt 카드 간격은 전후 동일해야 한다.
- Figma 360×821과 실행 390×844, 날짜·문구 등 fixture 차이로 전체 화면 동일 상태 비교가 안 되면 시각 결과를 `Blocked`로 기록한다. 기능 좌표 테스트 통과와 전체 화면 Figma 수용을 혼동하지 않는다.
