# 8번 한/A 토글 · iOS/Android 수정 계획 v6

## 선택·상태

- Notion: [Home 한/A 터치 영역](https://app.notion.com/p/40ce639fc7a4804981e2f4b81e2c775d), `40ce639f-c7a4-8049-81e2-f4b81e2c775d`, `In progress`.
- 단계: 수정·검증. 사용자의 “필사화면 토글 디자인을 홈화면과 동일하게 하자”와 이어진 “진행”을 승인 기록으로 남긴다. v5의 터치 수정·검증을 승인했고, Android 필사 토글도 홈 디자인으로 맞추라는 직접 지시를 v6에 반영한다. 양 플랫폼 필사 토글의 홈 스타일은 승인된 Figma 예외다. 계정 경로는 사용자 요청으로 제외한다.
- 현재 AS-IS 기록: [8번 교차 플랫폼 보고서](../design-qa/2026-11-08-home-locale-cross-platform-report.html). 화면 기획: [Home·필사 컴포넌트 기준](2_home.md).

## 이슈 원문과 재현 근거

> AOS 에 비해 iOS 변환 버튼 클릭 시, 입력화면으로 적용되는 경우가 빈번한것 같아
> 혹시 AOS 와 동일하게 터치반경이 적용되었는지 확인가능할까요?
> 가능하다면 터치반경을 확대시키고 싶습니다!

- iOS iPhone 17e/iOS 26.5 시뮬레이터: 홈 Light/Dark의 제한된 좌·우·상·하 경계 XCTest는 통과했다. 이는 제보 배포본의 오탭이나 필사 화면 경계가 통과했다는 뜻이 아니다. 필사 화면의 현재 실행 캡처는 [전체 화면](../design-qa/assets/2026-11-08-cross-platform-home-locale/ios-typing-current-full-frame.png)이며 토글 중앙 탭만 기존 XCTest가 검사했다. **필사 바깥 경계 탭의 실제 실패는 아직 별도 테스트로 재현하지 않았다.**
- Android Galaxy S25 Ultra/Android 17 실기기: 보이는 노란 캡슐의 왼쪽 끝 `(865,460)` 탭은 전환에 실패했고 중앙 탭은 전환됐다. [실기기 AS-IS](../design-qa/assets/2026-11-08-cross-platform-home-locale/android-before-ko.png).

## 확인된 원인과 남은 가설

- **iOS 홈:** `HomeView.swift:114`는 `HomeLocaleSwitch(..., expandsHomeHitArea: true)`를 전달한다. `HomeLocaleSwitch.swift:34-44`의 투명 패딩으로 약 76×44pt를 탭할 수 있다. 기존 `HomeUITests.swift:26-71`은 정해진 네 방향 좌표만 검증했다. 제보된 홈에서 카드 진입 오탭의 조건은 추가 재현이 필요하며 원인을 확정하지 않았다.
- **iOS 필사:** `TypingQuoteView.swift:91`은 확대 옵션을 전달하지 않아 기본값 `false`가 적용된다. 따라서 현재 보이는 약 60×28pt 토글 밖은 버튼의 탭 대상이 아니다. `TypingLayoutUITests.swift:62,69`는 중앙만 탭한다. 이전에 공유 컴포넌트 변경이 필사에도 이미 적용된 것처럼 설명한 판단은 잘못됐다.
- **iOS 디자인 결정:** Figma 홈 토글 `2929:13611`은 노란 60×28pt, 필사 Light/Dark 토글 `2929:18075`/`3087:28821`은 연보라 70×36pt다. 현재 필사 실행 화면은 홈용 노란 토글을 재사용한다. 사용자가 “필사화면 토글 디자인을 홈화면과 동일하게 하자”라고 승인했으므로, 이 차이는 **사용자 승인 Figma 예외**이며 시각 스타일 수정 대상에서 제외한다.
- **Android:** `LocaleSwitch.kt:38-43`은 `background → padding(rootPadding) → noEffectClickable` 순서다. 실기기에서 보이는 캡슐의 x=865까지와 클릭 bounds의 시작 x=871이 어긋난다.
- **Android 필사 표시:** `TypingQuoteView.kt:345-352`는 공유 토글의 보라색 기본값과 필사 전용 큰 패딩·글꼴을 사용하고, `FigmaHomeContent.kt:318-325`는 홈용 노란색·작은 패딩을 사용한다. 사용자 지시대로 필사 호출을 홈과 같은 값으로 맞춘다. Android 필사 Figma 원본과의 색·크기 차이는 승인 예외로 기록한다.

## Figma 목표·컴포넌트

- Figma 파일: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. 홈 Light/Dark 전체 프레임 `2929:13556`/`3039:26518`, 토글 `2929:13611`. 필사 Light/Dark 전체 프레임 [`2929:17920`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-17920)/[`3087:28815`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3087-28815), 토글 [`2929:18075`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-18075)/[`3087:28821`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3087-28821).
- [필사 Light Figma 원본](../design-qa/assets/2026-11-08-cross-platform-home-locale/figma-typing-toggle-light-2929-18075.png) · [Dark Figma 원본](../design-qa/assets/2026-11-08-cross-platform-home-locale/figma-typing-toggle-dark-3087-28821.png). 토글 색·크기만은 사용자 결정에 따라 홈 스타일을 적용하고, 나머지 전체 프레임은 Figma 기준으로 대조한다. 수정 후 iOS 런타임 전체 화면을 새로 캡처한다.
- `HomeLocaleSwitch`: 한/A 선택과 터치 영역. `HomeView`: 노란 60×28pt 토글과 아래 명언 카드 경계. `TypingQuoteView.topSection`: 사용자 결정에 따른 같은 노란 토글과 뒤로가기·입력 영역. 대상 상태는 한국어/영어 × Light/Dark, 필사 키보드 표시/숨김이다.

## 해결 설계와 코드 수준 변경

1. **iOS 필사 터치:** `TypingQuoteView.swift:91`에서 확대 터치 영역을 명시적으로 켠다. 공유 `HomeLocaleSwitch.swift`의 `expandsHomeHitArea`는 `expandsHitArea`로 이름을 바꾸고 기존 투명 패딩 및 `contentShape(Rectangle())`를 유지한다. `HomeView.swift:114` 호출도 새 이름으로 바꾼다. 홈의 시각 크기·위치와 선택 상태 변화는 유지한다.

   ```swift
   // HomeLocaleSwitch.swift
   var expandsHitArea = false
   // HomeView.swift / TypingQuoteView.swift
   HomeLocaleSwitch(selected: $selectedLocale, expandsHitArea: true)
   ```

   필사에서는 노란 60×28pt 토글 바깥에도 기존 홈과 같은 투명 패딩을 적용해 탭 높이를 약 44pt로 만든다. 상단 뒤로가기나 입력 영역과 겹치지 않는지 실행 좌표로 확인한다. 토글 탭은 화면 이동 없이 `selectedLocale`만 한↔A로 바꾼다. API·TCA reducer 변경은 없다. Android의 Compose `Modifier.clickable` 영역과 같은 역할을 SwiftUI `Button`의 `contentShape`와 패딩이 맡는다.
2. **Android 터치:** `presentation/src/main/java/com/arakene/presentation/ui/home/LocaleSwitch.kt:38-43`의 modifier를 `background → noEffectClickable → padding(rootPadding)` 순서로 옮긴다. 보이는 캡슐 전체가 클릭 영역에 들어가게 한다. 언어 변경 값·API는 유지한다.

   ```kotlin
   .background(containerColor, RoundedCornerShape(99.dp))
   .noEffectClickable { setSelected(nextLocale) }
   .padding(rootPadding)
   ```
3. **Android 필사 표시:** `TypingQuoteView.kt`의 `TypingQuoteTopSection`에서 홈 `FigmaHomeContent.kt`와 동일한 `LocaleSwitch` 파라미터(기본 글꼴·패딩, 노란 `#FFCB5C` 배경, 흰 선택 배경, `#212121` 글자)를 전달한다. 홈·문장 상세 호출과 공유 기본값은 건드리지 않는다. 필사 Preview가 현재 토글을 의도적으로 제외하므로, 실행 화면으로 최종 확인한다.

## 검증·완료 조건

- 수정 전 iOS 필사 토글의 실제 프레임과 바깥 탭 좌표를 측정해 실패/현재 동작을 기록한다. 수정 후 iPhone 17e 시뮬레이터에서 홈 카드 경계 및 토글 네 방향, 필사 토글 네 방향을 Light/Dark·한/영으로 탭한다. 토글은 언어만 바뀌고 해당 화면에 남아야 하며, 홈 카드 내부 탭은 필사로 이동해야 한다. 필사 뒤로가기와 본문 입력 탭도 유지한다.
- iOS `HomeUITests` 경계 테스트를 재실행하고 `TypingLayoutUITests`에 필사 바깥 경계 테스트를 추가한다. 필사 시각 컴포넌트와 전체 프레임을 Figma Light/Dark와 비교하되 **토글 색·크기는 승인된 홈 스타일 예외**로 기록하고 수정 전/후 전체 화면을 저장한다. 최대 5차 비교 후에도 예외 이외의 차이가 남으면 완료로 표시하지 않는다.
- Android 연결 Galaxy에서 실패 좌표 `(865,460)`, 다른 가장자리, 중앙, 카드 경계를 재검증한다. 공유 토글을 쓰는 홈·필사·문장 상세를 회귀 검사하고 현재 소스의 CLI Preview/component tree를 Figma와 비교한다. 필사 토글은 홈 스타일 승인 예외로 비교한다.
- **완료 판정:** iOS와 Android 모두 해당 가장자리 탭·화면 이동 경계가 통과하고, iOS 전체 화면은 승인된 토글 스타일 예외를 제외하고 Figma와 일치하며 플랫폼별 실행 증거가 보고서에 붙었을 때만 8번을 완료로 기록한다.

## 위험·복구·다음 단계

- 투명 버튼 영역이 뒤로가기 또는 인접 카드 탭을 가릴 수 있다. 실제 좌표 회귀 테스트로 검사하고 겹치면 패딩 방향·값을 해당 화면 안에서 조정한다. 공유 컴포넌트 변경은 `HomeView`, `TypingQuoteView`, `QuoteDetailView` 호출을 모두 확인한다.
- v5의 iOS 필사 표시 유지 결정은 그대로 적용한다. Android 필사에서는 같은 사용자 지시를 구현하기 위해 표시 파라미터를 홈 값으로 바꾼다. 각 변경은 해당 파일 범위에서 되돌릴 수 있다.

## 승인 후 실행 결과 · 2026-11-08

- iOS: iPhone 17e/iOS 26.5 시뮬레이터의 Home·Typing Light/Dark 경계 XCTest 2/2 통과. 수정 전 같은 필사 경계 좌표도 전환돼 제보된 간헐적 iOS 오탭은 재현되지 않았다. [실행 QA](../design-qa/2026-11-08-home-locale-40ce639f-qa.md).
- Android: Galaxy S25 Ultra/Android 17 실기기의 기존 실패 좌표 `(865,460)`와 Home·Typing 각 네 가장자리 탭이 전환됐다. Typing은 홈과 같은 노란 디자인이며, 상단·Light/Dark 전체 Preview가 현재 소스로 렌더됐다. [Android QA](../../../../AndroidStudioProjects/Fillsa/docs/design-qa/2026-11-08-home-locale-40ce639f-qa.md).
- 기능은 양 플랫폼 표적 범위에서 통과했다. 전체 조립 화면의 Figma 최종 수용은 fixture/시스템 영역 차이, Android Dark 실기기와 문장 상세 경로 미검증으로 Blocked다. [AS-IS/TO-BE HTML](../design-qa/2026-11-08-home-locale-cross-platform-report.html). Notion 상태는 `In progress`로 유지했다.
