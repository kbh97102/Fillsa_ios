# In progress 9건 통합 재검증 · 2026-11-03

## 범위와 판정 방법

- 기준: `stage`의 병합 커밋 `9a59c73`, iPhone 17e / iOS 26.4.1 Simulator(390×844pt), 2026-11-03 재실행. Notion 9개 페이지의 본문·댓글·상태를 순서대로 다시 읽었다. 모두 `In progress`였고 이번 작업에서 Notion은 변경하지 않았다.
- UI는 [Figma 파일](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X)과 [UI 절차](../ui-redesign-workflow.md), 각 화면 계획을 기준으로 판정했다. Android 언급은 Notion 제보 원문에만 남기고 iOS 화면의 기준으로 사용하지 않았다. 원본 Figma 전체 프레임과 Simulator의 기기 크기·예시 데이터가 달라 **컴포넌트/기능 확인과 전체 화면 수용을 구분**한다.
- Computer Use의 Simulator/Xcode 앱 제어는 이전 요청에서 승인 거절 응답을 받았다. 이번 재검증은 이미 접근 가능한 `xcodebuild`, `xcrun simctl`, `xcresulttool`, XCTest와 저장된 Figma 원본으로 수행했다. 실제 계정·다중 기기·서버 왕복은 가짜 응답 테스트와 구분한다.
- 이 보고서의 *통과*는 적힌 테스트와 조건에만 적용된다. AS-IS는 원 제보 또는 수정 전 기록, TO-BE는 기존 병합 수정과 이번 재검증에서 확인한 상태다. 독립 계획 Markdown·HTML, QA 기록, AS-IS/TO-BE HTML은 각 이슈 링크로 분리했다.

| 번호 | 대상과 원 이슈 | 이번 기능/컴포넌트 검증 | 전체 Figma/실서비스 | 이번 제품 코드 |
|---|---|---|---|---|
| 1 | My Page 탈퇴 팝업 딤 | 탈퇴 관련 통과, My Page 전체 9/10; 별도 배경 탭 1/1 | 전체 Blocked | 없음 |
| 2 | 탈퇴 계정의 로그인 이동 | 가짜 HTTP·세션 30/30 | 실제 2기기 서버 Blocked | 없음 |
| 3 | My Page 테마 아이콘·Light 로고 | 표적 UI 3/3, 벡터/크기 확인 | 전체 Blocked | 없음 |
| 4 | Home 한/A 터치 반경 | Home 전체 19/20; 보정 좌표 1/1 | 전체 Blocked | 없음 |
| 5 | Calendar 미필사 캐릭터·카드 | 수정 후 Calendar UI 13/13 | 전체 Blocked | 카드 버튼 터치 영역 1줄 |
| 6 | 필사 안내·복사 | UI 2/2, 실제 클립보드 확인 | 전체 Blocked | 없음 |
| 7 | 필사 결과 팝업 | UI+TCA 10/10 | 실서버·전체 Blocked | 없음 |
| 8 | 로그인 Google·로고·약관·정렬 | UI+TCA 10/10, 약관 Safari 별도 1/1 | 실계정 OAuth·전체 Blocked | 없음 |
| 9 | Calendar 완료 날짜 액션 | UI+TCA 23/23, 실제 클립보드 확인 | 실회원 업로드·전체 Blocked | 없음 |

## 1. My Page 탈퇴 팝업의 배경 딤

**이슈·의도.** [Notion 1번](https://app.notion.com/p/40ce639fc7a480d98604e6eb63559b74)은 탈퇴 팝업 뒤의 화면, 특히 하단 내비게이션까지 회색으로 덮이길 요구한다. [Light `2936:20033`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2936-20033)·[Dark `2936:20153`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2936-20153)의 딤/카드가 기준이다. Figma의 비회원·4탭과 현 회원 전용·3탭이 달라 사용자가 **회원·3탭은 유지하고 팝업·딤만 적용**하도록 범위를 정했다.

**문제·기존 수정.** 원래는 탈퇴 카드 자체가 맞아도 팝업을 My Page 안에 그려 하단 3탭이 딤 밖에 남았다. 병합본은 팝업을 `AppView` 루트로 옮기고 `#212121` 80% 딤을 적용했다. Light 카드의 Figma 그림자도 보정했다. [수정 전/후 HTML](2026-11-03-mypage-resign-40ce639f-report.html), [계획 MD](../screens/2026-11-03-mypage-resign-40ce639f-plan.md)·[HTML](../screens/2026-11-03-mypage-resign-40ce639f-plan.html), [독립 QA](2026-11-03-mypage-resign-40ce639f-qa.md).

**재검증·부작용.** 새 [Light](assets/2026-11-03-nine-reverification/issue-01/xctest/4954A5B6-1113-4F41-A499-8E8A9592F122.png)·[Dark](assets/2026-11-03-nine-reverification/issue-01/xctest/781B65E5-C77B-4368-ABA4-784D1ABC69BF.png) 전체 캡처에서 본문·3탭 딤과 카드 표시를 확인했다. My Page UI 10건 중 탈퇴 레이아웃/색/딤·로그아웃 등 9건 통과, 1건 실패([요약](assets/2026-11-03-nine-reverification/issue-01/summary.json)). 추가 테스트에서 딤 뒤 Home 좌표 탭은 My Page를 유지하고 팝업을 닫은 다음의 탭만 Home으로 이동했다([1/1](assets/2026-11-03-nine-reverification/issue-01/extra-summary.json)). **남은 실패는 별개인 테마 팝업 높이** 기대 237pt 대 실제 238.33pt로, 이번 수정 전 기록에도 있다. OS status bar 아이콘은 딤되지 않아 전체 화면 수용은 Blocked다.

## 2. 다른 기기에서 탈퇴한 계정의 iOS 로그인 이동

**이슈·의도.** [Notion 2번](https://app.notion.com/p/40ce639fc7a4808295c5e5d7a2fffaf2)은 타 기기 탈퇴 뒤 iOS에 남은 계정으로 보호 API를 요청하면 로그인 화면으로 돌아가야 한다는 문제다. UI 목적지는 로그인 [Light `2438:4854`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2438-4854)·[Dark `2438:6471`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2438-6471)이다.

**문제·기존 수정.** 이전 클라이언트는 탈퇴 응답을 호출자 오류로만 넘겼고 앱 세션에 탈퇴 이벤트를 보내지 않았다. 병합본은 *인증된 요청*에 한해 HTTP 404와 본문 `httpStatus=404`, `errorCode=1002`, `message="Withdrawal user"`, Bearer 토큰을 함께 확인한다. 일치하면 실패 토큰의 SHA-256 지문을 담은 `.withdrawnAccount` 이벤트를 보내고 TCA `AppFeature`가 **현재 세션 지문과 같을 때만** 로그인으로 이동·세션 정리한다. [계획 MD](../screens/2026-11-03-login-withdrawn-40ce639f-plan.md)·[HTML](../screens/2026-11-03-login-withdrawn-40ce639f-plan.html), [독립 QA](2026-11-03-login-withdrawn-40ce639f-qa.md), [AS-IS/TO-BE](2026-11-03-login-withdrawn-40ce639f-report.html).

**재검증·부작용.** URLProtocol 가짜 응답을 사용한 `TokenRefreshTests`·`AppFeatureTests` [30/30 통과](assets/2026-11-03-nine-reverification/issue-02/summary.json). 정확한 탈퇴 응답의 이벤트 1회와 로그인 이동, 일반 404·무인증 요청의 이벤트 0회, 401 토큰 갱신 보존, 이전 응답이 새 세션을 지우지 않는 경계를 확인했다. **실제 두 기기 탈퇴와 운영 서버가 이 응답 계약을 반환하는지**는 확인하지 못해 현장 재현은 Blocked다.

## 3. My Page 메뉴 그림 크기와 Light 로고

**이슈·의도.** [Notion 3번](https://app.notion.com/p/40ce639fc7a4804a9d3cd4597ff8c6f2)은 테마 그림이 다른 메뉴보다 커 보이고 Light 로고가 흐리다는 제보, Dark 로고는 정상이라는 내용이다. Figma [Light `2929:11031`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-11031)의 로고 틀 `2929:11034` 64×30pt/벡터 `2929:11035`, 테마 슬롯 `2929:11087` 20×20pt/그림 `2929:11088` 15×15pt가 기준이다.

**문제·기존 수정.** 15pt 그림을 20pt까지 늘렸고 Light 로고는 1x PNG를 3x 화면에서 확대했다. 병합본은 테마 *내부 그림만* 15pt로 제한하고 Light 로고를 Figma 벡터로 교체했다. 공지·알림과 Dark 로고는 유지했다. [계획 MD](../screens/2026-11-03-mypage-icons-40ce639f-plan.md)·[HTML](../screens/2026-11-03-mypage-icons-40ce639f-plan.html), [독립 QA](2026-11-03-mypage-icons-40ce639f-qa.md), [AS-IS/TO-BE](2026-11-03-mypage-icons-40ce639f-report.html).

**재검증·부작용.** 표적 UI [3/3 통과](assets/2026-11-03-nine-reverification/issue-03/summary.json). 새 [Light](assets/2026-11-03-nine-reverification/issue-03/runtime-light.png)·[Dark](assets/2026-11-03-nine-reverification/issue-03/runtime-dark.png) 전체 캡처에서 로고 선명도, 테마 그림과 다른 메뉴의 균형, Dark 회귀를 눈으로 확인했다. SVG 포장 파일의 해시는 달라도 로고 내부 8개 경로는 Figma와 동일하며 벡터 보존이 켜져 있다. 360×720 Figma의 데이터·광고와 390×844 실행이 달라 전체 화면은 Blocked다.

## 4. Home 한/A 스위치 터치 반경

**이슈·의도.** [Notion 4번](https://app.notion.com/p/Home-40ce639fc7a4804981e2f4b81e2c775d)은 스위치 근처를 눌렀는데 필사 입력으로 넘어가는 문제다. Figma [Light `2929:13556`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-13556)·Dark `3039:26518`에서 스위치 `2929:13611`은 60×28pt, 명언 카드 `2929:13642`와 보이는 간격 4pt다.

**문제·기존 수정.** 원래 스위치 왼쪽 6pt 탭은 카드로 전달돼 입력 화면으로 이동했다. 병합본은 캡슐 외형과 4pt 간격을 유지하고 투명 터치 영역만 좌우 8pt·위 12pt·아래 4pt 확장했다. [계획 MD](../screens/2026-11-03-home-locale-40ce639f-plan.md)·[HTML](../screens/2026-11-03-home-locale-40ce639f-plan.html), [독립 QA](2026-11-03-home-locale-40ce639f-qa.md), [AS-IS/TO-BE](2026-11-03-home-locale-40ce639f-report.html).

**재검증·부작용.** Home UI 전체 [19/20](assets/2026-11-03-nine-reverification/issue-04/summary.json): 실패 1건은 2026-10-11에도 기록된 스트릭 툴팁 화살표 x=82 대 기대 90.33pt다. 새 오른쪽·위쪽 경계 검사에서 첫 위쪽 좌표는 *카드 접근성 프레임을 보이는 카드 상단으로 잘못 간주해 스위치보다 20pt 위를 탭한 테스트 오류*였다. 실제 스위치 상단보다 6pt 위로 고친 뒤 **원래 제품 코드**에서 Light/Dark 좌·우·상·하단 전환, Home 유지, 카드 안쪽 입력 이동이 [1/1 통과](assets/2026-11-03-nine-reverification/issue-04/corrected-summary.json)했다. 임시 레이아웃 수정은 되돌렸다. [Light](assets/2026-11-03-nine-reverification/issue-04/xctest-corrected/D6D172DF-9E7D-44D0-9281-2932886E3A57.png)·[Dark](assets/2026-11-03-nine-reverification/issue-04/xctest-corrected/ED68FC3E-B836-454E-9450-C3F3A7DF8888.png) 캡처를 보존했다. 전체 Figma 화면은 기기·날짜·문장 차이로 Blocked다.

## 5. Calendar 미필사 캐릭터와 카드 상단

**이슈·의도.** [Notion 5번](https://app.notion.com/p/textbox-408e639fc7a4804dbcacd70a077de99f)은 미필사 캐릭터 발이 텍스트박스 앞에 올라와야 한다는 댓글이다. Figma 미필사 [Light `2985:21952`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2985-21952)·[Dark `3039:24906`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3039-24906)는 100pt 그림과 80pt 카드가 16pt 겹치며 그림이 카드 테두리 앞에 있다.

**문제·기존 수정.** `VStack(spacing:-16)`의 위치는 맞았지만 뒤에 선언한 카드가 캐릭터 발 위에 그려졌다. 병합본은 미필사 안내에 `.zIndex(1).allowsHitTesting(false)`를 적용해 그림을 앞으로 그리면서 카드 탭을 통과시켰다. [독립 계획 MD](../screens/2026-11-03-calendar-character-408e639f-plan.md)·[HTML](../screens/2026-11-03-calendar-character-408e639f-plan.html), [독립 QA](2026-11-03-calendar-character-408e639f-qa.md), [AS-IS/TO-BE](2026-11-03-calendar-character-408e639f-report.html).

**이번에 발견·수정한 남은 문제.** 기존 QA에 적힌 카드 *상단 5pt 탭 미작동*을 Light/Dark 전용 테스트로 다시 재현했다(`/tmp/Fiilsa-Reverify-05-edge-red.xcresult`). 카드의 글자 없는 세로 패딩은 plain 버튼의 hit 영역에 포함되지 않았다. Figma 카드 전체 선택 의도와 기존 계획에 맞춰 `CalendarSelectedQuoteSection`의 버튼 라벨에 `.contentShape(Rectangle())` **1줄만 추가**했다. 캐릭터·카드 크기·16pt 겹침·문구는 바꾸지 않았다.

**재검증·부작용.** 수정 전 Calendar UI 12/12 및 상단 별도 실패, 수정 후 전체 [13/13 통과](assets/2026-11-03-nine-reverification/issue-05/final-summary.json). Light/Dark 상단+5pt와 중앙 탭은 Home으로 이동했고 캐릭터 발 픽셀은 카드 테두리 앞에 남았다. 완료 날짜의 복사·공유·좋아요·이미지 테스트도 통과했다. [Light](assets/2026-11-03-nine-reverification/issue-05/xctest-final/3B0FD36C-CB88-4AF5-8E48-81FF470D0EFF.png)·[Dark](assets/2026-11-03-nine-reverification/issue-05/xctest-final/CCFC6DB2-2BDD-4C12-815B-848FAD4FE794.png) 전체 캡처를 비교했다. Figma 360×816 대 실행 390×844/데이터 차이로 전체 화면은 Blocked다.

## 6. 필사 입력 안내와 복사 버튼

**이슈·의도.** [Notion 6번](https://app.notion.com/p/3ffe639fc7a480269f40daf8cf01f20c)은 처음 캐릭터 부재, 후속 댓글은 캐릭터가 표시된다고 확인한 뒤 안내 Bold, 복사 버튼 기능과 아이콘의 노란 채움 제거를 요청했다. Figma 입력 [Light `2929:17920`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-17920)·[Dark `3087:28815`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3087-28815), 안내 `3087:28754`, 복사 `3087:28758`가 기준이다.

**문제·기존 상태.** 현재 병합본의 `TypingPromptSection`은 테마별 60pt 캐릭터와 Pretendard Bold 16pt 안내를 표시한다. `TypingQuoteView`의 복사 버튼은 선택 문장·줄바꿈·저자를 pasteboard에 쓰고, 로컬 복사 SVG는 Figma 원본과 해시가 같은 단색이다. 원 제보 빌드의 커밋은 불명이며 이번 이슈에서 제품 코드를 다시 수정하지 않았다. [계획 MD](../screens/2026-11-03-typing-prompt-3ffe639f-plan.md)·[HTML](../screens/2026-11-03-typing-prompt-3ffe639f-plan.html), [독립 QA](2026-11-03-typing-prompt-3ffe639f-qa.md), [AS-IS/TO-BE](2026-11-03-typing-prompt-3ffe639f-report.html).

**재검증·부작용.** [UI 2/2 통과](assets/2026-11-03-nine-reverification/issue-06/summary.json): Light/Dark·기본/긴 문장, 키보드 위 저장 버튼, 스크롤, 한/A 전환·복귀를 확인했다. 복사 전에 클립보드를 sentinel로 초기화하고 버튼 탭 뒤 CLI `pbpaste`에서 `사랑이라는 선물은 억지로 줄 수 없고 받아들여지기를 기다릴 뿐이다.\n존우든`을 직접 확인했다. [새 전체 캡처](assets/2026-11-03-nine-reverification/issue-06/xctest/807A94B4-FB63-476F-81C9-9FBE94E14C44.png)에 캐릭터·Bold·단색 아이콘이 보이고, Figma에 없는 토스트는 생기지 않았다. **남은 시각 차이:** 입력 화면 한/A 토글은 실행 노랑, Figma 연보라다. 이 이슈의 복사 아이콘 색과 구분하며 전체 화면 수용은 Blocked다.

## 7. 필사 저장 결과 팝업

**이슈·의도.** [Notion 7번](https://app.notion.com/p/3ffe639fc7a48056b876d1ab3e28f520)은 처음 세 팝업 미표시를 제보했다. 후속 댓글은 팝업 표시를 확인하고 제목 Bold와 연속 완료 캐릭터의 깨짐을 지적했다. 이후 일반 완료 Light 디자인이 추가됐다. Figma 연속 [Light `2988:23962`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2988-23962)·[Dark `2929:9844`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-9844), 새 일반 완료 Light `3566:2674`가 기준이다.

**문제·기존 수정.** 현재 TCA는 격려·일반 완료·연속 완료·미완료 네 결과를 공유 팝업에 표시한다. 제목은 Pretendard Bold 20pt였다. 연속 캐릭터의 120×120px 단일 PNG가 3x 화면에서 확대돼 흐릿했다. 병합본은 Figma 벡터를 Light/Dark 연속 캐릭터에 적용하고, 새 일반 완료 Light 캐릭터를 Figma 인사 캐릭터로 교체했다. Dark 일반 완료의 새 프레임은 확인되지 않아 기존 자산을 유지했다. [계획 MD](../screens/2026-11-03-typing-result-3ffe639f-plan.md)·[HTML](../screens/2026-11-03-typing-result-3ffe639f-plan.html), [독립 QA](2026-11-03-typing-result-3ffe639f-qa.md), [AS-IS/TO-BE](2026-11-03-typing-result-3ffe639f-report.html).

**재검증·부작용.** UI 2건은 각각 4상태를 반복하고 TCA 8건은 가짜 저장·월간·스트릭 응답을 사용해 **합계 [10/10 통과](assets/2026-11-03-nine-reverification/issue-07/summary.json)**했다. 오늘 완료→연속 완료, 과거 완료→일반 완료/격려, 미완료 취소·재시도, 조회 실패 시 입력 보존, 중복 저장 방지와 오래된 응답 무시를 확인했다. 새 [Light 연속](assets/2026-11-03-nine-reverification/issue-07/xctest/23815BB2-D429-4D08-8791-31CEBB064519.png)·[Dark 연속](assets/2026-11-03-nine-reverification/issue-07/xctest/692DE297-AFDB-4F14-A80B-78ACD20DFD4E.png)·[Light 일반 완료](assets/2026-11-03-nine-reverification/issue-07/xctest/CF280D20-5D29-462A-941F-56C6506B5227.png)에서 캐릭터와 굵은 제목을 확인했다. 실제 서버 POST와 새 Dark 일반 완료 Figma 기준, 전체 화면 크기 일치는 Blocked다.

## 8. 로그인 Google·로고·약관·안내 중앙 정렬

**이슈·의도.** [Notion 8번](https://app.notion.com/p/3ffe639fc7a480b0b19cf56f597ddba9)은 Google 버튼, TO-BE 로고, 약관 링크 누락을 제보했고 후속 댓글은 안내문이 특정 기기에서 중앙 정렬되지 않는다고 적었다. Figma 로그인 [Light `2438:4854`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2438-4854)·[Dark `2438:6471`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2438-6471), 로고 `2438:4899`/`2438:6516`, Google `2438:4865`/`2812:1508`, 문구 `2438:4857`/`2438:6474`, 약관 `2438:4898`/`2438:6515`를 기준으로 했다. 회원 전용 정책과 Notion TO-BE 메모에 따라 비회원 버튼은 제외한다.

**문제·기존 수정.** 과거 iOS 결정은 Apple/Kakao만 포함했고 약관은 옛 URL, 링크 글자 대신 투명 반쪽 버튼을 썼다. 현재 병합본은 Apple→Kakao→Google, Figma 로고, 실제 `fillsa.com/terms/`·`privacy/` 텍스트 링크를 갖는다. 안내문 중앙 정렬은 앞선 2026-11-02 수정이 이미 `stage`에 들어와 있어 이번 성과로 중복 계산하지 않았다. Google은 TCA action/effect→`SocialAuthClient`→서버 로그인으로 연결된다. [계획 MD](../screens/2026-11-03-login-google-3ffe639f-plan.md)·[HTML](../screens/2026-11-03-login-google-3ffe639f-plan.html), [독립 QA](2026-11-03-login-google-3ffe639f-qa.md), [AS-IS/TO-BE](2026-11-03-login-google-3ffe639f-report.html).

**재검증·부작용.** UI 4건과 TCA 6건 [10/10 통과](assets/2026-11-03-nine-reverification/issue-08/summary.json). 17e의 Light/Dark 문구 `midX`는 화면 중심과 1pt 이내였고 로고·세 버튼 순서·비회원 버튼 부재·Kakao 미설치 안내를 확인했다. 가짜 Google 성공은 backend 로그인과 Home 이동, 취소는 로그인 유지다. 이번에는 두 약관 링크를 실제 탭해 Safari 전면 전환과 문서 제목 로드를 [별도 1/1](assets/2026-11-03-nine-reverification/issue-08/links-final-summary.json) 확인했다([약관](assets/2026-11-03-nine-reverification/issue-08/safari-final/15807A68-72AB-4C47-A06A-1E7B0D8D943E.png), [개인정보](assets/2026-11-03-nine-reverification/issue-08/safari-final/5DE308B1-DE87-4ED9-A2E2-10B8C21D7002.png)). 실제 Google 계정 SDK·서버 왕복과 제보 실기기 모델의 줄바꿈은 미검증이다. 360×720 Figma와 회원 전용 390×844 실행의 전체 화면 수용은 Blocked다.

## 9. Calendar 완료 날짜의 복사·공유·좋아요·이미지

**이슈·의도.** [Notion 9번](https://app.notion.com/p/3f4e639fc7a480de8625cff94440d08d)은 완료 날짜에서 좋아요·이미지 등록/보기 후 Home으로 이동하는 증상을 적고 Calendar 안에서 작동하길 요구한다. 같은 댓글은 **iOS는 정상 동작**이라고 명시한다. Figma 완료 [Light `2987:22796`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2987-22796)·[Dark `3051:899`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3051-899)의 42pt 복사·공유·좋아요·이미지 작업 행이 기준이다.

**문제·기존 상태.** 현재 iOS에서는 명언 *본문* 탭만 Home으로 이동하고 작업 행의 네 버튼은 각각 복사, 공유 화면, `likeTapped`, `imageTapped`로 분리돼 있다. 이미지 미등록·등록 상태는 등록 대화상자와 보기/변경/삭제 대화상자로 갈라진다. 이번 9번 제품 변경은 없고 현재 병합본에서 제보 오이동을 재현하지 못했다. [계획 MD](../screens/2026-11-03-calendar-actions-3f4e639f-plan.md)·[HTML](../screens/2026-11-03-calendar-actions-3f4e639f-plan.html), [독립 QA](2026-11-03-calendar-actions-3f4e639f-qa.md), [AS-IS/TO-BE](2026-11-03-calendar-actions-3f4e639f-report.html).

**재검증·부작용.** 완료 UI 8건과 TCA 15건 [23/23 통과](assets/2026-11-03-nine-reverification/issue-09/summary.json). 복사 후 안내와 sentinel을 덮어쓴 실제 pasteboard 문자열, 공유 화면의 선택 문장, 좋아요 후 Calendar 유지, Dark 이미지 등록 대화상자, 저장 이미지 보기/변경/삭제 버튼, 비회원 이미지 요청의 로그인 이동을 확인했다([복사](assets/2026-11-03-nine-reverification/issue-09/xctest/A56D8A6C-9DFB-40D4-BA8E-28E1963A5D3A.png), [Dark 이미지](assets/2026-11-03-nine-reverification/issue-09/xctest/7E198325-EFC4-4FB3-8D5D-08A66E5353D3.png), [저장 이미지](assets/2026-11-03-nine-reverification/issue-09/xctest/45FF7407-3565-44AB-BAC8-C1F67DAAA8D2.png)). 가짜 API 응답 테스트는 날짜 선택이 바뀌어도 좋아요·이미지 업로드가 탭 당시 명언 ID에만 반영되는지 확인한다. 실제 회원의 사진 선택·업로드·삭제 및 좋아요 서버 왕복은 미검증이다. Figma 360×1101 긴 프레임 대 390×844 viewport/fixture 데이터로 전체 화면은 Blocked다.

## 남은 검증 게이트와 회귀 요약

1. **실서버·실계정:** 2번은 실제 두 기기 탈퇴→보호 API→로그인 이동, 7번은 저장 POST 뒤 현재 완료 상태 조회, 8번은 실계정 Google OAuth→backend 로그인, 9번은 회원 좋아요·사진 선택/업로드/보기/변경/삭제 왕복이 남았다. 가짜 응답 테스트를 실서비스 검증으로 표시하지 않는다.
2. **전체 UI 수용:** Figma 원본과 같은 기기 크기·데이터·광고/키보드 상태를 맞춘 전체 프레임이 없어 1·3~9번의 화면 최종 일치는 Blocked다. 1번 status bar 아이콘 딤, 6번 입력 토글의 색 차이, 7번 새 일반 완료 Dark 프레임 부재는 구체적으로 남는다.
3. **기존 다른 실패:** My Page 테마 팝업 높이 238.33pt 대 237pt, Home 스트릭 툴팁 화살표 x=82 대 90.33pt가 전체 스위트에 남아 있다. 둘 다 이번 9건 수정 전에도 기록됐으며 이번 테스트에서 다시 실패했다. 이들을 1번 딤이나 4번 스위치 기능 통과에 섞지 않는다.
4. **이번 수정의 영향:** 5번 카드의 터치 사각형 1줄 외 제품 코드를 바꾸지 않았다. 그 뒤 Calendar 미필사·완료 UI 13/13 및 9번 완료 액션+TCA 23/23을 재실행했다. 문구·자산·크기·명언 본문과 작업 행의 분리 동작은 유지됐다. `git diff --check` 통과. 모든 결과 파일은 [재검증 증거 폴더](assets/2026-11-03-nine-reverification/)에 이슈별로 분리했다.
