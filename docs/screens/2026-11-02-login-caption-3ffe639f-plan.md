# 로그인 안내 문구 중앙 정렬 · 이슈별 설계와 계획 v1

## 선택과 승인 기록

- Notion: [로그인 > 구글 계정으로 시작하기 누락](https://app.notion.com/p/3ffe639fc7a480b0b19cf56f597ddba9), ID `3ffe639f-c7a4-80b0-b19c-f56f597ddba9`, 마지막 수정 `2026-10-31 07:00 UTC`. 상태 `In progress`, 우선순위 `높음`, Device `iOS`, Category `기능`.
- 이 이슈의 과거 Google 버튼·로고·링크 항목은 체크되었고 2026-10-25 구현 기록이 있다. 현재 미해결 요구는 2026-10-31과 2026-11-02 댓글의 안내 문구 중앙 정렬이다.
- 계획 v1 단계: **승인·수정·기능 검증 완료 / 전체 Figma 화면 Blocked**. 사용자 답변 “v1 승인”으로 이 HTML/Markdown 계획의 안내 문구 수평 중앙 정렬과 검증·보고 범위를 명시적으로 승인받았다. 앞선 “권한줄게 자동으로 진행해줄래”는 CLI 작업을 포함한 자동 진행 허용으로 기록한다.
- 기준: `stage` `2c99ab1`, 독립 브랜치 `codex/qa-20261102-login-caption`. Home·Share·Onboarding 이슈 브랜치와 코드를 합치지 않는다.

## 원문 요구와 수정 전 증거

- 2026-10-31 07:00 UTC 다영 이 댓글: “로그인 후, 나만의 필사를 안전하게 저장할 수 있습니다.”의 중앙 정렬이 제보자의 폰에서 깨져 다른 기기도 확인 요청. [제보 당시 첨부](../design-qa/assets/qa-login-caption-3ffe639f-20261102/notion-comment-1.png)는 1206×2622px Light 화면이다.
- 2026-11-02 06:25 UTC SooJi 댓글: 본인 기기에서도 같은 화면이라고 재확인했다.
- Figma 전체 기준: [Light `2438:4854`](../design-qa/assets/qa-login-caption-3ffe639f-20261102/figma-login-light.png), [Dark `2438:6471`](../design-qa/assets/qa-login-caption-3ffe639f-20261102/figma-login-dark.png), 360×720pt. 문구 노드는 `2438:4857` / `2438:6474`이며 320pt 너비·가운데 정렬·16pt Pretendard Regular·24pt 줄 높이다.
- `LoginView.swift`는 문구에 `.multilineTextAlignment(.center)`를 주지만, 그 뒤 외부 확장 프레임에 `.frame(maxWidth: .infinity, alignment: .leading)`을 설정한다. 문구가 한 줄에 맞는 기기에서는 내용 뷰 자체가 좌측에 붙을 수 있다. 수정 전 iPhone 17e Light/Dark UI 테스트 2건 통과 및 [전체 캡처 Light](../design-qa/assets/qa-login-caption-3ffe639f-20261102/as-is-login-light.png)/[Dark](../design-qa/assets/qa-login-caption-3ffe639f-20261102/as-is-login-dark.png)를 확보했다. 390×844pt에서는 문구가 한 줄이며 왼쪽 시작점은 약 20pt다. 더 넓은 기기에서 중심 이탈이 커질 가능성은 코드 기반 추론이다. 제보 기기와 같은 환경은 아직 재현하지 않았다. [QA](../design-qa/2026-11-02-login-caption-3ffe639f-qa.md)에 기록한다.

## 해결 설계

**권장안:** 로그인 문구의 확장 프레임 정렬을 `.center`로 바꿔, 1줄과 2줄 모두 문구 영역과 실제 텍스트가 화면 가운데에 놓이게 한다. 문구·글꼴·색상·세로 위치와 버튼/약관 동작은 Figma 원본에 맞춰 그대로 둔다. `LoginView` 표시 계층만 바꾸며 TCA State/Action/Reducer, domain/data, OAuth/API 계약은 변경하지 않는다. SwiftUI `Text`는 Android Compose `Text`와 비슷하고, `.frame`의 정렬은 부모가 자식의 남는 공간을 배치하는 방식이다.

대안은 문구 뷰에 고정 320pt 너비를 주는 것이다. Figma 360pt 프레임에서는 정확하지만 더 좁거나 넓은 기기에서 줄바꿈이 어색할 수 있다. 현재 화면의 좌우 20pt 여백과 유연한 너비를 유지하는 한 줄 수정이 더 적합하다. 또 다른 대안인 `.multilineTextAlignment(.center)`만 유지하는 것은 외부 프레임의 좌측 배치를 해결하지 못한다.

경계 조건은 한 줄/두 줄, Light/Dark, 작은/큰 기기 폭이다. 문구 자체는 비동기 상태나 실패 흐름이 없고 데이터 저장·네트워크 영향도 없다. 기존 로그인 공급자 버튼과 약관의 위치 변화가 없는지 전체 화면에서 확인한다.

## 파일별 변경 순서

1. `LoginView.swift`의 안내 문구 프레임 정렬을 Figma 가운데로 수정한다. 다른 컴포넌트나 공통 스타일은 건드리지 않는다.
2. `LoginDarkModeUITests.swift`의 기존 Light/Dark fixture를 재실행하고, 실제 텍스트의 수평 중심을 서로 다른 기기 폭에서 확인한다. 필요한 경우 UI 테스트의 화면 캡처·픽셀 또는 접근성 좌표로 검증한다.
3. [로그인 화면 문서](1_login.md), [이슈별 QA](../design-qa/2026-11-02-login-caption-3ffe639f-qa.md), AS-IS/TO-BE HTML 보고서를 실제 결과로 갱신한다.

## 검증과 완료 조건

- 수정 전과 같은 로그인 fixture에서 문구 중앙 정렬 차이가 수정 후 해소되어야 한다. Light/Dark 전체 캡처와 가능하면 다른 폭의 시뮬레이터도 확인한다.
- 문구 컴포넌트를 먼저 Figma `2438:4857` / `2438:6474`와 비교하고, 이어 전체 Light/Dark 화면을 기준 프레임과 비교한다. 최초 구현 후 비교를 1차로 세고 최대 5차까지만 보정한다.
- Figma는 360×720pt, 기본 실행 시뮬레이터는 390×844pt다. 크기·기존 회원 전용 버튼 차이 등으로 전체 조립 화면을 같다고 판단할 수 없으면 시각 결과를 `Blocked`로 남긴다. 기능 통과와 전체 화면 통과를 분리한다.
- 테스트 명령은 `xcodebuild -project Fiilsa.xcodeproj -scheme Fiilsa ... test CODE_SIGNING_ALLOWED=NO`의 로그인 UI 테스트 선별 실행이다. 결과 번들과 전체 화면 이미지를 보존한다.

## 위험과 복구

- 문구 뷰의 중심 변경으로 줄바꿈이나 다음 버튼의 세로 시작점이 바뀔 수 있다. 두 모드와 복수 폭 캡처로 확인한다.
- 독립 브랜치의 한 줄 수정이므로 해당 커밋 되돌리기로 복구할 수 있다. 다른 이슈의 작업 파일은 수정하지 않는다.
- 제품 판단 질문은 없다. Figma와 최신 Notion 댓글이 모두 가운데 정렬을 요구한다.
