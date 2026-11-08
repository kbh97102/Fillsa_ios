# 2026-11-07 · 선택된 iOS Notion QA 11건 색인

- 기준: `QA Checklist` 데이터 소스 `20fe639f-c7a4-81a4-b822-000b5d57112e`, 2026-11-06 재조회. `Completed`가 아닌 14건 중 `Device`에 iOS가 명시된 12건에서 사용자가 2번 오전 9시 알림을 제외한 **11건**. 원래 번호는 Notion page ID 매핑을 위해 유지한다. 기존 보고서의 통과는 해당 컴포넌트·기능 범위이며 전체 Figma 화면 수용이나 실제 계정/서버 검증을 뜻하지 않는다.
- 초기 조사 코드 기준: `c11ac42`. 이 색인은 이슈별 승인·설계·보고를 대체하지 않는다. Notion 상태는 변경하지 않았다.
- 2026-11-07 사용자가 “2번의 이슈는 들어오면 안 돼”라고 정정해 2번을 이 실행 색인에서 제거했다. 나머지 계획·QA·보고는 이슈별로 연결한다.
- Notion 실제 기획·Figma 화면 14개·컴포넌트 5개 [재점검 HTML](2026-11-07-notion-figma-recheck.html) · [Markdown](2026-11-07-notion-figma-recheck.md): 기존 기준 이미지 16/16 바이트 일치, 이슈별 남은 검증과 현재 제품 범위 기록.
- 2026-11-08 교차 플랫폼 재검증: 사용자의 변경 지시에 따라 iOS는 iPhone 17e/iOS 26.5 **시뮬레이터**, Android는 Galaxy S25 Ultra/Android 17 **연결 실기기**로 실행했다. iOS 표적 XCTest 11건의 첫 실행은 10 통과·1 실패였고, 실패 원인인 첫 실행 알림 권한 창을 닫은 뒤 같은 Calendar 테스트 1/1 통과. Android 실기기에서 로그인·홈·달력·공유·미완료 저장 팝업을 캡처했다. 계정 경로는 사용자가 이번 범위에서 제외했다. 초기 재검증 뒤 8·11번 제품 코드를 별도 승인 계획에 따라 수정했다. Notion 상태는 변경하지 않았다.

## 2026-11-08 이슈별 사후 보고서

| 번호 | 교차 플랫폼 결과 | 원문·원인·해결·화면·코드 근거 |
|---|---|---|
| 1 | Android 앱 정보 Pass, iOS 시뮬레이터 Springboard 아이콘 Pass | [HTML](2026-11-08-app-name-cross-platform-report.html) · [QA](2026-11-08-app-name-cross-platform-qa.md) |
| 3 | 계정 경로 제외, Apple 프로필 서버 응답 미검증 | [HTML](2026-11-08-mypage-apple-profile-cross-platform-report.html) |
| 4 | 양 플랫폼 완료 불꽃 fixture 부분 통과; 실제 회원 저장 미검증 | [HTML](2026-11-08-home-streak-cross-platform-report.html) |
| 5 | iOS Light/Dark 팝업 딤 통과; Android 회원 경로 제외 | [HTML](2026-11-08-mypage-resign-dim-cross-platform-report.html) |
| 6 | 계정 탈퇴 경로 제외 | [HTML](2026-11-08-withdrawn-account-cross-platform-report.html) |
| 7 | iOS 회원 fixture 통과, Android 비회원 화면 관찰 | [HTML](2026-11-08-mypage-icons-cross-platform-report.html) |
| 8 | iOS 홈·필사 Light/Dark 경계 2/2 XCTest 통과; Android 홈·필사 Light 실기기 가장자리 통과·홈 스타일 통일; 전체 Figma 화면 Blocked | [AS-IS/TO-BE HTML](2026-11-08-home-locale-cross-platform-report.html) · [승인 계획 v6](../screens/2026-11-08-home-locale-40ce639f-cross-platform-plan.html) · [iOS QA](2026-11-08-home-locale-40ce639f-qa.md) |
| 9 | iOS Light/Dark 캐릭터 겹침 통과, Android fixture 관찰 | [HTML](2026-11-08-calendar-character-cross-platform-report.html) |
| 10 | 양 플랫폼 공유 화면·저장 JPEG 사각형 확인; iOS 첫 권한 요청 저장도 확인, 카카오 수신 미검증 | [HTML](2026-11-08-share-cross-platform-report.html) |
| 11 | iOS 결과 UI fixture 통과, Android 저장 분기 11/11 단위·Galaxy 비회원 미완료/오늘 완료 Pass, 일반 완료 Light/Dark Preview 부분 통과; 회원 실서버·전체 Figma Blocked | [AS-IS/TO-BE HTML](2026-11-08-typing-result-cross-platform-report.html) · [승인 계획 v2](../screens/2026-11-08-typing-result-3ffe639f-cross-platform-plan.html) · [Android QA](../../../../AndroidStudioProjects/Fillsa/docs/design-qa/2026-11-08-typing-result-3ffe639f-qa.md) |
| 12 | 양 플랫폼 로그인 UI 관찰; 계정 OAuth 제외 | [HTML](2026-11-08-login-cross-platform-report.html) |

위 표의 부분 통과는 양 플랫폼 전체 화면 수용을 뜻하지 않는다. 8번은 양 플랫폼 토글 기능 검증을 마쳤지만 iOS 제보 오탭의 수정 전 재현, Android Dark/문장 상세 실기기, 전체 Figma 화면 수용이 남았다. 11번 저장 날짜 분기는 수정하고 단위 검증했지만 회원 실서버 및 일반 완료 조립 화면은 미검증이다.

| 번호 | Notion 이슈 | 현재 판단 | 이슈별 문서 |
|---|---|---|---|
| 1 | [Fiilsa → Fillsa](https://app.notion.com/p/Fiilsa-Fillsa-410e639fc7a48069be54f0fd36673026) `410e639f-c7a4-8069-be54-f0fd36673026` | Android 앱 정보 Pass, iOS 시뮬레이터 아이콘 라벨 Pass | [계획 HTML](../screens/2026-11-06-app-name-410e639f-plan.html) · [MD](../screens/2026-11-06-app-name-410e639f-plan.md) · [2026-11-08 교차 플랫폼 QA](2026-11-08-app-name-cross-platform-qa.md) · [사후 HTML](2026-11-08-app-name-cross-platform-report.html) |
| 3 | [Apple 로그인 후 My Page 프로필](https://app.notion.com/p/40ee639fc7a480edbe72d76f93a2885f) `40ee639f-c7a4-80ed-be72-d76f93a2885f` | 조사 완료; 실제 Apple 계정·서버 응답 부재로 코드 원인 및 수정 Blocked | [계획 HTML](../screens/2026-11-06-mypage-profile-40ee639f-plan.html) · [MD](../screens/2026-11-06-mypage-profile-40ee639f-plan.md) · [조사 HTML](2026-11-06-mypage-profile-40ee639f-research.html) |
| 4 | [Home 연속필사 불꽃](https://app.notion.com/p/Home-40de639fc7a4803ca620ed225eba2a24) `40de639f-c7a4-803c-a620-ed225eba2a24` | v2 월간 `todayCompleted` 연결·Dark 선택 원 수정, 4상태 UI 1/1 통과; 전체 Figma 화면 Blocked | [계획 HTML](../screens/2026-11-06-home-streak-40de639f-plan.html) · [MD](../screens/2026-11-06-home-streak-40de639f-plan.md) · [QA](2026-11-06-home-streak-40de639f-qa.md) · [AS-IS/TO-BE](2026-11-07-home-streak-40de639f-report.html) |
| 5 | [My Page 탈퇴 팝업 딤](https://app.notion.com/p/40ce639fc7a480d98604e6eb63559b74) `40ce639f-c7a4-80d9-8604-e6eb63559b74` | 기존 수정·컴포넌트 검증 기록; 전체 화면 Blocked | [계획 HTML](../screens/2026-11-03-mypage-resign-40ce639f-plan.html) · [MD](../screens/2026-11-03-mypage-resign-40ce639f-plan.md) · [보고 HTML](2026-11-03-mypage-resign-40ce639f-report.html) · [QA](2026-11-03-mypage-resign-40ce639f-qa.md) |
| 6 | [탈퇴 계정 로그인 이동](https://app.notion.com/p/40ce639fc7a4808295c5e5d7a2fffaf2) `40ce639f-c7a4-8082-95c5-e5d7a2fffaf2` | 기존 가짜 HTTP 검증; 실제 두 기기·서버 Blocked | [계획 HTML](../screens/2026-11-03-login-withdrawn-40ce639f-plan.html) · [MD](../screens/2026-11-03-login-withdrawn-40ce639f-plan.md) · [보고 HTML](2026-11-03-login-withdrawn-40ce639f-report.html) · [QA](2026-11-03-login-withdrawn-40ce639f-qa.md) |
| 7 | [My Page 아이콘·로고](https://app.notion.com/p/40ce639fc7a4804a9d3cd4597ff8c6f2) `40ce639f-c7a4-804a-9d3c-d4597ff8c6f2` | 기존 표적 UI 검증; 전체 화면 Blocked | [계획 HTML](../screens/2026-11-03-mypage-icons-40ce639f-plan.html) · [MD](../screens/2026-11-03-mypage-icons-40ce639f-plan.md) · [보고 HTML](2026-11-03-mypage-icons-40ce639f-report.html) · [QA](2026-11-03-mypage-icons-40ce639f-qa.md) |
| 8 | [Home 한/A 터치 영역](https://app.notion.com/p/Home-40ce639fc7a4804981e2f4b81e2c775d) `40ce639f-c7a4-8049-81e2-f4b81e2c775d` | 11월 8일 양 플랫폼 기능 Pass; 전체 Figma 화면 Blocked, 제보 iOS 오탭 수정 전 미재현 | [승인 계획 v6](../screens/2026-11-08-home-locale-40ce639f-cross-platform-plan.html) · [사후 HTML](2026-11-08-home-locale-cross-platform-report.html) · [iOS QA](2026-11-08-home-locale-40ce639f-qa.md) |
| 9 | [Calendar 캐릭터·카드](https://app.notion.com/p/textbox-408e639fc7a4804dbcacd70a077de99f) `408e639f-c7a4-804d-bcac-d70a077de99f` | 기존 표적 UI 검증; 전체 화면 Blocked | [계획 HTML](../screens/2026-11-03-calendar-character-408e639f-plan.html) · [MD](../screens/2026-11-03-calendar-character-408e639f-plan.md) · [보고 HTML](2026-11-03-calendar-character-408e639f-report.html) · [QA](2026-11-03-calendar-character-408e639f-qa.md) |
| 10 | [공유 화면](https://app.notion.com/p/408e639fc7a480d2a244f2918f3e034c) `408e639f-c7a4-80d2-a244-f2918f3e034c` | 기존 아이콘·내보내기 검증; 전체 화면·카카오톡 수신 Blocked | [계획 HTML](../screens/2026-11-01-share-408e639f-plan.html) · [MD](../screens/2026-11-01-share-408e639f-plan.md) · [보고 HTML](2026-11-02-share-408e639f-report.html) · [QA](2026-11-01-share-408e639f-qa.md) |
| 11 | [필사 결과 팝업](https://app.notion.com/p/3ffe639fc7a48056b876d1ab3e28f520) `3ffe639f-c7a4-8056-b876-d1ab3e28f520` | 기존 UI+TCA 검증; 실서버·전체 화면 Blocked | [계획 HTML](../screens/2026-11-03-typing-result-3ffe639f-plan.html) · [MD](../screens/2026-11-03-typing-result-3ffe639f-plan.md) · [보고 HTML](2026-11-03-typing-result-3ffe639f-report.html) · [QA](2026-11-03-typing-result-3ffe639f-qa.md) |
| 12 | [로그인 Google·안내 정렬](https://app.notion.com/p/3ffe639fc7a480b0b19cf56f597ddba9) `3ffe639f-c7a4-80b0-b19c-f56f597ddba9` | 11월 4일 재제보 후 17e·SE Light/Dark 중앙 정렬 재검증 통과; 제보 배포본 미확인 | [계획 HTML](../screens/2026-11-03-login-google-3ffe639f-plan.html) · [MD](../screens/2026-11-03-login-google-3ffe639f-plan.md) · [보고 HTML](2026-11-03-login-google-3ffe639f-report.html) · [QA](2026-11-03-login-google-3ffe639f-qa.md) |

`Device`가 비어 있는 [로그인 시간 만료 팝업](https://app.notion.com/p/26be639fc7a48046b4afe4cfb5bf0d98)은 본문·기존 수정 기록이 Android 경로를 가리킨다. [공지사항 화면 광고 배경색](https://app.notion.com/p/25de639fc7a480d48d47ea7d07663793)은 본문·댓글이 비어 있고 iOS 플랫폼과 대상 Figma 노드가 없다. 둘 다 이번 “iOS 전부” 범위의 수정 대상으로 포함하지 않았다.
