# 1번 · 마이페이지 탈퇴 팝업 배경 회색 처리 · 계획 v1

## 선택·승인 기록

- Notion: [마이페이지 > 탈퇴팝업 > 배경회색 처리](https://app.notion.com/p/40ce639fc7a480d98604e6eb63559b74) (`40ce639f-c7a4-80d9-8604-e6eb63559b74`)
- 원본 생성: 2026-11-02 08:09 UTC · 마지막 수정: 2026-11-02 08:13 UTC · 조회: 2026-11-03
- 계획 버전: v1 · 단계: **수정·검증 진행** · 승인 발언: 사용자는 v1 HTML·Markdown을 전달받은 뒤 2026-11-03 “나머지도 순차적으로 바로 진행해줘 한번에 보고서 받아볼게”라고 요청했다. 승인 범위는 이 문서의 1번 이슈 수정·검증이다.
- 제품 범위 확인: 사용자는 2026-11-03 이 대화에서 **현재 회원 전용·3탭을 유지하고, 탈퇴 팝업 카드와 전체 딤만 Figma Light/Dark에 맞춘다**고 답했다.
- 다음 행동: 확보한 수정 전 런타임 증거를 기준으로 수정 → 검증 → 이슈별 보고 순으로 진행한다.

## 문제와 UI 기준

Notion 원문은 `[AS-IS] 네비게이션 영역도 회색처리 필요`, `다크모드도 동일하게 네이게이션 영역 처리 필요`이다. 페이지 댓글은 0건이다. [제보 당시 AS-IS](../design-qa/assets/2026-11-03-mypage-resign-40ce639f/notion-as-is.png)는 팝업 뒤 본문이 어두워진 반면 하단 3탭 바가 밝게 남은 상태다. [제보 당시 TO-BE](../design-qa/assets/2026-11-03-mypage-resign-40ce639f/notion-to-be.png)는 하단 영역도 어둡다. 두 이미지는 이번 실행 캡처가 아니다.

Figma 파일: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X

| 상태 | 전체 프레임 | 기준 이미지 | 크기·핵심 수치 |
|---|---|---|---|
| Light | [2936:20033](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2936-20033) | [PNG](../design-qa/assets/2026-11-03-mypage-resign-40ce639f/figma-light-2936-20033.png) | 360×720, 딤 `#212121` 80%, 카드 320×189 |
| Dark | [2936:20153](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2936-20153) | [PNG](../design-qa/assets/2026-11-03-mypage-resign-40ce639f/figma-dark-2936-20153.png) | 360×720, 딤 `#212121` 80%, 카드 320×189 |

Figma 프레임은 비회원 카드·4탭을 표시한다. 현재 제품의 회원 전용·3탭과 다르므로 사용자가 확인한 범위에 따라 팝업 및 딤의 컴포넌트 수치·범위만 적용한다. 배경 화면의 구성이나 탭 수는 이 이슈에서 바꾸지 않는다.

## AS-IS와 원인

- 수정 전 기준: `stage` `be3d680ac00d7446c22d5ab348f5ffb3a7dbbf66`, 시작 시 작업 트리 깨끗함.
- `MyPageView`의 `ZStack` 안에 `MyPageResignDialog`가 있다. `AppView.mainTabContent`는 `MyPageView` 아래에 `FillsaBottomNavigationBar`를 형제로 조립한다. 팝업 배경의 `Color.black.opacity(0.32).ignoresSafeArea()`는 하단 탭바보다 낮은 화면 계층에 있고 Figma의 `#212121` 80%와 색·불투명도도 다르다.
- 기존 `MyPageUITests.test_memberAccountDeletionDialogMatchesFigmaLayoutAndCopy`는 iPhone 17 Pro / iOS 26.4.1에서 통과했다. 카드 320×189, 버튼 142×49, 문구·간격만 검사한다. 하단 딤은 검사하지 않는다.
- 2026-11-03 Simulator 접근이 복구되어 iPhone 17e / iOS 26.4에서 회원 fixture의 팝업을 직접 열고 [Light](../design-qa/assets/2026-11-03-mypage-resign-40ce639f/runtime-asis-light-popup-17e-full.png)·[Dark](../design-qa/assets/2026-11-03-mypage-resign-40ce639f/runtime-asis-dark-popup-17e-full.png) 전체 화면을 CLI로 캡처했다. 두 상태 모두 본문은 어두워지지만 하단 3탭은 팝업 전 밝기를 유지한다. **현 커밋에서 재현 완료**. 캡처는 1170×2532px = 390×844pt이다.
- XCTest 첫 실행은 샌드박스 밖 Swift 캐시 쓰기 실패로 중단됐고, 승인된 제한 없는 재실행은 통과했다.

## 해결 설계

1. `MyPageFeature.State.isResignDialogPresented`가 팝업 표시의 단일 상태로 남는다. `resignTapped`/`resignDialogDismissed`/`resignConfirmed` 액션과 탈퇴 API 효과는 그대로 사용한다. Android의 MVI ViewModel 상태·이벤트와 같은 역할이다.
2. `MyPageResignDialog`의 조립 위치를 `MyPageView` 내부에서 `AppView` 최상위 `ZStack`으로 옮긴다. 탭바까지 포함한 `mainTabContent` 위에 그리되 전역 로딩 오버레이 아래에 둔다. 테마 팝업과 같은 루트 배치 방식이며 새 도메인·데이터 계층이나 별도 상태는 만들지 않는다.
3. 딤은 Figma 레이어 `2936:20117`/`2936:20249`의 `#212121` 80%를 화면 모서리와 시스템 safe area까지 적용한다. 카드 320×189, 기존 문구, 버튼과 액션은 유지하고 Figma 팝업 영역과 전후 캡처를 비교해 이 이슈 범위의 차이만 보정한다.
4. 팝업 표시 중 하단 탭이 눌리지 않아야 하며, 취소·바깥 탭은 기존 닫기 동작을 유지한다. 탈퇴 확정은 이 이슈에서 실행하지 않고 2번 기능 이슈와 분리한다. 앱 전역 로딩이 켜지면 로딩 오버레이가 최상단이다.

대안은 `MyPageView`의 딤만 확대하거나 탭바에 별도 딤을 추가하는 것이다. 이는 팝업 카드와 딤이 서로 다른 계층에 남아 safe area·회전·기기 높이에서 경계가 어긋날 수 있다. 루트에 팝업 전체를 한 번 배치하는 쪽을 권장한다.

## 변경 순서

1. 수정 전 Light/Dark 회원 fixture 전체 화면은 이미 확보했다. `FiilsaUITests/MyPageUITests.swift`에 하단 탭 딤을 검사하고 전체 화면 `XCTAttachment`를 남기는 표적 회귀 테스트를 추가한다.
2. `Fiilsa/Presentation/MyPage/MyPageView.swift`: 내부 탈퇴 팝업 조립을 제거한다. 화면 본문과 토스트는 유지한다.
3. `Fiilsa/App/AppView.swift`: My Page 선택·팝업 표시 상태에서 `MyPageResignDialog`를 탭바 위의 루트 오버레이로 조립하고 기존 TCA 액션에 연결한다.
4. `Fiilsa/Presentation/MyPage/MyPageResignDialog.swift`: 딤 색·불투명도를 Figma 값으로 맞춘다. 전후 비교에서 확인된 카드의 이슈 범위 차이가 있으면 해당 컴포넌트만 보정한다.
5. [My Page 화면 문서](5_mypage.md), [독립 QA 기록](../design-qa/2026-11-03-mypage-resign-40ce639f-qa.md), `docs/development-progress.md`와 AS-IS/TO-BE HTML 보고서를 실제 결과에 맞춰 갱신한다. 2~9번 이슈의 수정은 이 승인 범위에 포함되지 않는다.

## 검증·완료 조건

- iPhone 17e / iOS 26.4에서 수정 전과 후의 Light/Dark 회원 전용·3탭 전체 화면을 같은 fixture·기기·상태로 확보한다. 팝업 카드, 본문, 3탭 바, status bar, home indicator까지 보존한다.
- `xcodebuild ... -only-testing:FiilsaUITests/MyPageUITests ... test`로 팝업 문구·크기·취소 및 테마 팝업 회귀를 확인한다. 새 테스트는 하단 탭을 포함한 딤 범위와 캡처를 확인한다.
- 컴포넌트(딤·카드)부터 조립 화면 순으로 Figma Light/Dark와 비교한다. 첫 비교를 1차로 기록하고, 수정 후 매번 완전한 비교를 반복하되 최대 5차다. 각 차수의 차이·수정·결과와 원본 캡처 및 비교 이미지를 QA 기록에 남긴다.
- Figma 원본은 360×720 비회원·4탭이고 실행 목표는 iPhone 17e 390×844 회원·3탭이다. 사용자 승인 범위 밖인 배경 구성·탭 수·기기 크기 차이는 명시한다. 같은 전체 프레임 기준으로 최종 수용을 증명할 수 없으면 화면 전체 결과는 `Blocked`로 남기며, 팝업·딤의 부분 검증만 `Pass`로 표시한다. 실제 수정 후 런타임 캡처 없이 완료를 선언하지 않는다.
- 탈퇴 API, 로그인 이동, Notion 상태는 바꾸지 않는다.

## 위험·복구·결정

- 루트 오버레이 이동 시 팝업이 토스트·전역 로딩·테마 팝업과 겹치는 순서를 확인한다. 취소 뒤 탭이 다시 동작하는지도 확인한다.
- 변경 전 `stage` 커밋과 이 이슈별 diff를 보존하고, 문제가 있으면 이 이슈의 파일 변경만 되돌린다.
- 남은 제품 결정: 없음. 회원 전용·3탭 유지와 팝업·딤 적용 범위는 사용자 확인 완료. v1 계획 전달 후 진행 요청을 받았다.
