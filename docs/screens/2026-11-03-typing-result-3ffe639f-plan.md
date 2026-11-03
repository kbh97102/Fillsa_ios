# 7번 · 필사 저장 결과 팝업 · 계획 v1

## 출처·승인

- Notion [필사 저장하기 팝업 안뜸](https://app.notion.com/p/3ffe639fc7a48056b876d1ab3e28f520), ID `3ffe639f-c7a4-8056-b876-d1ab3e28f520`, 상태 In progress. 본문 3종 팝업 미표시 제보 뒤 2026-10-29 댓글은 모두 표시됨을 확인하고 제목 Bold·연속 완료 캐릭터 깨짐을 추가 요청했다. 2026-11-02 댓글은 iOS 완료 분기를 정상으로 적고 새 ‘필사 완료!’ 디자인 추가를 알린다.
- 사용자 “나머지도 순차적으로 바로 진행해줘 한번에 보고서 받아볼게”에 따라 이 계획을 먼저 제시하고 7번 범위의 재현·수정·검증을 진행했다. 시작 HEAD `be3d680`, 1~6번 미커밋 변경 보존. Notion 상태 변경 없음. 결과: 연속 완료 1x 캐릭터 흐림 재현·벡터 교체; 새 일반 완료 Light의 다른 캐릭터 반영. 전체 화면 Figma 수용 Blocked.

## Figma 기준·현 코드

- [Figma 파일](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X) Light 새 일반 완료 전체 `3566:2674`/[카드 `3566:2737`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3566-2737), 연속 완료 Light 전체 [`2988:23962`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2988-23962), Dark 전체 [`2929:9844`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-9844). 기존 격려/미완료 목표는 `2988:23906`/`2988:24015`, Dark `2929:9801`/`2929:9884`. 모두 360×720 전체 프레임이며 320pt 카드, 120pt 캐릭터, Bold 20pt 제목, 49pt 버튼을 기준으로 한다.
- `TypingResultPopup`은 4개 결과(격려·일반 완료·연속 완료·미완료)를 공유 컴포넌트로 표시하고 `FillsaTypography.heading4`(Pretendard-Bold 20pt)를 사용한다. 연속 완료 자산만 Light/Dark 각각 120×120px PNG로 등록되어 있어 3x Simulator에서 확대될 때 품질 확인이 필요하다. 현재 코드/자산 조사이지 시각 결함 확정은 아니다.
- 기존 [화면 계획](2_home.md)과 [2026-10-25 QA](../design-qa/2026-10-25-ios-qa.md)는 분기·동작을 기록했으나 이번 최신 Figma 새 프레임과 캐릭터 제보는 별도로 재판정한다. Android UI는 기준에 쓰지 않는다.

## 해결 설계·순서

1. Notion 3개 댓글·첨부와 Figma 새 일반 완료/연속 완료 전체·카드·캐릭터 기준을 보존한다. 현재 `stage`를 동일 fixture로 Light/Dark 4종 캡처해 AS-IS를 확보한다.
2. 결과 제목의 실제 글꼴 등록/굵기와 연속 완료 캐릭터의 경계·화질을 하위 컴포넌트부터 확인한다. 새 일반 완료 디자인과 현재 `.completed` 카드도 대조한다.
3. 1x PNG 확대 품질 문제가 재현되면 Figma 원본의 형태·색을 보존하는 고해상도/벡터 자산으로 연속 완료 Light/Dark만 교체한다. 여타 팝업 구조·분기·TCA 계약은 유지한다. 대안인 UI 그림 필터/강제 샤프닝은 원본 형태를 바꿀 수 있어 사용하지 않는다.
4. UI 테스트로 Light/Dark 네 결과 제목·버튼 이동/취소·캡처를 확인하고 관련 TCA 분기 테스트를 실행한다. Figma 컴포넌트→조립 화면 비교는 최대 5차다.
5. 보고 직전 Notion 재조회 뒤 별도 QA Markdown 및 AS-IS/TO-BE HTML을 만든다. 실서버 저장과 Figma/Simulator 전체 프레임 크기 차이는 별도 제한이다.

실행 중 새 일반 완료 Light `3566:2674`가 현재 앱의 필기 캐릭터와 다른 인사 캐릭터를 사용함을 확인했다. 같은 7번의 새 디자인 적용 범위로 Light 일반 완료 자산만 Figma `3566:2743` 원본 SVG로 변경했다. Dark 새 일반 완료 프레임은 확인되지 않아 기존 Dark 자산/목표를 유지한다.

완료 판정은 실제 캡처에서 해당 캐릭터가 Figma와 같은 형태로 선명하고 제목·분기가 검증될 때만 한다. 검증하지 못한 항목은 Blocked로 남긴다.
