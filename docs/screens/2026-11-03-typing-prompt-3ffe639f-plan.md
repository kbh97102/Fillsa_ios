# 6번 · 필사 작성 캐릭터·안내·복사 · 계획 v1

## 선택·승인

- Notion: [필사 작성 화면 > 캐릭터 미적용](https://app.notion.com/p/3ffe639fc7a480269f40daf8cf01f20c), ID `3ffe639f-c7a4-8026-9f40-daf8cf01f20c`, 상태 `In progress`. 2026-10-29 SooJi 댓글에서 캐릭터는 보인다고 확인하고 안내 Bold, 복사 버튼 기능, 노란 부분 없는 아이콘을 추가 요청했다.
- 사용자 발언 “나머지도 순차적으로 바로 진행해줘 한번에 보고서 받아볼게”에 따라 6번 계획을 먼저 제시하고 이 범위의 확인·필요 시 최소 수정·검증을 진행했다. 이전 2026-10-29 승인 계획과 QA는 [참고 기록](2026-10-29-typing-prompt-9f40daf8-plan-v2.md)이며 이번 `stage` 기준을 새로 판정했다. v1 결과: 제보 항목 미재현, production 변경 없음, 전체 화면 Figma 수용 Blocked.
- 시작 HEAD `be3d680`, 1~5번 미커밋 변경 보존. Notion 상태를 변경하지 않는다.

## 기준·원문·현 상태

- UI 출처: [Figma 파일](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X), Light 입력 전체 `2929:17920`, Dark 입력 전체 `3087:28815`; 안내+캐릭터 `3087:28754`(캐릭터 60pt, Pretendard Bold 16pt/24pt, #5C65FF), 복사 `3087:28758`/안쪽 `3087:28759`(24pt 슬롯 안 단색 #212121 19.2pt). Figma 입력 프레임에는 예시 키보드가 포함된다.
- Notion 원문은 AS-IS/TO-BE 2열의 이미지와 “상단 캐릭터 + ‘오늘의 문장을 따라 써주세요.’” 요구다. 댓글은 캐릭터가 이미 표시된다고 하며 안내 굵기와 복사 기능·색을 지적한다. Android 항목은 원문 기록용으로만 보존하고 iOS 기준으로 사용하지 않는다.
- 현재 코드 `TypingPromptSection`은 Pretendard-Bold 기반 `FillsaTypography.subtitle1`과 테마별 캐릭터 자산을 사용한다. 복사 버튼은 `UIPasteboard.general.string`에 선택 문장과 저자를 기록하며 로컬 SVG에 노란 채움이 없다. 이는 코드 조사 결과이며 현 실행 확인 전에는 해결 판정하지 않는다.

## 해결 설계

1. 캐릭터·안내·복사 아이콘을 Figma 하위 컴포넌트부터 Light/Dark 런타임 전체 화면에 대조한다. 문제 재현 시 자산/폰트/버튼 hit area/복사 값을 분리해 원인을 찾는다.
2. 복사 동작은 UI 버튼 탭 후 Simulator 클립보드의 `문장 + 줄바꿈 + 저자`를 읽는다. UI에 Figma에 없는 토스트나 팝업을 추가하지 않는다.
3. 결함이 현재 `stage`에서 재현되면 화면의 Presentation 코드·자산만 최소 변경한다. TCA 상태/액션·도메인/API 계약은 이 UI 기능에 새 상태가 필요하지 않으면 유지한다. Android Compose의 버튼 `onClick`처럼 SwiftUI Button action이 클립보드에 쓰는 구조다. 직접 버튼 액션과 효과/의존성 분리는 테스트 필요성과 범위에 따라 선택한다.
4. 재현되지 않으면 중복 수정하지 않고 최초 제보 빌드와 현재 작업본을 구분해 미재현으로 보고한다.

## 순서·완료 조건

1. 현재 빌드/기기와 Notion 댓글·첨부, Figma 전체/하위 기준을 보존한다.
2. `docs/screens/2_home.md`에 이 이슈의 Figma 노드·대상 상태·QA 링크를 보완한다.
3. Light/Dark 필사 화면에서 캐릭터·Bold·아이콘을 확인하고 복사 버튼 탭 후 pasteboard 값과 관련 UI 테스트를 검증한다.
4. 결함이 재현될 때만 수정하고 최대 5차 컴포넌트→전체 화면 Figma 비교를 기록한다.
5. 보고 직전 Notion을 재조회해 독립 QA Markdown과 AS-IS/TO-BE HTML을 작성한다.

전체 화면 Figma 360pt와 Simulator 390pt, 예시 문장·키보드 차이는 별도 판정한다. 실제 확인하지 못한 항목은 완료로 표시하지 않는다.
