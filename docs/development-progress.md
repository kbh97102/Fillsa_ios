# Development Progress

## 2026-11-21 · 필사 저장 후 날짜별 완료 조회

- 사용자 “좋아 안드로이드 동작에 맞춰서 수정해보자” 승인으로 iOS 타이핑 저장 후 월간 목록 검색을 저장 문장의 날짜별 GET으로 교체했다. 날짜·문장 ID·`completed`를 검증하고 기존 4종 팝업 정책을 유지한다. 연결 iPhone 실서버에서 재저장 `completedChanged=false`와 현재 `completed=true`를 확인했다. iPhone 17 Pro iOS 26.5 단위 164/164, 주요 화면 UI 15/15 통과. 전체 UI는 Home 툴팁·My Page 테마 대화상자 좌표 2건 실패(84/86, 단독 재실행 동일)로 배포 전 점검은 Fail. 전체 Figma 시각 수용과 원래 제보 당시 재현도 Blocked. [QA](design-qa/2026-11-21-typing-completion-qa.md) · [코드 수준 AS-IS/TO-BE HTML](design-qa/2026-11-21-typing-completion-asis-tobe.html).

## 2026-11-15 · Notion 1번 Calendar 집계 List 이동 제거

- 사용자 `ㄱㄱ`로 공통 계획 v1 승인 후 `CalendarCountSection`의 하트·불꽃 단일 Button과 TCA `countTapped`/`quoteListSelected` 분기를 제거했다. iPhone 17e/iOS26.5에서 수정 전 Light/Dark 4회 탭 모두 List 이동을 재현했고 수정 후 4회 모두 Calendar 유지. 명언 카드 Home·List fixture 회귀 2/2 통과, Light 전체 PNG 전후 동일 해시. [iOS QA](design-qa/2026-11-15-calendar-list-414e639f-qa.md) · [공통 AS-IS/TO-BE 보고서](../../../AndroidStudioProjects/Fillsa/docs/design-qa/2026-11-15-calendar-list-414e639f-report.html). 전체 Figma 360pt 대 런타임 390pt 및 기존 차이로 최종 시각 검증은 Blocked. Notion 상태는 변경하지 않았다.

## 2026-11-15 · Notion QA 5·6번 후속 검증과 공유 첫 클릭 수정

- [5번 계획 v2](screens/2026-11-15-calendar-character-408e639f-plan-v2.md) 승인 후 현 소스의 Calendar 미필사 캐릭터/카드 탭 Light·Dark 검사 2/2 통과를 확인했다. 기존 v1 코드가 동작해 새 제품 코드 변경 없음. [5번 독립 QA](design-qa/2026-11-15-calendar-character-408e639f-qa.md) · [코드 수준 보고서](design-qa/2026-11-15-calendar-character-408e639f-report.html). 테스터 빌드·전체 Figma 화면은 Blocked.
- [6번 계획 v2](screens/2026-11-15-share-408e639f-plan-v2.md) 승인 후 카카오톡 버튼 첫 탭의 빈 흰 시트를 현재 iOS 시뮬레이터에서 재현했다. `ShareView`의 공유 이미지/표시 Boolean을 단일 이미지 item과 `.sheet(item:)`으로 교체해 Light/Dark 첫·재탭을 통과시켰다. 저장·복사·직사각형 이미지·Calendar 진입·Home 버튼을 포함한 관련 회귀 6/6, Home 첫 진입 후 공유 1/1 Pass. [6번 독립 QA](design-qa/2026-11-15-share-408e639f-qa.md) · [코드 수준 보고서](design-qa/2026-11-15-share-408e639f-report.html). 실제 카카오톡 앱 수신과 Share 전체 Figma 화면은 Blocked. 두 Notion 상태는 In progress 유지.

## 2026-11-08 · Notion 11번 필사 결과 팝업 교차 플랫폼 수정

- [계획 v2](screens/2026-11-08-typing-result-3ffe639f-cross-platform-plan.md) 승인 후 Android 저장 결과 분기를 POST 성공→해당 날짜 GET daily.completed→과거 완료 때 GET member-streaks.isTodayWritten으로 변경하고 일반 완료 팝업/Figma 인사 캐릭터를 추가했다. Android 단위 11/11, Galaxy 비회원 미완료·오늘 영어 문장 연속 완료·확인 후 홈 복귀 통과. 일반 완료 Light/Dark 카드 Preview와 iOS 시뮬레이터 4종 UI fixture를 확인했다. [AS-IS/TO-BE 보고서](design-qa/2026-11-08-typing-result-cross-platform-report.html) · [Android QA](../../../AndroidStudioProjects/Fillsa/docs/design-qa/2026-11-08-typing-result-3ffe639f-qa.md). 회원 실서버와 일반 완료 조립 화면/전체 Figma는 사용자 계정 경로 제외 및 fixture 차이로 Blocked. Notion In progress 유지.

## 2026-11-08 · Notion 8번 한/A 토글 교차 플랫폼 수정

- 사용자 “필사화면 토글 디자인을 홈화면과 동일하게 하자”와 “진행” 승인 후 [계획 v6](screens/2026-11-08-home-locale-40ce639f-cross-platform-plan.md)에 따라 iOS 필사에도 기존 홈의 투명 터치 패딩을 적용하고, Android `LocaleSwitch`의 클릭 modifier를 내부 패딩 앞으로 옮겼다. Android 필사 토글은 홈의 노란 색·글꼴·패딩을 사용한다. iOS iPhone 17e 시뮬레이터 Home·Typing Light/Dark 경계 XCTest 2/2 통과, Android Galaxy S25 Ultra 실기기 Home·Typing Light 네 방향 탭 및 카드 진입 통과. [iOS QA](design-qa/2026-11-08-home-locale-40ce639f-qa.md) · [AS-IS/TO-BE HTML](design-qa/2026-11-08-home-locale-cross-platform-report.html). iOS 수정 전 같은 좌표는 전환돼 간헐적 제보 오탭은 미재현이며, 전체 Figma 화면 수용·Android Dark 실기기·문장 상세 실화면은 Blocked. Notion 상태는 변경하지 않았다.

## 2026-11-08 · Notion 잔여 11건 교차 플랫폼 재검증

- 사용자가 iOS 검증을 시뮬레이터로 전환하고 계정 경로를 이번 범위에서 제외했다. iPhone 17e/iOS 26.5 시뮬레이터 현재 소스 빌드 성공, 표적 XCTest 11건 중 10건 통과·1건은 첫 실행 알림 팝업 간섭으로 실패한 뒤 같은 Calendar 테스트 1/1 재실행 통과. 공유 사진 저장 테스트는 최초 Photos 권한 팝업 직후 성공 문구 단언 실패, 권한 허용 후 1/1 재실행 통과. 두 실행 모두 Photos JPEG가 생성되고 해시가 일치하며 모서리는 사각형임을 확인했다. Android Galaxy S25 Ultra/Android 17 연결 실기기에서 현재 1.0.35 APK를 실행해 홈·달력·공유·로그인·미완료 저장 팝업 등을 캡처했다.
- 1번 앱 이름은 Android 앱 정보와 iOS 시뮬레이터 Springboard 아이콘 라벨 모두 `Fillsa`로 확인했다. 8번 Android 한/A 캡슐 가장자리 터치 실패, 11번 Android 완료 날짜 분기 결함은 남아 있다. 3·6번 계정 경로와 5·7번 Android 회원 부분은 사용자 제외 범위다. [11건 결과 색인](design-qa/2026-11-06-open-ios-qa-index.md) · [1번 교차 플랫폼 QA](design-qa/2026-11-08-app-name-cross-platform-qa.md). 이번 재검증에서 제품 코드와 Notion 상태는 변경하지 않았다.

## 2026-11-07 · Home 연속필사 날짜 데이터·Dark 선택 원 v2

- [Notion 당일 연속필사 기획](https://www.notion.so/293e639fc7a480089621fa884d2d00c0)에 맞춰 Home 불꽃 날짜를 주간 일반 완료에서 월간 `todayCompleted`로 바꿨다. 보이는 7일의 월 경계 두 달 조회와 월별 캐시를 추가했고, Figma Dark `3039:26518`의 선택 날짜 원을 흰색·보라 테두리·짙은 숫자로 고쳤다. 당일/일반 완료 불일치와 월 경계 등 Home 단위 테스트 최종 실행 통과, 선택 미완료/완료 × Light/Dark UI 테스트 1/1 통과 및 전체 캡처 4개 확보. 반복 실행에서 주간 API 테스트가 이전 요청을 읽던 문제는 스트림 초기화로 해결했다. 2026-11-07 실제 iPhone에서 오늘 필사를 저장해 완료 팝업·Home 불꽃을 확인했고, 월간 API 200에서 `todayCompleted`가 false→true로 바뀐 것을 확인했다. [독립 QA](design-qa/2026-11-06-home-streak-40de639f-qa.md) · [AS-IS/TO-BE HTML](design-qa/2026-11-07-home-streak-40de639f-report.html). 전체 화면은 Figma와 기기 크기·광고 영역 차이로 Blocked, 원 제보 당시 서버 값은 미확정.

## 2026-11-07 · Notion 실제 기획·Figma 재점검

- [재점검 기록](design-qa/2026-11-07-notion-figma-recheck.md): 선택 11건의 QA 원문/댓글과 연속필사 기획·월간 API를 다시 확인했다. 새 Figma 화면 14개·컴포넌트 5개 중 기존 기준이 있는 16개는 파일 바이트가 모두 일치했다. 회원 전용 3탭·광고 미노출은 승인된 출시 범위이므로 Figma 전체 프레임과의 차이를 이 이슈 수정으로 되돌리지 않는다. 2번 알림은 제외하고 Notion 상태는 변경하지 않았다.

## 2026-11-07 · iOS Notion QA 4번 Home 날짜 불꽃

- 사용자가 모든 계획을 본 뒤 “진행”이라고 답한 범위에서 [4번 계획](screens/2026-11-06-home-streak-40de639f-plan.md)의 선택+완료 날짜를 흰 선택 원+기존 불꽃으로 표시했다. Light/Dark 전체 캡처의 16일 불꽃 누락을 재현하고 `HomeWeekStrip`의 불꽃 조건 한 줄을 완료 데이터 기준으로 바꿨다. UI 테스트 RED 0/1 → GREEN 1/1, Home 단위+UI 회귀 55/56 통과(기존 툴팁 화살표 위치 실패 1건). [독립 QA](design-qa/2026-11-06-home-streak-40de639f-qa.md)·[AS-IS/TO-BE HTML](design-qa/2026-11-07-home-streak-40de639f-report.html). Figma에 없는 조합과 전체 크기·광고 영역 차이로 최종 화면 수용 Blocked. 원 제보의 서버 완료 데이터 미확정. Notion 변경 없음.

## 2026-11-07 · iOS Notion QA 2번 제외

- 사용자가 “2번의 이슈는 들어오면 안 돼”라고 정정했다. [보존된 계획](screens/2026-11-06-alert-nine-am-40ee639f-plan.md)과 [QA 기록](design-qa/2026-11-06-alert-nine-am-40ee639f-qa.md)에 범위 제외를 남겼고, 이번 실행의 알림 코드·테스트 변경과 보고서 연결은 제거했다. Notion 변경 없음.

## 2026-11-07 · iOS Notion QA 1번 앱 표시 이름

- 사용자 “진행”으로 [1번 계획 v1](screens/2026-11-06-app-name-410e639f-plan.md)을 승인받아 `CFBundleDisplayName`만 `Fillsa`로 바꿨다. Debug·Release 빌드, 생성 번들 이름/ID, iOS 26.4 App Library 전후 전체 캡처와 Springboard 홈 아이콘 아래 `Fillsa` 전체 캡처로 시스템 표시 이름을 확인했다. [독립 QA](design-qa/2026-11-06-app-name-410e639f-qa.md)·[AS-IS/TO-BE HTML](design-qa/2026-11-07-app-name-410e639f-report.html). 이후 사용자가 기존 데이터 폐기를 허용해 데이터 연속성을 완료 조건에서 제외했다(실제 삭제 없음). Figma 전체 화면 수용은 기준 프레임 부재로 Blocked이며 Notion 상태는 변경하지 않았다.

## 2026-11-06 · 열린 iOS Notion QA 12건 상태

- [이슈별 색인 HTML](design-qa/2026-11-06-open-ios-qa-index.html)·[Markdown](design-qa/2026-11-06-open-ios-qa-index.md)에 현재 단계·기존 보고서를 연결했다. 앱 이름과 Home 불꽃은 계획 검토 대기, 오전 9시 알림은 사용자 요청으로 보류, Apple 프로필은 조사만 완료했다.
- 11월 4일 Home 한/A 터치 영역과 로그인 안내 정렬 재제보를 반영했다. 현재 HEAD `c11ac42`에서 iPhone 17e·SE 각각 Home 경계 테스트 1건과 로그인 Light/Dark 2건이 통과했다. [Home 후속 QA](design-qa/2026-11-03-home-locale-40ce639f-qa.md)·[로그인 후속 QA](design-qa/2026-11-03-login-google-3ffe639f-qa.md)에 댓글·실행 캡처·한계를 추가했다. 제보 당시 배포 빌드와 기기는 불명이며 앱 코드·Notion은 변경하지 않았다.

## 2026-11-06 · My Page Apple 프로필 QA · 조사만

- 사용자 요청에 따라 [Notion 40ee639f 이슈 조사](design-qa/2026-11-06-mypage-profile-40ee639f-research.md)·[HTML](design-qa/2026-11-06-mypage-profile-40ee639f-research.html)만 수행했다. Apple 최초 승인 시 이름 제공과 iOS 요청→서버 응답→로컬 저장→My Page 표시 경로를 확인했다. 제보 계정의 서버 응답·Google/Apple 회원 연결 정책은 확인되지 않아 원인은 미확정이다. 앱 코드·Notion 상태 변경 없음.
- 2026-11-07 사용자의 2번 제외·나머지 수정 요청 후 다시 조회해도 원문·댓글은 같았다. 서버의 빈 nickname 덮어쓰기 수정은 Notion에 기록돼 있으나 배포·실계정 요청/응답 증거가 없어 iOS 코드 원인과 수정 위치를 특정할 수 없다. 무근거 데이터 변경을 하지 않고 실제 값 확보를 Blocked 조건으로 남겼다.

## 2026-11-03 · In progress 9건 순차 재검증

- [통합 보고 Markdown](design-qa/2026-11-03-open-ios-qa-nine-reverification.md)·[HTML](design-qa/2026-11-03-open-ios-qa-nine-reverification.html)에 Notion 원문, 기존 수정, 각 이슈의 새 XCTest·Simulator 증거, 부작용과 남은 검증 게이트를 분리했다. 모두 `In progress`를 유지했고 이번 재검증에서 Notion은 변경하지 않았다.
- 5번의 카드 상단 5pt 탭 실패를 Light/Dark에서 재현해 카드 버튼의 투명 패딩에 `contentShape(Rectangle())`를 지정했다. Calendar UI 13/13, 완료 액션·TCA 23/23 통과. 4번의 첫 상단 실패는 잘못 잡은 테스트 좌표였고 제품 코드는 되돌려 원래 코드에서 고친 좌표 테스트를 통과시켰다.
- 1번 My Page 전체 9/10의 테마 팝업 높이 실패와 4번 Home 전체 19/20의 스트릭 툴팁 화살표 실패는 기존 기록과 동일하다. 2·7·8·9번의 서버·실계정 동작은 가짜 API 결과와 구분해 Blocked/미검증으로 남겼다. Figma 전체 화면 수용은 기기·데이터 차이와 각 이슈의 잔여 사항을 통합 보고서에 명시했다.

## 2026-11-03 · iOS Notion QA 9건 후속 상태 전환

- [9건 종합 보고서](design-qa/2026-11-03-open-ios-qa-nine-fix-report.html). 사용자 후속 요청으로 Notion 1~5번을 `Not started`에서 `In progress`로 변경했다. 6~9번은 이미 `In progress`였으며 9건 모두 재조회했다. Notion 본문·댓글은 변경하지 않았다. 9건 결과를 `stage`에 병합했다.

## 2026-11-03 · Calendar 완료 날짜 액션 QA · 9번

- [9번 계획](screens/2026-11-03-calendar-actions-3f4e639f-plan.md)·[HTML](screens/2026-11-03-calendar-actions-3f4e639f-plan.html), [독립 QA](design-qa/2026-11-03-calendar-actions-3f4e639f-qa.md), [AS-IS/TO-BE HTML](design-qa/2026-11-03-calendar-actions-3f4e639f-report.html). 복사·공유·좋아요 후 Calendar 유지·이미지 등록/보기 대화상자를 UI fixture에서 확인했고 관련 21건 및 추가 2건 통과. 실제 복사 문자열은 `simctl pbpaste`로 확인했다. production Calendar 동작 수정은 없고 등록 이미지 테스트 fixture만 추가했다. 실서버 좋아요/이미지 요청·사진 선택과 전체 Figma 화면 수용은 미검증/Blocked. Notion 변경 없음.

## 2026-11-03 · 로그인 Google·안내 후속 QA · 8번

- [8번 계획](screens/2026-11-03-login-google-3ffe639f-plan.md)·[HTML](screens/2026-11-03-login-google-3ffe639f-plan.html), [독립 QA](design-qa/2026-11-03-login-google-3ffe639f-qa.md), [AS-IS/TO-BE HTML](design-qa/2026-11-03-login-google-3ffe639f-report.html). 현 stage에서 Light/Dark 세 공급자·로고·중앙 안내·약관 링크 요소를 캡처했고 UI 3건·Google 모의 성공/취소 단위 2건 통과. 이전 병합 수정을 다시 성과로 기록하지 않으며 이번 production 변경 없음. 실계정 OAuth·서버·링크 탭 목적지·전체 Figma 수용은 미검증/Blocked. Notion 변경 없음.

## 2026-11-03 · 필사 저장 결과 팝업 QA · 7번

- [7번 계획](screens/2026-11-03-typing-result-3ffe639f-plan.md)·[HTML](screens/2026-11-03-typing-result-3ffe639f-plan.html), [독립 QA](design-qa/2026-11-03-typing-result-3ffe639f-qa.md), [AS-IS/TO-BE HTML](design-qa/2026-11-03-typing-result-3ffe639f-report.html). 연속 완료 Light/Dark의 1x PNG 확대 흐림을 재현해 Figma 벡터로 교체했고, 새 일반 완료 Light의 인사 캐릭터도 Figma 원본으로 교체했다. 수정 전 UI 2건, 연속 벡터 후 2건, 최종 Light 1건 통과. 제목 Bold 확인. Dark 새 일반 완료 기준·실서버 분기·전체 프레임은 Blocked. Notion 변경 없음.

## 2026-11-03 · 필사 작성 안내·복사 QA · 6번

- [6번 계획](screens/2026-11-03-typing-prompt-3ffe639f-plan.md)·[HTML](screens/2026-11-03-typing-prompt-3ffe639f-plan.html), [독립 QA](design-qa/2026-11-03-typing-prompt-3ffe639f-qa.md), [AS-IS/TO-BE HTML](design-qa/2026-11-03-typing-prompt-3ffe639f-report.html). 캐릭터·Bold 안내·단색 Figma 복사 아이콘과 Simulator 복사 결과를 재확인했다. UI 테스트 2건 통과, production 변경 없음. 제보 빌드는 미확인이고 전체 Figma 화면은 크기·키보드·토글 색 차이로 Blocked. Notion 상태 변경 없음.

## 2026-11-03 · Calendar 미필사 캐릭터·카드 겹침 QA · 5번

- Notion 댓글의 Light/Dark 첨부가 미필사 상태임을 확인하고 Figma 미필사 `2985:21952`/`3039:24906`을 목표로 사용했다. 수정 전 캐릭터 발/카드 겹침 영역의 보라색 픽셀 0개를 실패 XCTest로 재현했다. 안내의 `zIndex`를 카드보다 높이고 hit test를 통과시켜 Figma의 16pt 겹침과 카드 배치를 유지했다.
- Light/Dark 실행 전체 캡처에서 발이 카드 위에 보이고 최종 UI 테스트 1건(두 테마 반복) 통과, 카드 중앙 Home 이동 확인. [5번 QA](design-qa/2026-11-03-calendar-character-408e639f-qa.md) · [AS-IS/TO-BE HTML](design-qa/2026-11-03-calendar-character-408e639f-report.html). 카드 상단 5pt 탭은 작동하지 않아 별도 QA 필요(수정 전 동일 좌표 미측정). 전체 Figma 화면 수용은 기기·데이터 차이로 Blocked. Notion 상태 변경 없음.

## 2026-11-03 · Home 한영 전환 터치 영역 QA · 4번

- 현재 stage의 iPhone 17e Home fixture에서 스위치 왼쪽 6pt 탭이 필사 입력 화면으로 이동하는 제보를 실패 XCTest로 재현했다. 단순 `contentShape` 확장은 실패했고, Home에서만 버튼 실제 투명 탭 영역을 좌우 8pt·위 12pt·아래 4pt 확대해 보이는 60×28pt 스위치와 4pt 카드 간격을 유지했다.
- Light/Dark 좌표 테스트 1건(두 테마 반복) 통과: 가장자리·아래 틈은 언어 전환, 카드 내부는 필사 이동. [4번 QA](design-qa/2026-11-03-home-locale-40ce639f-qa.md) · [AS-IS/TO-BE HTML](design-qa/2026-11-03-home-locale-40ce639f-report.html). Figma/실행 프레임·데이터 차이로 전체 화면 시각 수용은 Blocked. Notion 상태 변경 없음.

## 2026-11-03 · My Page 메뉴 아이콘·Light 로고 QA · 3번

- Notion 첨부와 Figma Light `2929:11031`을 비교해 테마 15×15 SVG의 20×20pt 확대와 Light 64×30px 1x 로고의 흐림을 현재 iPhone 17e 회원 fixture에서 확인했다. 테마 그림을 15×15pt로 표시하고 Figma 로고 SVG를 asset catalog에 보존했다.
- 수정 후 Light/Dark 전체 화면 캡처를 확보했고 회원 화면 UI 테스트 2건 통과, 빌드·`git diff --check` 통과. [3번 QA](design-qa/2026-11-03-mypage-icons-40ce639f-qa.md) · [AS-IS/TO-BE HTML](design-qa/2026-11-03-mypage-icons-40ce639f-report.html). 구성요소는 부분 통과, Figma 360×720과 실행 390×844/데이터·광고 상태 차이로 전체 화면은 Blocked. Notion 상태 변경 없음.

## 2026-11-03 · 타 기기 탈퇴 계정의 로그인 이동 QA · 2번

- 모의 보호 API가 `404/1002/Withdrawal user`를 반환할 때 기존 iOS는 세션 소실 이벤트를 내지 않는 것을 실패 테스트로 확인했다. 인증된 `APIClient`에서만 정확한 오류와 실패 토큰 지문을 이벤트로 올려 `AppFeature`의 기존 로그인 이동을 사용한다.
- `TokenRefreshTests`·`AppFeatureTests` 30건 통과. 일반 404·무인증 오류·새 로그인 세션 보호를 확인했다. [이슈별 QA](design-qa/2026-11-03-login-withdrawn-40ce639f-qa.md). 실제 서버·두 기기 동일 계정 탈퇴는 미검증이므로 원본 제보 완료 판정은 Blocked. Notion 상태 변경 없음.

## 2026-11-03 · My Page 탈퇴 팝업 딤 QA · 1번

- iPhone 17e Light/Dark 회원 화면의 수정 전 전체 캡처에서 하단 3탭 딤 누락을 재현했다. 탈퇴 팝업을 `AppView` 루트로 옮기고 Figma `#212121` 80% 딤과 Light 카드 그림자를 적용했다.
- 새 하단 탭 딤 XCTest는 수정 전 두 테마에서 실패했고 수정 후 통과했다. 탈퇴 팝업 카드·문구 XCTest도 통과했다. 별도 테마 팝업 높이 XCTest는 237pt 기대값 대비 238.33pt로 단독 재실행에서도 실패했으며 이 이슈의 수정 범위 밖으로 기록한다.
- [1번 QA 기록](design-qa/2026-11-03-mypage-resign-40ce639f-qa.md): 팝업·3탭 딤 부분 통과. 시스템 status bar 아이콘과 Figma 비회원·4탭/360×720 대 실행 회원·3탭/390×844 차이로 전체 화면 Figma 수용은 Blocked. Notion 상태 변경 없음.

## 2026-11-02 · 온보딩 Notion QA

- 사용자 승인 계획 v1에 따라 첫 로그인 후 가이드 정책을 신규 설치 직후 가이드 → 로그인 → Home으로 교체했다. 화면별 새 제목·설명과 이전 페이지 뒤로가기를 TCA 상태·액션으로 연결했다.
- Light/Dark 3페이지 Figma 기준과 수정 전/후 iPhone 17e 캡처를 [이슈별 QA](design-qa/2026-11-02-onboarding-3ffe639f-qa.md)에 기록한다. 기존 2026-10-25 기록은 당시 정책의 이력이다.

## 2026-11-02 · 로그인 안내 문구 Notion QA

- 최신 Notion 댓글의 기기별 중앙 정렬 제보를 독립 브랜치 `codex/qa-20261102-login-caption`에서 계획 v1 승인 후 수정했다. `LoginView`의 안내 문구 외부 프레임을 가운데 정렬로 바꿨다.
- iPhone SE 3세대, 17e, 17 Pro Max에서 Light/Dark 로그인 UI 테스트가 각각 2건씩 통과했다. 375pt 기기의 2줄, 390/440pt 기기의 1줄 문구 중심을 확인했다. [이슈별 QA](design-qa/2026-11-02-login-caption-3ffe639f-qa.md) · [AS-IS/TO-BE HTML 보고서](design-qa/2026-11-02-login-caption-3ffe639f-report.html).
- 안내 문구 컴포넌트는 부분 통과. Figma 360×720pt와 실행 기기 크기, 기존 비회원 버튼 정책 차이로 전체 조립 화면의 Figma 수용은 Blocked다. Notion 상태는 변경하지 않았다.

## 2026-10-25 · iOS 신규 QA

- 2026-10-20 등록 iOS 관련 8건의 원인 분석·해결 계획을 Notion에 기록하고 상태를 In progress로 변경했다.
- 로그인 Google·로고·약관, 첫 로그인 온보딩, 저장 결과 팝업, 복사 토스트, 이미지 보기 표현, 연도 쉼표, Calendar 좋아요, 타이핑 안내를 구현했다.
- 사용자 결정: 온보딩 설치 후 첫 로그인 1회 / 저장 팝업 재저장 재노출 / 확인 Home·취소 팝업만 닫기 / 일반 완료도 리뉴얼 팝업 사용.
- 기능 검증: 기존 7건 140 테스트 통과, 로그인 최종 Light/Dark 2건 통과, 저장 결과 포함 전체 단위·팝업 UI 142건 통과. 각 실행은 중복을 포함하므로 합산하지 않는다.
- 전체 Figma 시각 수용은 Blocked. 360/390pt 프레임, 미등록 폰트 및 기존 배경 화면 차이가 남아 있다. 실계정 OAuth·실서버 v2 저장·이미지 업로드/삭제는 미검증.
- [QA 기록](design-qa/2026-10-25-ios-qa.md) · [원문·원인·수정 HTML 보고서](design-qa/2026-10-25-ios-qa-report.html). Notion은 최종 완료로 전환하지 않았다.

## Current Phase

Phase 2: Local Storage And Session

Current status:

- Keychain-backed token storage is in place.
- UserDefaults-backed settings storage is in place.
- Authenticated/no-token Alamofire API client factories are in place.
- Local quote and streak persistence is implemented with system SQLite.
- Android-matching local/session use cases are in place.
- TCA dependency clients are in place for local quote, session, settings, streak, hidden popup, and common APIs.
- The app now starts from a TCA-backed splash route.
- The shared global loading spinner is excluded from the splash route; the other 13 routable display states retain it when loading is active (2026-10-03).

## Phase Checklist

### Phase 0. Project Foundation

- [x] Add TCA package dependency.
- [x] Resolve Swift Package dependencies.
- [x] Create foundation folder structure.
- [x] Create `AppFeature`.
- [x] Create `AppView`.
- [x] Create tab route model for Home/List/Calendar/My page.
- [x] Replace default `ContentView` entry with the app shell.
- [x] Add initial Android-derived color tokens.
- [x] Add initial Android-derived typography tokens.
- [x] Build generic iOS target successfully.

Build command used:

```bash
xcodebuild -project Fiilsa.xcodeproj -scheme Fiilsa -configuration Debug -destination generic/platform=iOS -derivedDataPath /private/tmp/FiilsaDerivedData CODE_SIGNING_ALLOWED=NO -skipMacroValidation build
```

Result:

```text
BUILD SUCCEEDED
```

Notes:

- TCA resolved to `swift-composable-architecture` 1.26.0.
- The first CLI build requires `-skipMacroValidation` unless Xcode has already trusted the package macros.
- The current UI is only a temporary routing shell. Android-parity screen UI starts after common UI and screen-specific implementation phases.

## Phase 1. Core Domain And Data Contracts

- [x] Read Android request models.
- [x] Read Android response models.
- [x] Read Android repository interfaces.
- [x] Add Swift request models:
  - `LoginRequest`
  - `TokenRefreshRequest`
  - `TypingQuoteRequest`
  - `LikeRequest`
  - `MemoRequest`
  - `LocalQuoteInfo`
- [x] Add Swift response models:
  - `DailyQuote`
  - `DailyQuoteNoToken`
  - `LoginResponse`
  - `TokenInfo`
  - `MemberTypingQuoteResponse`
  - `MemberQuoteImageResponse`
  - `MemberQuotesResponse`
  - `PageResponseMemberQuotesResponse`
  - `MemberMonthlyQuoteResponse`
  - `MemberQuotesData`
  - `MonthlySummaryData`
  - `MonthlyQuoteResponse`
  - `NoticeResponse`
  - `PageResponseNoticeResponse`
  - `PopupResponse`
  - `MemberStreakResponse`
  - `ErrorResponse`
- [x] Add `YN` support enum.
- [x] Add endpoint constants matching Android `ApiEndPoint.kt`.
- [x] Add `APIEnvironment` with Android production base URL `https://api.fillsa.com`.
- [x] Add Alamofire-backed `APIClient` skeleton.
- [x] Add `FillsaRequestInterceptor` skeleton for bearer token injection and one-time refresh retry.
- [x] Add repository protocols:
  - `AuthRepository`
  - `HomeRepository`
  - `TypingRepository`
  - `CalendarRepository`
  - `QuoteListRepository`
  - `CommonRepository`
  - `LocalRepository`
- [x] Build generic iOS target successfully.

Build command used:

```bash
xcodebuild -project Fiilsa.xcodeproj -scheme Fiilsa -configuration Debug -destination generic/platform=iOS -derivedDataPath /private/tmp/FiilsaDerivedData CODE_SIGNING_ALLOWED=NO -skipMacroValidation build
```

Result:

```text
BUILD SUCCEEDED
```

Notes:

- API networking uses Alamofire 5.12.0.
- `APIClient` now wraps `Alamofire.Session` and keeps endpoint/path/body construction in project-owned request types.
- Token refresh retry is wired through `FillsaRequestInterceptor` and `APIClientFactory.authenticated(...)`.

## Next Phase

Phase 2: Local Storage And Session

Planned next tasks:

- [x] Implement Keychain-backed token storage.
- [x] Implement UserDefaults-backed settings.
- [x] Wire token storage into Alamofire interceptor/client factory.
- [x] Add session state check through `LocalRepository.isLoggedIn()`.
- [x] Choose local quote/streak persistence: system SQLite.
- [x] Implement `quoteInfo` local quote persistence.
- [x] Implement `streak_info` persistence.
- [x] Match Android local quote deletion rule when like is changed to `N` and typing/memo are empty.
- [x] Add local quote clearing through `LocalRepository.clear()`.
- [x] Wire guest/member local quote behavior into domain use cases.
- [x] Add session/settings use cases for first-open, login status, token, alarm, user name, dark mode, and token-expired state.
- [x] Add member/local streak selection use cases.
- [x] Add TCA dependency clients that expose repositories/use cases to features.
- [x] Add default `CommonRepository` implementation for notice, popup, resign, and member streak APIs.
- [x] Start wiring dependencies into the first real TCA screen feature.
- [x] Add notification permission dependency for splash startup behavior.
- [x] Add SplashFeature state/action/reducer.
- [x] Add SplashView matching the Android splash text, layout size, and startup timing structure.
- [x] Route app startup through splash.
- [x] Route first open to login and later opens to home, matching Android splash logic.
- [x] Replace the temporary splash animation placeholder with the Android Lottie asset/rendering path.

Build command used:

```bash
xcodebuild -project Fiilsa.xcodeproj -scheme Fiilsa -configuration Debug -destination generic/platform=iOS -derivedDataPath /private/tmp/FiilsaDerivedData CODE_SIGNING_ALLOWED=NO -skipMacroValidation build
```

Result:

```text
BUILD SUCCEEDED
```

Notes:

- `SQLiteLocalStore` mirrors Android Room table names `quoteInfo` and `streak_info`.
- `quoteInfo` uses `dailyQuoteSeq` as the primary key and saves with `INSERT OR REPLACE`, matching Android `OnConflictStrategy.REPLACE`.
- `streak_info` uses `date` as the primary key and keeps Android's today/yesterday streak count behavior.
- Use cases are value-type wrappers with `callAsFunction`, matching Android's `operator fun invoke()` usage style.
- TCA features can now access live dependencies through `@Dependency(\.localQuoteClient)`, `@Dependency(\.sessionClient)`, `@Dependency(\.settingsClient)`, `@Dependency(\.streakClient)`, `@Dependency(\.hiddenPopupClient)`, and `@Dependency(\.commonClient)`.
- `SplashFeature` checks notification permission only once, persists alarm usage/request state, waits for the splash animation completion signal, then routes through `AppFeature`.
- Splash uses Lottie 4.6.1 through Swift Package Manager and renders the Android `lottie_splash` / `lottie_splash_dark` JSON assets.
