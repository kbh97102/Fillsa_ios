# 8번 한/A 토글 · iOS 수정 QA

## Reference

- Notion: [Home > 한영변환 버튼 클릭반경 확대요청](https://app.notion.com/p/Home-40ce639fc7a4804981e2f4b81e2c775d), `40ce639f-c7a4-8049-81e2-f4b81e2c775d`, 2026-11-08 재조회.
- Figma: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. Home Light/Dark `2929:13556`/`3039:26518`, toggle `2929:13611`; Typing Light/Dark `2929:17920`/`3087:28815`, toggle `2929:18075`/`3087:28821`.
- Full-frame reference: [Home Light](assets/2026-11-03-home-locale-40ce639f/figma-home-light-2929-13556.png), [Typing Light](assets/2026-11-03-typing-prompt-3ffe639f/figma-light-2929-17920.png), [Typing Dark](assets/2026-11-03-typing-prompt-3ffe639f/figma-dark-3087-28815.png).
- User-approved Figma exception: Typing toggle uses the same yellow 60×28pt visual as Home, rather than Typing Figma's lavender 70×36pt visual. No new visible element or copy.
- Runtime: iPhone 17e simulator, iOS 26.5, 390×844pt/1170×2532px, ko-KR, Light/Dark, keyboard shown on Typing. [Typing Light full frame](assets/2026-11-08-cross-platform-home-locale/ios-after-xctest/F274C9A5-89B3-4540-9CC8-4B8D8849B73D.png), [Typing Dark full frame](assets/2026-11-08-cross-platform-home-locale/ios-after-xctest/C575CAE5-1D12-48CD-B435-0433FE3786E6.png), [Home Light](assets/2026-11-08-cross-platform-home-locale/ios-after-xctest/37478CBC-F858-4D67-88CA-7B713EAA9308.png), [Home Dark](assets/2026-11-08-cross-platform-home-locale/ios-after-xctest/B621305B-EE48-496D-B458-8ED5A6A4FF9A.png).
- Comparison method: entire uncropped Figma and simulator images side by side; component crop is the top-right switch in each full frame. Figma and simulator fixture text/keyboard differ, so pixel-perfect whole-screen Pass is not claimed.

## Component inventory

| Component | Figma node | State | Result |
|---|---|---|---|
| Home toggle | `2929:13611` | Light/Dark, 한/A, four edges | Functional Pass on simulator; existing visual retained |
| Typing toggle | `2929:18075`, `3087:28821` | Light/Dark, 한/A, four edges | Functional Pass; visual is user-approved Home-style exception |
| Home/Typing assembly | `2929:13556`, `3039:26518`, `2929:17920`, `3087:28815` | card boundary, keyboard | Feature interaction Pass; final full Figma comparison Blocked by fixture/system differences |

## Validation rounds

### Round 1 · 수정 전

- `HomeLocaleSwitch.expandsHomeHitArea` 기본값은 `false`; Home 호출만 `true`, Typing 호출은 기본값. 보이는 필사 토글은 약 60×28pt, 홈은 기존 투명 패딩으로 약 76×44pt.
- 새 필사 경계 XCTest를 수정 전 빌드에서 실행했다. 네 좌표의 전환은 모두 됐고, 뒤로가기 후 즉시 Home이라고 잘못 단정한 테스트 줄만 실패했다. 따라서 **시뮬레이터에서 제보된 필사 오탭을 재현했다고 주장하지 않는다.** 수정 전 `.xcresult`는 `/tmp/fillsa-locale-red-20261108.xcresult`에 있으며 임시 경로라 최종 증거로 사용하지 않는다.
- 추가 실패 원인: `saveAndBack`는 저장 흐름이므로 즉시 Home을 요구하지 않는다. 테스트에서 해당 단정을 제거하고 뒤로가기 버튼·키보드 접근성만 회귀 검사했다.

### Round 2 · 수정 후

- `HomeLocaleSwitch` 확대 옵션을 화면 독립 이름으로 바꾸고 Typing 호출에도 `true`를 전달했다. 기존 투명 패딩·`contentShape(Rectangle())` 적용 범위가 두 화면으로 늘었다.
- `xcodebuild test -project Fiilsa.xcodeproj -scheme Fiilsa -destination 'platform=iOS Simulator,id=CE56066E-B7A3-4A0D-8249-0095E5227289' -only-testing:FiilsaUITests/HomeUITests/testLocaleSwitchEdgeHitAreaDoesNotOpenTyping -only-testing:FiilsaUITests/TypingLayoutUITests/testLocaleSwitchVisibleEdgesStayOnTypingScreen CODE_SIGNING_ALLOWED=NO` → **2/2 Pass**. Typing은 Light/Dark 각각 좌·우·상·하 한↔A, 화면 유지, 뒤로가기 버튼·키보드 접근성을 확인했다. Home은 같은 네 방향과 카드 내부 진입을 확인했다.
- 수정 후 캡처는 위 네 전체 프레임이다. 토글의 색·크기는 홈 스타일로 유지된다. 투명 히트 영역은 캡처에 보이지 않으므로 XCTest 동작과 코드가 기능 증거다.

## Final assembled-screen result

- 기능: Home·Typing 경계 탭 **Pass**(iOS 시뮬레이터). 제보 배포본의 간헐적 오탭은 재현하지 못했으며 이번 샘플 좌표는 수정 전에도 전환됐다.
- UI: **Blocked**. 전체 프레임의 명언 fixture, 키보드 언어/표면, 시스템 영역이 Figma와 달라 최종 화면 픽셀 일치를 선언할 수 없다. 토글 스타일 차이만 사용자 승인 예외다.
- iPhone 실기기: 사용자 지시에 따라 이번 검증 대상에서 시뮬레이터로 전환했으므로 실행하지 않았다.
