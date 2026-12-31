# [Home] `2.home`

## 2026-12-31 · 홈 상단 배너

[디자인 파일](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X)의 ‘상단배너제안’ 레이어에 대해 사용자가 제공한 [밝은·어두운 전체 화면](../design-qa/assets/2026-12-31-home-banner/reference.png)을 노드 대신 기준으로 승인했다. 배너는 헤더 아래, 주간 달력 위에 들어간다. 가로 여백은 홈 콘텐츠에 맞추고, 서버가 제공한 완성 이미지의 비율을 유지한다. 활성 배너가 없거나 조회·이미지 로딩에 실패하면 그 자리를 접는다. 유효한 EXTERNAL HTTPS 링크만 시스템에 전달한다. [QA 기록](../design-qa/2026-12-31-home-banner-qa.md)

## 2026-11-07 · 4번 연속필사 데이터·Dark 선택 원 보정

- Figma 파일: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. Light 전체 [`2929:13556`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-13556), Dark 전체 [`3039:26518`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3039-26518), 각각 360×821. 날짜 컴포넌트 [`3204:2435`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3204-2435). [Light 기준](../design-qa/assets/2026-11-06-home-streak-40de639f/figma-home-light.png) · [Dark 기준](../design-qa/assets/2026-11-06-home-streak-40de639f/figma-home-dark.png) · [날짜 기준](../design-qa/assets/2026-11-06-home-streak-40de639f/figma-week-strip.png).
- 컴포넌트/상태: 선택 날짜 `3204:2439`는 두 모드 모두 흰 원·보라 테두리·짙은 숫자, 비선택 연속필사 날짜 `3204:2445`는 보라 원·흰 숫자·불꽃, 미완료 날짜는 투명 원. 선택+완료는 Figma에 없으며 사용자가 승인한 흰 선택 원+불꽃으로 표시한다. 날짜 컴포넌트 후 전체 Home을 검증한다.
- 데이터/상호작용: [Notion 연속필사 기획](https://www.notion.so/293e639fc7a480089621fa884d2d00c0)의 당일 완료 정의에 따라 [월간 API](https://www.notion.so/28de639fc7a4808c894bdfbf80b77f39)의 `todayCompleted`로 날짜별 원·불꽃을 결정한다. 주간 `completed`/`state`는 일반 필사 완료 및 명언 조회에만 쓴다. 월 경계 주간은 두 달 조회. 선택·주간 이동·조회 실패 상태도 확인한다.
- [변경 계획](2026-11-06-home-streak-40de639f-plan.md) · [QA 기록](../design-qa/2026-11-06-home-streak-40de639f-qa.md) · [HTML 보고서](../design-qa/2026-11-07-home-streak-40de639f-report.html). 현재 검증 상태: 날짜 컴포넌트 부분 통과, Light/Dark 4상태 캡처 확인, 전체 화면 Blocked. 구체적 차이는 QA에 기록.

## 2026-11-07 · 선택 날짜 연속필사 불꽃 QA · 이전 v1 기록

- [Notion 40de639f 이슈](https://app.notion.com/p/Home-40de639fc7a4803ca620ed225eba2a24) · [계획 v1 Markdown](2026-11-06-home-streak-40de639f-plan.md) · [HTML](2026-11-06-home-streak-40de639f-plan.html) · [QA 기록](../design-qa/2026-11-06-home-streak-40de639f-qa.md) · [AS-IS/TO-BE 보고서](../design-qa/2026-11-07-home-streak-40de639f-report.html).
- Figma 파일: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. Light 전체 `2929:13556` / Dark 전체 `3039:26518`, 각 360×821. [Light 기준](../design-qa/assets/2026-11-06-home-streak-40de639f/figma-home-light.png) · [Dark 기준](../design-qa/assets/2026-11-06-home-streak-40de639f/figma-home-dark.png)은 시스템·하단 영역 포함. 날짜 줄 `3204:2435` [기준](../design-qa/assets/2026-11-06-home-streak-40de639f/figma-week-strip.png).
- 컴포넌트: 주간 완료 날짜 `2929:17161`/`3204:2445`는 보라 원+불꽃, 선택된 오늘 `3204:2439`는 흰 원+보라 테두리. 선택+완료 조합은 이 Figma 프레임에 없어 계획에서 사용자 결정을 요청한다. 표시 데이터는 회원 주간 응답의 `completed`/`state`와 선택 날짜다.
- 대상 상태: Light/Dark의 선택+완료, 선택+미완료, 비선택+완료, 주간 조회 실패. 사용자 “진행”으로 승인한 선택+완료 조합의 불꽃 조건만 완료 데이터로 분리했다. Light/Dark 전체 캡처에서 선택 16일 위 18pt 불꽃을 확인했고 UI 테스트 1/1 통과. Home 회귀 55/56, 기존 툴팁 위치 실패 1건. 전체 Figma 기준과 런타임 크기·광고 영역 차이 및 Figma 조합 상태 부재로 최종 화면 수용은 Blocked.

## 2026-11-03 한영 전환 터치 영역 QA · 4번 진행 중

- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X
- 대상 전체 프레임: Light [`2929:13556`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-13556), 360×821; Dark `3039:26518`. [Light 전체 기준 이미지](../design-qa/assets/2026-11-03-home-locale-40ce639f/figma-home-light-2929-13556.png)는 루트 배경·status bar·하단 3탭·광고 영역을 포함한다. Dark 기준 이미지는 기존 `docs/design-qa/assets/home-figma-2929-9603/2026-09-07/figma-dark-3039-26518-default.png`.
- 스위치 [`2929:13611`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-13611) 60×28, [컴포넌트 PNG](../design-qa/assets/2026-11-03-home-locale-40ce639f/figma-locale-2929-13611.png); 명언 카드 `2929:13642`. Figma의 보이는 스위치·카드 간격 4pt를 유지한다.
- 상태·데이터·상호작용: 한글 선택/영문 선택, Light/Dark, 스위치 가장자리와 아래 4pt 틈의 탭은 언어 전환, 카드 안쪽은 필사 입력으로 이동. 현재 fixture 날짜·문장은 Figma 예시와 다르다.
- 수정 전 실행 [Light 전체 화면](../design-qa/assets/2026-11-03-home-locale-40ce639f/runtime-asis-light-full.png)은 iPhone 17e / iOS 26.4.1, 390×844pt. 좌표별 동작은 테스트 예정.
- 계획 [Markdown](2026-11-03-home-locale-40ce639f-plan.md) · [HTML](2026-11-03-home-locale-40ce639f-plan.html), [독립 QA](../design-qa/2026-11-03-home-locale-40ce639f-qa.md).
- 2026-11-03 후속 재검증: 최초 상단 테스트는 명언 카드의 접근성 프레임을 보이는 카드 상단으로 잘못 간주해 스위치 위 20pt를 눌렀다. 실제 스위치 위 6pt 좌표로 보정한 Light/Dark 테스트는 좌·우·상·하단과 카드 내부 이동이 모두 통과했다. 제품 레이아웃 수정은 하지 않았다. [9건 통합 재검증 보고서](../design-qa/2026-11-03-open-ios-qa-nine-reverification.md)에 좌표 산출 근거를 남긴다.

| 컴포넌트 | Figma 노드 | 책임·상태 | 조립 위치 | 검증 상태 |
|---|---|---|---|---|
| 언어 스위치 | `2929:13611` | 60×28 캡슐, 한/A 선택과 터치 | `HomeView` 안내 행 | Light/Dark 좌·우·상·하단 통과 |
| 명언 카드 | `2929:13642` | 카드 내부 필사 이동과 스위치 경계 | `HomeView` 스위치 아래 | Light/Dark 기능 통과, 시각 부분 통과 |
| 전체 Home | `2929:13556`, `3039:26518` | 본문·시스템/하단 영역 조립 | `AppView` | 기기·데이터 차이로 Blocked |

### 2026-11-08 후속 범위 · 홈/필사 한/A 터치 영역

- [승인·수정 계획 v6](2026-11-08-home-locale-40ce639f-cross-platform-plan.md) · [iOS QA](../design-qa/2026-11-08-home-locale-40ce639f-qa.md) · [교차 플랫폼 보고](../design-qa/2026-11-08-home-locale-cross-platform-report.html). iOS/Android 터치 코드를 수정하고 표적 실행 검증을 마쳤다. 전체 Figma 화면 수용과 Notion 상태는 `In progress`.
- Figma 파일: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. 홈 Light/Dark `2929:13556`/`3039:26518`, 홈 토글 `2929:13611` 60×28pt. 필사 Light/Dark [`2929:17920`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-17920)/[`3087:28815`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3087-28815), 필사 토글 [`2929:18075`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-18075)/[`3087:28821`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3087-28821) 70×36pt. [필사 Light 토글 기준](../design-qa/assets/2026-11-08-cross-platform-home-locale/figma-typing-toggle-light-2929-18075.png) · [Dark 토글 기준](../design-qa/assets/2026-11-08-cross-platform-home-locale/figma-typing-toggle-dark-3087-28821.png).
- 사용자 승인 Figma 예외: “필사화면 토글 디자인을 홈화면과 동일하게 하자 지금보니 색상이 다르네.” 필사 토글은 Figma 원본의 연보라 70×36pt 대신 홈과 동일한 노란 60×28pt 디자인을 적용한다. 현재 실행 화면은 이미 홈 스타일이므로 표시 변경은 하지 않는다.
- 컴포넌트 책임: `HomeLocaleSwitch`는 한/A 선택·터치, `HomeView`는 노란 토글과 카드 경계, `TypingQuoteView.topSection`은 같은 노란 토글과 뒤로가기·입력 영역을 조립한다. 대상 상태는 한/영 선택 × Light/Dark, 필사 키보드 표시/숨김, 각 화면의 가장자리 탭이다.
- 수정 후 `HomeView`와 `TypingQuoteView`가 모두 `expandsHitArea: true`를 전달한다. 필사 경계 탭 XCTest를 Light/Dark에 추가해 2/2 표적 테스트가 통과했다. 수정 전 같은 좌표도 전환됐으므로 제보 오탭 재현은 미확정이다. 승인된 스타일 예외를 제외한 전체 화면 Figma 최종 수용은 Blocked다.

## 2026-11-01 · 주간 날짜 좌우 스크롤 QA

- Notion [Home 날짜 영역 좌우 스크롤](https://app.notion.com/p/Home-407e639fc7a48023a54fece5aa7bb156), ID `407e639f-c7a4-8023-a54f-ece5aa7bb156`.
- Figma 파일: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. 대상 전체 프레임 Light `2929:13556` / Dark `3039:26518`, 날짜 줄 `3204:2435`, 월 선택 `2929:15667`.
- 기준 이미지: [Light](../design-qa/assets/qa-home-date-407e639f-20261101/figma-home-light.png), [Dark](../design-qa/assets/qa-home-date-407e639f-20261101/figma-home-dark.png), 각 360×821pt 전체 화면; [날짜 줄](../design-qa/assets/qa-home-date-407e639f-20261101/figma-week-strip.png) 240×40pt.
- 대상 상태: 기본 오늘 오른쪽 끝, 이전/다음 주, 날짜 선택, 필사 완료, 과거 시작·오늘 경계, Light/Dark. 표시 데이터는 기존 회원 주간 응답의 날짜별 완료 기록을 사용한다.
- Figma 주석은 7일 노출과 좌우 스크롤을 명시한다. 사용자가 [독립 설계·계획 v1](2026-11-01-home-date-scroll-407e639f-plan.md)을 “v1 승인”했다. 표시 주만 이동하고 날짜 탭에서 명언을 바꾼다. [HTML 계획](2026-11-01-home-date-scroll-407e639f-plan.html), [QA 기록](../design-qa/2026-11-01-home-date-scroll-407e639f-qa.md), [AS-IS/TO-BE 보고](../design-qa/2026-11-01-home-date-scroll-407e639f-report.html).

| 컴포넌트 | Figma 노드 | 책임 | 조립 위치 | 검증 상태 |
|---|---|---|---|---|
| 월 선택 | `2929:15667` | 연·월 표시와 기존 달력 팝업 | `HomeDateControls` | Light/Dark 부분 통과 |
| 주간 날짜 | `3204:2435` | 7일, 선택/완료, 좌우 스크롤과 경계 | `HomeDateControls` | 기능 통과, 시각 부분 통과 |
| 전체 Home | `2929:13556`, `3039:26518` | 날짜 줄을 포함한 Light/Dark 전체 화면 | `HomeView` | Blocked: 360×821pt 기준과 390×844pt 런타임, 하단 광고 영역 차이 |

## 2026-10-09 iOS QA 대상

- Figma 파일: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X
- 전체 프레임: Light [`2929:13556`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-13556), Dark [`3039:26518`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3039-26518). Light 360×821pt, 오늘의 명언·한글/영문 선택 상태.
- 대상 컴포넌트: 명언 카드 `2929:13642`, 언어 토글 `2929:13611`.
- 전체 프레임 기준 이미지: `docs/design-qa/assets/ios-qa-preplan-2026-10-09/figma-home.png` (Light), `docs/design-qa/assets/home-figma-2929-9603/2026-09-07/figma-dark-3039-26518-default.png` (Dark). 루트 배경·상태바·하단 내비게이션을 포함한다.
- QA 기록: [2026-10-11 Home QA](../design-qa/2026-10-11-home-qa.md), [사전 계획](../design-qa/2026-10-09-ios-qa-preplan.html).
- 배치 원칙: 화면 부모가 카드·토글의 위치와 바깥 여백을 정하고, 본문·저자·언어 표시의 내부 패딩으로 크기를 정한다. Figma 60×28pt 토글은 360pt 기준 검증 결과이며 고정 프레임으로 지정하지 않는다. 긴 명언과 큰 글자에서도 내용이 잘리지 않아야 한다.
- 표시 데이터/동작: 선택 언어의 명언과 저자, 저자 검색, 명언 카드 탭·스와이프, 한글/영문 토글을 유지한다. 명언 본문은 GangwonEduAll OTF Bold 16pt, 저자는 Pretendard Regular 12pt; 토글은 노란색 `#FFCB5C` 배경·흰색 선택 표시·`#212121` 글자다.

| 컴포넌트 | Figma 노드 | 책임·상태 | 조립 위치 | 검증 상태 |
|---|---|---|---|---|
| `HomeQuoteCard` | `2929:13642` | Light/Dark 명언·저자, 한글/영문 줄바꿈·긴 문장 | `HomeView` | 부분 확인; 전체 화면 Blocked |
| `HomeLocaleSwitch` | `2929:13611` | 한글/영문 선택, 배경·선택 표시·글자색 | `HomeView` | 부분 확인; 전체 화면 Blocked |
| 전체 Home | `2929:13556`, `3039:26518` | 상태바부터 하단 내비게이션까지 조립 검증 | `AppView` | 부분 확인; 전체 화면 Blocked |

- 2026-10-11 결과: 글꼴·토글·카드 여백 구현, Light/Dark 390×844pt 캡처 및 나란히 보기 확보. Figma 360×821pt와 크기가 달라 전체 화면 최종 결과는 [Blocked](../design-qa/2026-10-11-home-qa.md).

## 회원 전용 데이터 경로 — 구현 (2026-10-11)

[회원 화면 진입 계획](1_login_member_only_followup_implementation_plan.md)과 [비회원 분기 정리 계획](1_login_guest_cleanup_implementation_plan.md)에 따라 비회원 일간 API, 로컬 좋아요·답변, 로그인 요구 모달을 제거했다. 완료 날짜는 회원 주간 응답에서 읽는다. 기존 회원 주간·일간 조회와 화면 구성은 유지한다. 아래 비회원 설명은 이전 구현 당시 기록이다. [검증 기록](../design-qa/2026-10-11-member-only-qa.md).

## Figma UI 기준

- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X/2.home?node-id=2929-13556
- 대상 프레임/노드: `2929:13556` (`2.home`)
- Dark render frame/node: `3039:26518` (`2.home`, 360×821). The section parent `2929:9603` is not a render target.
- 대상 기기/프레임 크기: light state. Request supplied 360×720, but Figma MCP metadata/export inspected on 2026-08-29 resolves the authoritative node to 360×821; implementation/QA use the actual exported 360×821 frame.
- 검증 상태: Blocked — seven current-build iPhone 17 Pro captures are retained, but their 402×874 runtime frame does not match the 360×821 Figma target, so strict full-frame acceptance remains unavailable.
- 기준 이미지: `docs/design-qa/assets/home-figma-2929-17193/2026-09-07/` (default, calendar-open, question-flow, streak-tooltip, image-flow)
- QA 기록: `docs/design-qa/2026-09-07-ios-home-interactions-qa.md`
- 답변 키보드 회귀 QA: `docs/design-qa/2026-09-23-ios-home-answer-keyboard-qa.md`
- 2026-10-07 답변 저장 QA: `docs/design-qa/2026-10-07-ios-home-calendar-answer-qa.md`
- 2026-10-07 주간 조회 캐시 QA: [Home weekly cache QA](../design-qa/2026-10-07-ios-home-weekly-cache-qa.md)
- 날짜/연속필사 패딩 QA: `docs/design-qa/2026-09-25-ios-home-date-streak-padding-qa.md`
- 반응형 레이아웃 QA: `docs/design-qa/2026-09-25-ios-home-responsive-layout-qa.md`
- Dark root 상세 명세: `docs/screens/2_home_dark.md` (root `2929:9603`, 상태별 render node와 기준 이미지)
- 2026-10-07 QA 조사: [답변 저장](2_home_qa_2026-10-07_answer.md), [이미지 크기 제한](2_home_qa_2026-10-07_image_size.md), [이미지 팝업 크기](2_home_qa_2026-10-07_image_popup.md), [공통 응답 지연](common_qa_2026-10-07_latency.md)
- 이미지 업로드 바이트 처리 QA: [2026-10-07 Home image size](../design-qa/2026-10-07-ios-home-image-size-qa.md). Figma 이미지 흐름 `3223:5107`, 보기 팝업 `3223:4773`; 표시 상태와 컴포넌트는 위 Home 이미지 흐름 그대로다. 이번 변경은 사진 선택 후 업로드 전 바이트 변환과 임시 파일 수명에 한정된다.
- 2026-10-07 이미지 팝업 수정 QA: [Figma 대조 기록](../design-qa/2026-10-07-home-image-popup-qa.md)

- API 계약 갱신 메모: 아래의 “답변 서버 계약 없음/세션 기록” 설명은 해당 UI 구현 당시 범위다. 2026-09-03 운영 배포된 [v2 답변·주간 조회 계약](../superpowers/specs/2026-09-08-home-calendar-api-contract.md)에 맞춰 iOS 회원 답변 저장과 주간 조회를 연결했다. 실서버 왕복 검증은 위 QA 기록의 남은 작업이다.

### 2026-10-07 답변 저장 대상

- Figma: 질문 흐름 `3110:33782`, 기록 전 `3110:33783`, 입력 `3110:34152`, 성공 토스트 `3110:34293`, 기록 후 `3110:34438` (동일 파일 URL은 위 QA 조사 문서 참조).
- 질문 본문에는 해당 날짜 서버 응답의 `questionKo`만 표시한다. 요청 중에는 `로딩중...`, 조회 실패 시 `질문을 불러오지 못했어요.`를 표시한다. 최종 응답의 질문이 누락되거나 공백이면 `등록된 질문이 없어요.`를 표시한다. [질문 상태 QA](../design-qa/2026-12-06-question.md)
- 컴포넌트: `HomeQuestionAnswerCard`가 v2 `questionKo`와 `answer`를 표시한다. `HomeView`는 기존 입력·기록·수정 UI를 유지하고 `HomeFeature`가 서버 저장 성공 후에만 완료 상태와 토스트를 바꾼다.
- 데이터/상호작용: 회원 조회의 날짜별 `dailyQuoteSeq`, 질문, 답변을 사용한다. 비회원 답변은 기존 앱 동작대로 세션 안에서 날짜별로 복원하며 서버에는 저장하지 않는다. 성공·실패·재진입·날짜 전환을 검증한다.
- 시각적 예외: 긴 서버 질문/답변, 키보드 포커스, 토스트 위치를 컴포넌트와 전체 360×821pt 프레임에서 확인한다.
- QA 기록: [2026-10-07 Home·Calendar 답변](../design-qa/2026-10-07-ios-home-calendar-answer-qa.md).

### 2026-10-07 회원 주간 조회 캐시

- Figma 기준: Home 전체 `2929:13556`, 주간 날짜 스트립 `3204:2435`의 현재 선택 날짜 우측 끝 배치와 명언 카드/질문 영역. 화면 구성과 날짜 선택 동작은 변경하지 않는다.
- 회원 첫 진입은 `GET /api/v2/member-quotes/weekly`에 `endDate` 없이 요청하고 서버 응답의 `endDate`를 7일 창 기준 날짜로 보관한다. 창 안 날짜 선택에는 HTTP 요청을 하지 않는다. 경계를 넘으면 서버 기준 7일 단위 `endDate`로 한 번 요청하고 기존 창 재진입은 캐시에서 읽는다.
- 같은 날짜의 답변·좋아요·이미지 변경은 메모리의 주간 캐시에 반영한다. 명언 ID가 없는 날짜는 날짜 셀은 유지하고 쓰기 액션의 기존 ID guard를 적용한다. 게스트는 기존 v1 일간 조회, 주간 응답에 선택 날짜가 누락된 회원은 v2 일간 조회를 사용한다.
- `HomeWeekStrip`과 명언 카드의 레이아웃·문구·자산은 수정하지 않았다. 새 데이터 경로의 요청 수와 날짜별 상태를 reducer 테스트 및 fixture UI 테스트로 확인했다. Figma 연결 재인증 필요와 런타임/Figma 프레임 크기 차이로 전체 시각 검증은 `Blocked`다.
- QA 기록: [주간 조회 캐시 QA](../design-qa/2026-10-07-ios-home-weekly-cache-qa.md).

### 2026-09-07 Home 상호작용 구현 계약

- 상위 범위: `2929:17193` (`2. home`, SECTION)
- 기본 Home: `2929:13556`; Dark Home: `3039:26518`
- 월 선택 기본/열림 컴포넌트: `2929:15667` / `2929:16221`
- 달력 열림 화면: `3139:1501`; 팝업 본체 `2929:16227`; 이전 월 `2929:16229`; 연도 `2929:16232`; 월 `2929:16236`; 다음 월 `2929:16240`; 요일 `2929:16243`; 날짜 그리드 `2929:16258`
- 주간 날짜: `3204:2435`. 현재/선택 날짜가 오른쪽 끝에 오도록 7일을 노출하고 과거 방향 탐색을 지원한다.
- 질문 컴포넌트 세트: `3087:29377`; 기본 `3087:29376`; 입력 포커스 `3139:1399`; 기록 완료 `3087:29378`
- 질문 흐름: `3110:33782`; 기록 전 `3110:33783`; 기록 중 `3110:34152`; 저장 토스트 `3110:34293`; 기록 후 `3110:34438`
- 연속 필사 안내 화면: `2929:18871`; 툴팁 그룹 `2929:19015`; 툴팁 `2929:19016`; Calendar 링크 `2929:19017`
- 이미지 흐름: `3223:5107`; 등록 전 `3223:4982`; 등록 후 `3223:4647`; 보기 `3223:4773`; 대체 보기 `2929:19326`; 삭제 확인 `2929:19488`
- 복사 토스트: 화면 `2929:19645`, 토스트 `2929:19773`; 좋아요 선택 상태 `2929:19784`
- 구현 범위 밖의 연결 화면: 필사 `2929:17920`, 공유 `2929:18239`/`2929:18543`, 로그인 모달 `2929:19027`. 기존 route만 유지한다.
- 기준 캡처: `docs/design-qa/assets/home-figma-2929-17193/2026-09-07/`

#### 상태와 동작

1. 월 영역 탭은 전체 Calendar 탭으로 즉시 이동하지 않고 Home 위에 `248×335pt` 달력 팝업을 토글한다. 외부 탭은 닫기, 날짜 선택은 Home 날짜 갱신·명언 재조회·팝업 닫기를 수행한다.
2. 연속 필사 수가 0일 때 상태 아이콘 탭은 안내 툴팁을 표시한다. 외부 탭은 닫고, `나의 필사현황 보기`는 기존 Calendar 탭으로 이동한다.
3. 질문 CTA는 명언 필사 화면으로 이동하지 않는다. 200 grapheme 이내의 답변을 Home 세션 상태에 기록하고 `답변을 기록했어요.` 토스트와 완료/수정 상태를 표시한다. 서버·DB 영구 저장은 별도 data contract가 없어 이번 UI 범위에서 제외한다.
4. 이미지 등록/보기/변경/삭제, 복사 토스트, 좋아요 선택은 기존 domain/API 연결을 보존하며 위 노드의 시각 상태로 검증한다.
5. 하단 바는 Figma와 사용자 확인에 따라 Home/Calendar/My page 3개 탭만 노출한다. QuoteList는 기존 기능 내부 이동 경로만 유지한다.
6. 답변 편집 포커스(`3139:1399`, 조립 화면 `3110:34152`)에서는 Home 헤더를 고정하고 본문을 스크롤해 기록 CTA를 키보드 바로 위에 유지한다. Home 하단 바는 키보드 위로 올라오지 않으며, 본문 드래그로 키보드를 내릴 수 있다.

### 컴포넌트 분해

| 컴포넌트 | Figma 노드 | 책임 | 조립 위치 | 검증 상태 |
|---|---|---|---|---|
| Status/top surface | `2929:13557`, `2929:15476` | `HomeHeader`: safe-area background, 60×26.666 logo, loaded zero-streak warning, optional real streak, My Page action | `HomeView` top | Partial current-build runtime evidence; strict acceptance blocked by viewport only |
| Date controls | `2929:15667`, `2929:16221`, `3139:1501`, `3204:2435` | 월 선택 toggle, bounded inline month calendar, selected day at right edge of the strip; completed dates only use genuine completed writing records | `HomeDateControls` below top surface | Partial current-build runtime evidence; strict acceptance blocked by viewport only |
| Locale prompt | `2929:15520` | Typing prompt and Korean/English switch | `HomeView` | Partial current-build runtime evidence; strict acceptance blocked by viewport only |
| Quote card | `2929:13642` | `HomeQuoteCard`: local Figma texture, quote/author search action, and date swipe; on today's latest quote the forward swipe emits no next action | `HomeView` | Partial current-build runtime evidence; strict acceptance blocked by viewport only |
| Quote actions | `2929:15503` | `HomeQuoteActionRow`: 16pt local assets, 42pt row/dividers; existing copy, share, live like toggle, and image registration actions | `HomeView` | Partial current-build runtime evidence; strict acceptance blocked by viewport only |
| Image upload and popup | image flow `3223:5107`, popup `3223:4773` | Selected image is prepared as a bounded JPEG before upload; the existing 320:373 popup displays the uploaded image, including the test fixture's local preview URL. No new controls or copy. | `HomeView` / `HomeImageDialog` | [Image size QA](../design-qa/2026-10-07-ios-home-image-size-qa.md); fixture runtime only, live server and strict Figma full-frame acceptance blocked |
| Question/answer | `3087:29376`, `3139:1399`, `3087:29378`, `3110:34152`, `3110:34293` | 200-grapheme 입력, 키보드 포커스 시 CTA 노출·대화형 키보드 닫기, 세션 기록, 저장 토스트, 완료/수정 상태. 명언 필사 route와 분리한다. | `HomeView` / `HomeFeature` | Focused interaction pass on iPhone 17 Pro; strict acceptance blocked by viewport only; 영구 저장은 별도 범위 |
| Bottom navigation | `3087:29254` | Figma-common Home/Calendar/My page 32pt light assets and shared 3-tab navigation | `AppView` / `FillsaBottomNavigationBar` | Partial current-build runtime evidence; strict acceptance blocked by viewport only |
| Dark Home appearance | `3039:26518` | `HomeFigmaPalette` resolves dark root `#212121`, card/input `#424242`, outlines/dividers `#616161`, white primary text, `#E0E0E0` action text, and `#9E9E9E` inactive weekday/input metadata. Local Figma SVG dark appearances cover logo, profile, quote texture, author search, and quote action icons. | `HomeView` / Home Figma components | Partial current-build runtime evidence; strict acceptance blocked by viewport only |

### 2026-09-25 날짜/연속필사 패딩 QA 범위

- 기준 프레임: `2929:13556` (`2.home`, Light, 360×821)
- 연속필사: 헤더 `2929:15476`, 연속필사 `2929:15495`, 프로필 `2929:15493`
- 날짜: 월 선택 `2929:15667` (x=20), 주간 스트립 `3204:2435` (x=102), 두 컴포넌트 간 9pt
- 대상 상태: 연속필사 100일, 완료 날짜 2개, 오늘 선택 상태
- 검증 상태: 기능 테스트 통과, 런타임 캡처 확보. 최종 시각 수용 Blocked

### 2026-09-25 반응형 레이아웃 QA 범위

- 기준 프레임: `2929:13556` (`2.home`, Light, 360×821)
- 액션 행: `3207:3059` (`Frame 1000007716`, 버튼 비율 `70:70:70:107`)
- 질문 입력창: `2929:13630`, answer box `2929:13634` (174pt는 최소 높이)
- 명언 카드: `2929:13642` (150pt는 기본/최소 높이)
- 이미지 팝업: 화면 `3223:4773`, popup `3223:4966` (320:373 비율)
- 달력: 열림 화면 `3139:1501`, open component `2929:16221`, popup `2929:16227` (월 버튼 아래 6pt)
- 연속필사 안내: 화면 `2929:18871`, tooltip `2929:19016` (화살표 중심을 상태 버튼 중심에 정렬)
- 대상 상태: 기본 Home, 긴 명언+접근성 글자 크기, 달력 열림, zero-streak tooltip, 이미지 팝업
- 검증 상태: 구현 전

## 기본 동작

- 디폴트: 현재 날짜 기준 명언 조회, 언어 기본값 한글
- 오늘 날짜 이후는 조회 불가

## 상단 영역

- 날짜(년월일, 요일) 노출
- 명언 노출
- 이전/다음 버튼으로 날짜별 명언 조회
- 한글/영어 전환 버튼으로 언어별 명언 조회
- 저자명 클릭 시 위키백과 URL로 이동
- 명언 영역 클릭 시 타이핑 화면(`2-3.write`)으로 전환

## 사진 영역

| 상태 | 동작 |
|------|------|
| 사진 미업로드 | 기본 이미지 노출 |
| 사진 업로드 | 업로드한 이미지 노출 |
| 비회원 | 잠금 표시 + 클릭 시 `modal_login` 팝업 노출 |
| 회원 + 클릭 | 이미지 팝업(`2-2.img_check/upload`) 노출 |

## 하단 버튼

| 버튼 | 동작 |
|------|------|
| 복사하기 | "{명언} - {저자}" 형식으로 클립보드 복사 → '복사되었습니다.' 토스트 (`2-5.toast_copy`) |
| 좋아요 | 좋아요 토글 저장 |
| 공유 | 공유 화면(`2-4.img_share`)으로 이동 |

## 오늘의 질문 답변

- Figma 입력 박스, 200 grapheme 제한, 글자 수, 기록/수정 CTA 및 접근성 라벨을 구현한다.
- 기록 CTA는 Home 세션 상태에 답변을 저장하고 `답변을 기록했어요.` 토스트를 표시한다. 수정 CTA는 동일 카드에서 편집 상태로 돌아간다.
- 질문 답변은 명언 필사 이동과 분리하며 `TypingFeature.korTyping`/`engTyping`이나 회원 명언 API에 전달하지 않는다.
- 현재 프로젝트에서 발견된 `memo`, `korTyping`, `engTyping` 저장 계약은 모두 `memberQuoteSeq`/명언 필사 전용이며 일반 질문 답변 계약이 아니다.
- 영구 저장 후속 기능은 (1) 질문 식별자와 날짜를 제공하는 Home 질문 data contract, (2) 답변 레코드의 저장·조회·수정/삭제 정책을 별도 범위에서 정한 뒤 구현한다.

## 하단 내비게이션 및 광고

- Figma `3087:29254`는 3개(Home/Calendar/My page) 120×60pt 항목이며, 공통 세 탭은 durable `home_nav_*` Figma SVG를 32pt template icon으로 사용한다. 선택 색은 `#5C65FF`, 비선택 텍스트/아이콘은 `#212121`이다.
- iOS 앱의 공용 하단 바는 Home/Calendar/My page 3개 탭만 노출한다. QuoteList 구현은 기존 기능 내부 이동을 위해 유지한다.
- Figma `3087:29249`의 광고 자리 표시 영역은 이번 출시에서 제외한다. Home을 포함한 모든 화면에 광고 UI를 렌더링하지 않는다.

---

## 타이핑 화면 `2-3.write`

### 2026-11-21 한글 조합 중 저장 판정 조사

- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X
- 대상 프레임/노드: 입력 Light `2929:17920`, Dark `3087:28815`; 결과 미완료 Light `2988:24015`, Dark `2929:9884`. 입력 Light 전체 프레임은 360×720pt, 키보드 표시 상태다.
- 기준 이미지: `docs/design-qa/assets/qa-selected-2026-10-28/figma-2929-17920.png`, `figma-3087-28815.png`. 2026-11-21 Figma MCP에서 Light 전체 프레임을 다시 확인했다.
- 대상 상태: 한글 마지막 글자 조합 중 저장, 조합 완료 후 저장, Light/Dark. 화면에 표시한 입력과 서버에 전송하는 입력이 같은지 확인한다.
- 서버 판정 상태: 대상 문장 저장 후 월간 조회에서 대상 `dailyQuoteSeq`가 있는 `completed=false`와 대상 기록 자체가 없는 경우를 구분한다. 기록 누락은 미완료로 단정하지 않는다. 제보 문장의 날짜는 확인되지 않았다.
- 구성: `TypingQuoteBodySection`의 글자 표시와 `TypingQuoteInputView`의 `UITextView` 입력, `TypingQuoteView`의 저장 버튼, `TypingFeature`의 저장 효과와 기존 결과 팝업. Figma에 없는 표시 상태나 문구는 추가하지 않는다.
- QA 기록: [2026-11-21 필사 완료 판정 QA](../design-qa/2026-11-21-typing-completion-qa.md).

| 컴포넌트 | Figma 범위 | 책임 | 조립 위치 | 검증 상태 |
|---|---|---|---|---|
| 입력 본문 | `2929:17920` / `3087:28815`의 문장·키보드 | 조합 중 화면 표시와 저장 입력 일치 | `TypingQuoteBodySection` | 조합 입력 회귀 테스트 통과, 전체 시각 수용 Blocked |
| 저장 액션 | 같은 입력 프레임의 저장 버튼 | 현재 입력으로 서버 저장 | `TypingQuoteView` / `TypingFeature` | 단위 테스트 통과, 실서버 미검증 |
| 결과 팝업 | `2988:24015` / `2929:9884` | 실제 `completed=false`만 미완료 표시 | `TypingQuoteView` | 누락 레코드 오판 수정, 사용자 사례 미재현 |

- Light target: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X/%E2%9C%92%EF%B8%8F%ED%95%84%EC%82%AC?node-id=2929-17920 (`2929:17920`)
- Dark target: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X/%E2%9C%92%EF%B8%8F%ED%95%84%EC%82%AC?node-id=3087-28815 (`3087:28815`)
- QA 기록: `docs/design-qa/2026-08-29-home-figma-ui-qa.md`, `docs/design-qa/2026-09-07-ios-home-dark-root-qa.md`

### Figma UI 기준 · 댓글 후속 검증 2026-10-29

- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X
- 대상 프레임/노드: Light `2929:17920`, Dark `3087:28815`; 안내 `3087:28753` / `3087:29001`; 복사 아이콘 `3087:28758` → `3087:28759`.
- 대상 상태: Light/Dark, 한국어/영어, 키보드 표시, 복사 버튼 터치 후 문장+저자 클립보드 복사.
- 기준 이미지: `docs/design-qa/assets/qa-selected-2026-10-28/figma-2929-17920.png`, `figma-3087-28815.png`.
- QA 기록: `docs/design-qa/2026-10-28-typing-prompt-9f40daf8-qa.md`; 댓글 계획: `docs/screens/2026-10-29-typing-prompt-9f40daf8-plan-v2.md`.
- 검증 상태: 댓글의 현재 빌드 재현과 복사 액션 검증 중.

| 컴포넌트 | Figma 노드 | 책임 | 조립 위치 | 검증 상태 |
|---|---|---|---|---|
| 안내 문구 | `3087:28753`, `3087:29001` | Pretendard Bold16/24, #5C65FF | `TypingPromptSection` | [6번 QA](../design-qa/2026-11-03-typing-prompt-3ffe639f-qa.md): Light/Dark 실행에서 캐릭터·Bold 확인, 제보 증상 미재현 |
| 복사 버튼 | `3087:28758`, `3087:28759` | 원본 19.2pt 아이콘, 선택 locale 문장+저자 복사 | `TypingQuoteView.bottomSection` | [6번 QA](../design-qa/2026-11-03-typing-prompt-3ffe639f-qa.md): Figma SVG 해시 일치·버튼 탭 후 클립보드 확인 |

### 상단

- 명언 노출, 타이핑 시 글자별 색상 변경
  - 올바른 입력: 검정
  - 틀린 입력: 빨강 (틀린 경우 한 글자까지만 입력 가능, 계속 타이핑 시 마지막 글자만 교체)
- 한글/영어 모두 타이핑 가능

### 하단

- 하단 내비게이션 바 숨김
- OS 자판 표시

| 버튼 | 동작 |
|------|------|
| 나가기 | 이전 화면으로 이동 (타이핑 내역 저장) |
| 복사 | "{명언} - {저자}" 형식으로 클립보드 복사 |
| 공유 | 바텀시트로 공유 (텍스트 형식: "{명언} - {저자}") |
| 좋아요 | 좋아요 토글 저장 |
| 저장하기 | 흰색 채움과 `#212121` 텍스트. Light `3087:28769`는 `#212121` 테두리, Dark `3087:28973`은 흰색 테두리. 타이핑 내역 저장 후 이전 화면으로 이동 |

- 뒤로가기 버튼 클릭 시에도 타이핑 내역 저장

---

## 이미지 팝업 `2-2.img_check/upload`

- 이미지 상세 화면 노출, 배경 딤 처리
- Figma 기준: [전체 Home 이미지 보기 `3223:4773`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X/2.home?node-id=3223-4773), 팝업 `3223:4966` (`notice_popup`). Light 360×821 전체 프레임, 중앙 팝업 320×373. 기준 이미지 `docs/design-qa/assets/home-responsive-layout/2026-09-27/figma-home-image-dialog.png` (전체 프레임) 및 2026-10-07 Figma MCP screenshot. 루트 배경, 상태바, safe area, 하단 navigation/home indicator를 포함한다.
- 대상 상태: 이미지 등록 후 보기. 가로/세로 사진 모두 같은 팝업 외곽과 중심을 유지하고 사진만 팝업 경계 안에서 `fill` crop한다. 다크 상태는 별도 디자인 `docs/screens/2_home_dark.md` 참조.
- 컴포넌트 분해 및 조립: `3223:4967` 사진 배경은 `HomeImageDialog`의 320×373 컨테이너 안에 배치한다. `3223:7071` 삭제 영역, `3223:4974` 명언/작가, `3223:4968` 하단 버튼 행을 같은 컨테이너 위에 조립한다. 전체 조립 화면은 `3223:4773`이다.
- 검증 상태: 가로/세로 이미지 팝업 외곽 고정과 crop은 iPhone 17e iOS 26.4 UI 테스트 및 전체 화면 캡처로 부분 통과. Figma 360×821과 런타임 390×844 불일치, 테스트 사진과 Figma 사진 차이 때문에 전체 조립 화면 최종 수용은 `Blocked`. [2026-10-07 QA 기록](../design-qa/2026-10-07-home-image-popup-qa.md)에 컴포넌트 및 전체 화면 증거를 기록한다.

| 버튼 | 동작 |
|------|------|
| 변경 | OS 팝업 → 사진 촬영 or 갤러리 업로드 → 성공 시 '이미지가 변경되었습니다.' 토스트 |
| 삭제 | 삭제 확인 팝업 → 확인 시 '이미지가 삭제되었습니다.' 토스트 |
| 확인 | 직전 Home 화면으로 이동 |

### 삭제 팝업

> "삭제하시겠습니까?"

| 버튼 | 동작 |
|------|------|
| 삭제 | 이미지 삭제 후 토스트 노출 |
| 취소 | 팝업 닫기 |

---

## 공유 화면 `2-4.img_share`

2026-11-01 공유하기 QA의 화면별 Figma 기준과 컴포넌트는 [Share 화면 문서](2_4_share.md), 이슈별 수정 범위는 [계획 v1](2026-11-01-share-408e639f-plan.md)과 [HTML 계획](2026-11-01-share-408e639f-plan.html), 검증 상태는 [QA 기록](../design-qa/2026-11-01-share-408e639f-qa.md)에 있다.

### V1

- 공유 이미지 배경에 명언 노출
- X 버튼으로 화면 닫기

| 버튼 | 동작 |
|------|------|
| 저장 | 이미지를 핸드폰에 저장 → '사진첩에 이미지가 저장되었습니다.' 토스트 |
| 공유 | 바텀시트로 공유할 앱 선택 |
| 복사 | OS 클립보드에 `"{명언} - {저자}"` 텍스트 저장 → '복사되었습니다.' 토스트 |

### V2 (V1 포함)

- 앱 설치 후 첫 진입 시에만 가이드 화면 노출
- 좌우 슬라이드로 공유 이미지 변경 가능
- 카카오톡 공유하기 지원 (템플릿: 이미지 + 명언 문구)
- 저장 / 공유 / 복사 버튼 노출

---

## API

### 일일 명언 조회 (비회원)

```
GET /api/v1/quotes/daily?quoteDate={quoteDate}
```

**Response: `DailyQuotaNoToken`**

### 일일 명언 조회 (회원)

```
GET /api/v2/member-quotes/daily?quoteDate={quoteDate}
```

**Response: `DailyQuoteDto`**

- v2 일일 명언 응답의 `date`를 `quoteDate`로 해석한다. 오래된 응답처럼 날짜 필드가 없을 때는 빈 기본값을 사용하며 화면의 선택 날짜는 Home state에서 별도로 관리한다.
- 선택 날짜가 주간 응답에 없을 때만 위 일간 조회를 보조 경로로 사용한다. 최초 회원 Home 조회는 `GET /api/v2/member-quotes/weekly`이며 `endDate`를 생략한다.

### 좋아요

```
POST /api/v1/member-quotes/{dailyQuoteSeq}/like
```

**Request Body: `LikeRequest`**  
**Response: `Int`**

### 이미지 업로드

```
POST /api/v1/member-quotes/{dailyQuoteSeq}/images
Content-Type: multipart/form-data
```

**Request: `MultipartBody.Part` (image 파트)**  
**Response: `MemberQuoteImageResponse`**

### 이미지 삭제

```
DELETE /api/v1/member-quotes/{dailyQuoteSeq}/images
```

**Response: `Int`**

### 타이핑 저장

```
POST /api/v1/member-quotes/{dailyQuoteSeq}/typing
```

**Request Body: `TypingQuoteRequest`**  
**Response: `Int`**

### 타이핑 조회

```
GET /api/v1/member-quotes/{dailyQuoteSeq}/typing
```

**Response: `MemberTypingQuoteResponse`**

## 2026-10-25 iOS QA 수정 기준

### 2026-11-21 타이핑 저장 결과 날짜별 조회 승인

- 승인: 사용자 “좋아 안드로이드 동작에 맞춰서 수정해보자”. [상세 HTML 계획](../design-qa/2026-11-21-typing-completion-replan.html) 범위의 저장 후 월별 조회를 날짜별 조회로 교체한다. Android는 API 동작 비교에만 사용한다.
- Figma UI 기준: [파일](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X), 필사 입력 Light `2929:17920` / Dark `3087:28815`, 결과 전체 프레임 Light 일반 완료 `3566:2674`·연속 완료 `2988:23962`·미완료 `2988:24015`, Dark 연속 완료 `2929:9844`·미완료 `2929:9884`. 기존 기준 이미지와 전체 화면 검증 제한은 [QA 기록](../design-qa/2026-11-21-typing-completion-qa.md)에 따른다.
- 컴포넌트와 상태: `TypingQuoteView`의 입력/저장 버튼 → `TypingFeature`의 저장 효과와 결과 상태 → `TypingResultPopup`의 기존 완료·미완료·격려·일반 완료 상태. 문구·자산·배치·버튼 동작은 기존 Figma 승인 상태를 유지한다.
- 표시 데이터와 상호작용: 저장 대상 `dailyQuoteSeq`와 `quoteDate`로 날짜별 완료 상태를 확인한다. 오늘 완료는 연속 완료, 과거 완료는 `isTodayWritten`에 따라 일반 완료/격려, 미완료는 미완료 팝업. 조회 실패·ID/날짜 불일치는 오류 경로. 재저장에도 현재 완료 상태를 사용한다.
- 시각 경계: Light/Dark와 360×720 기준 프레임, 키보드 표시/숨김, 팝업 오버레이와 홈 복귀. 이번 변경은 데이터 조회 경로와 결과 분기만 다룬다.

- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X
- Home 복사 `2929:19645`/`2929:19773`, 이미지 `3223:4647`, 연도 메뉴 `3139:1501`, 타이핑 `2929:17920`/`3087:28815`. 컴포넌트: 액션 행의 이미지 상태, 복사 토스트, 연도 메뉴, 타이핑 안내와 저장 결과. 대상: Light/Dark, 등록/삭제, 날짜 변경, 키보드, 저장 성공/실패.
- 기준 이미지/QA: [2026-10-25 QA](../design-qa/2026-10-25-ios-qa.md). 구현·기능 테스트 및 전체 캡처 비교 완료. 컴포넌트 부분 통과, 동일 크기 프레임·폰트 차이로 조립 화면 최종 수용 Blocked.
- 구현 계획: [iOS QA](../superpowers/plans/2026-10-25-ios-qa.md).

### 저장 결과 팝업 컴포넌트 기준

- Light 전체 프레임 `2988:23906` / `2988:23962` / `2988:24015`; Dark `2929:9801` / `2929:9844` / `2929:9884`.
- 컴포넌트: 80% 검정 배경, 320pt 중앙 카드, 120pt 캐릭터, 20pt 제목, 49pt 확인/취소/필사하기 버튼.
- 캐릭터: Light `3039:28660`, `3039:28689`, `3039:28715`; Dark `3025:24682`, `3025:24708`, `3025:24732`.
- 표시 분기는 아래 Notion 기획 조사 결과를 우선 참고한다. 기존 제안인 `currentStreak >= 2`는 확정 기획이 아니므로 적용하지 않는다. 문자열 길이나 POST 반환 Int로 완료 여부를 추정하지 않는다.

### 저장 팝업 Notion 기획 조사 · 2026-10-25

- [연속필사 기획](https://www.notion.so/293e639fc7a480089621fa884d2d00c0) §2·§3-2: 타이핑 저장 또는 이미지 업로드 시 연속 필사 / 필사 완료 / 필사 미완료 팝업으로 분기한다. 연속 필사는 오늘의 문장을 당일 완료한 기록이며 첫 시작도 `current_streak = 1`이다. 팝업 기준을 단순히 2일 이상으로 정의한 문구는 없다.
- 같은 문서의 `293e639f-c7a4-801a-af1f-e872d8c7ea6e` 댓글(2025-11-04~07): 오늘이 아닌 문장과 오늘 문장을 모두 완료한 경우 기존 ‘오늘도 이어서 필사를 해주세요!’가 혼동을 준다는 논의 후 **‘필사 완료!’** 케이스 추가가 확인된다. 첨부된 Figma 캡처의 라벨은 `(오늘X)필사 + (오늘)필사 완료`다. 기존 3종 프레임만으로 전체 기획을 다 확인했다고 볼 수 없다. 해당 추가 상태의 현재 Figma 노드와 중복 완료 시 우선순위는 추가 확인이 필요하다.
- 미완료 분기 댓글(2025-11-02~03): 기존 하단 토스트 대신 미완료 중앙 팝업으로 변경하는 안이 승인되었다.
- [위젯/팝업 백엔드 개발](https://www.notion.so/28de639fc7a4808c894bdfbf80b77f39): `POST /api/v2/member-quotes/{dailyQuoteSeq}/typing`은 `memberQuoteSeq`, `completedChanged`, `todayCompletedChanged`를 반환한다. 두 Boolean은 **완료 상태의 변경 여부**이며 현재 완료 상태와 같지 않다. 현 iOS는 v1/Int를 사용하므로 v2 계약을 반영할 수 있는지 확인해야 한다. [2025-11-17 배포 기록](https://www.notion.so/2aee639fc7a480deaa1cdc1462a9556e)에도 v2 추가가 명시되어 있다.
- [저장 관련 논의](https://www.notion.so/222e639fc7a480f196e9e9135428683f)의 2025-07-01 댓글: 저장 후 입력 화면에 남는 방향에 합의했다. 이후 연속필사 팝업 도입 전 기록이므로 이를 근거로 새 팝업의 확인·취소 이동까지 확정하지 않는다.
- 이번 조사로 기존의 ‘기획 없음/분기 전체 사용자 확인 대기’ 판단을 정정한다. 남은 확인 범위는 추가된 완료 상태의 현재 Figma 대응, 최초·반복 완료의 정확한 팝업 우선순위, 확인·취소·필사하기 버튼 이동이다. 이번 조사는 앱 코드를 변경하지 않았다.

### 저장 팝업 규칙 추가 조사 · 2026-10-25

- Notion 디자인 공유 댓글이 가리키는 [v.3.0 팝업 영역 `2438:13453`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2438-13453)을 직접 조회했다. ‘필사 완료!’ 원본은 Light `2480:1165`, Dark `2480:1179`로 현재 파일에 존재한다. 라벨 `2480:1199`는 `(오늘X)필사 + (오늘)필사 완료`, 연속 라벨 `2480:1197`은 `연속(매일) 필사했을 때 노출`이다. 이 영역에는 실제 목적지/동작을 가진 prototype reaction이 없다.
- 리뉴얼 페이지 `2929:3720`의 확보된 metadata에서는 ‘연속 필사 완료!’ 외의 독립 ‘필사 완료!’ 문구를 찾지 못했다. v.3.0의 일반 완료는 기존 아이콘 디자인이므로 리뉴얼 캐릭터 디자인과 임의로 혼합하지 않는다.
- 백엔드 문서·타이핑 v2 페이지·해당 QA 티켓·디자인 공유 페이지의 조회 가능한 댓글을 추가 확인했으나 아래 정책을 확정하는 설명은 발견하지 못했다.

| 미확정 정책 | 결정해야 하는 구체적 사례 |
|---|---|
| 최초 완료와 팝업 우선순위 | 오늘 문장을 첫날 완료(`currentStreak=1`)했을 때 표시할 팝업; 오늘을 이미 완료한 뒤 과거 문장을 새로 완료했을 때 일반 완료를 우선할지 |
| 재저장 | 같은 완료 문장을 다시 저장하거나 타이핑 완료 후 이미지를 업로드했을 때 완료 팝업 재노출 여부; 재노출하지 않을 때 저장 토스트 사용 여부 |
| 버튼·이탈 동작 | 완료 확인 후 입력 화면 유지/복귀; 미완료 취소 후 닫기/복귀; 필사하기 후 입력 재개; 뒤로가기에는 자동 저장만 할지 결과 팝업도 표시할지 |
| 네 번째 상태의 디자인 | ‘필사 완료!’를 현재 리뉴얼 UI에 적용할 원본 프레임 지정 또는 기존 v.3.0 프레임 사용 승인 |

- `completedChanged=false`는 미완료와 이미 완료한 재저장을 모두 포함할 수 있으므로 이 값만으로 미완료 팝업을 선택하지 않는다. 서버 계약/현재 완료 상태 확인은 구현 조사 항목이며 사용자에게 API 구현 방식을 결정하도록 요청하지 않는다.

### 사용자 확정 정책 · 2026-10-25 (위 미확정 표보다 우선)

- 오늘 문장 관련 분기는 제안을 승인했다: 오늘 문장 완료는 첫날부터 ‘연속 필사 완료!’, 오늘을 이미 완료한 상태에서 과거 문장 완료는 ‘필사 완료!’.
- 재저장 시에도 결과 팝업을 재노출한다. 완료 변경 여부만으로 팝업을 생략하지 않는다.
- 완료 팝업의 ‘확인’은 Home으로 이동한다.
- 미완료 팝업의 ‘취소’는 팝업만 제거하고 입력 화면에 남는다. 이전 제안인 취소→홈은 폐기한다.
- 일반 완료의 기존/리뉴얼 디자인 선택은 보고서 검토 후 결정한다. [HTML 원본 비교 보고서](../design-qa/2026-10-25-popup-design-comparison.html): Light/Dark 원본 4장, 크기·색상·자산 비교 및 확정 정책. 이번 보고서 작성에서는 앱 동작을 변경하지 않았다.

### 리뉴얼 팝업 적용 승인 · 2026-10-25

- 사용자 ‘리뉴얼 팝업 사용’ 승인: 일반 완료는 `2988:23906` / `2929:9801`의 리뉴얼 카드·필사 캐릭터·버튼을 재사용하고 제목만 기존 일반 완료의 ‘필사 완료!’로 표시한다. 이 문구 치환은 사용자 승인 예외다. 기존 v3 엄지 아이콘은 사용하지 않는다.
- 대상 Figma: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2988-23906 (Light), https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-9801 (Dark). 전체 원본은 `../design-qa/assets/ios-qa-2026-10-25/figma-<node>.png`.
- 컴포넌트: 재사용 `TypingResultPopup`의 캐릭터·제목·확인/취소 버튼, `TypingQuoteView`의 modal overlay. 상태: 오늘 완료/오늘 미완료 상태의 과거 완료/오늘 완료 상태의 과거 완료/미완료, Light/Dark, 재저장, 확인→홈, 취소→입력 유지.
- 저장 POST v2 뒤 월별 현재 완료 상태 및 서버 오늘 완료 여부를 조회한다. `completedChanged=false`를 미완료로 간주하지 않는다. 조회 실패 시 성공 팝업을 추측하지 않고 입력을 유지한다. 뒤로가기는 기존 저장 후 복귀 경로를 유지한다.
- QA: [2026-10-25 기록](../design-qa/2026-10-25-ios-qa.md). 팝업 4종 연결 및 Light/Dark 동작 검증 완료. 전체 프레임·폰트 차이로 최종 시각 수용은 Blocked.

### 저장 팝업 구현 및 검증 · 2026-10-25

#### 2026-11-08 후속 QA 11 · Android 날짜별 결과 분기

- [승인 계획 v2 HTML](2026-11-08-typing-result-3ffe639f-cross-platform-plan.html) · [Markdown](2026-11-08-typing-result-3ffe639f-cross-platform-plan.md) · [AS-IS/TO-BE 보고서](../design-qa/2026-11-08-typing-result-cross-platform-report.html). Android는 저장 성공 뒤 해당 날짜 완료와 오늘 작성 여부를 새로 읽어 네 결과로 분기한다. iOS는 기존 TCA 분기와 Light/Dark 4종 시뮬레이터 UI fixture를 확인했다. 회원 실서버와 전체 Figma 화면 수용은 Blocked.

#### 2026-11-03 후속 QA 7 · 제목과 연속 완료 캐릭터

- Figma 파일: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. 새 일반 완료 Light 전체 `3566:2674`/카드 `3566:2737`/캐릭터 `3566:2743`, 연속 완료 Light 전체 `2988:23962`/캐릭터 `3039:28689`, Dark 전체 `2929:9844`/캐릭터 `3025:24708`. 전체 상태는 360×720, 카드 320pt, 그림 120pt, 제목 Pretendard Bold 20pt/30pt, 확인 49pt다. [7번 계획](2026-11-03-typing-result-3ffe639f-plan.md)·[QA](../design-qa/2026-11-03-typing-result-3ffe639f-qa.md).
- 기존 격려/미완료 결과도 같은 공유 팝업의 버튼·상태 회귀 대상으로 확인한다. 새로운 일반 완료 Figma는 이전 사용자 승인으로 재사용하던 리뉴얼 카드/캐릭터·제목 `필사 완료!`와 직접 대조한다. 연속 완료 Light/Dark의 1x PNG 확대 품질은 실행 캡처로 판정한다. Figma에 없는 토스트나 분기는 추가하지 않는다.
- [7번 결과](../design-qa/2026-11-03-typing-result-3ffe639f-qa.md): 연속 완료 Light/Dark 120×120px PNG 확대 흐림을 실행 캡처로 재현해 Figma 캐릭터 벡터로 교체했다. 새 일반 완료 Light는 기존 필기 캐릭터와 달라 `3566:2743` 인사 캐릭터 원본 SVG로 교체했다. UI 테스트는 수정 전 2건·연속 벡터 후 2건·최종 Light 1건 통과. 새 Dark 일반 완료 프레임은 확인되지 않아 기존 Dark 디자인을 유지하며 전체 화면 수용은 Blocked다.

- POST `/api/v2/member-quotes/{id}/typing` 응답 모델을 연결했다. GET typing은 기존 v1을 유지한다.
- `completedChanged`/`todayCompletedChanged`는 현재 완료가 아닌 변경 여부이므로 재저장 판정에는 사용하지 않는다. 기존 월간 조회의 `completed`와 과거 문장일 때 회원 streak의 `isTodayWritten`으로 결과를 정한다.
- `saveTapped`는 결과 팝업, `saveAndBack`은 저장 후 즉시 복귀. 팝업 표시 중 배경 접근성과 입력을 막고 키보드를 숨긴다. 저장·조회 실패 시 입력을 유지한다.
- 전체 단위+팝업 UI 142건 통과. 상세 증거·최종 시각 제한은 [QA 기록](../design-qa/2026-10-25-ios-qa.md), 원문 포함 결과는 [HTML 보고서](../design-qa/2026-10-25-ios-qa-report.html).


## 2026-10-25 전체 화면 비교 보고서

현재 선택 QA 1 실행 기준: [필사 안내 독립 설계 v1](2026-10-28-typing-prompt-9f40daf8-plan.md) · [독립 QA](../design-qa/2026-10-28-typing-prompt-9f40daf8-qa.md). 이슈 2 저장 팝업은 별도 승인 대상이다.

후속 선택 QA: [2026-10-28 필사 안내·저장 팝업 상세 계획 v1](2_home_qa_2026-10-28_typing.md) · [AS-IS QA 기록](../design-qa/2026-10-28-selected-ios-qa.md). 계획 검토 대기이며, 아래의 과거 비교 기록과 구분한다.

- 기준: [Figma 리뉴얼 페이지 2929:3720](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-3720). 대상: 2929:13556, 3139:1501, 3110:33783/34152/34293/34438, 3223:4982/4647/4773.
- [iOS 전체 화면 HTML](../design-qa/2026-10-25-full-screen-audit.html) · [QA 기록 및 컴포넌트 범위](../design-qa/2026-10-25-full-screen-audit-qa.md).
- Light/Dark 전체 실행 캡처와 기준 이미지는 QA의 manifest에서 연결한다. 이번 작업은 수정 후보를 추리는 조사이며 UI 구현은 변경하지 않는다. 승인 정책·fixture 데이터·시스템 크기 차이를 별도로 기록하고, 미확보 상태를 Pass로 처리하지 않는다.


### 2026-10-28 · 이슈1 패딩 기반 기기 대응

- 승인: 이슈1 + 공통 Pretendard 등록, 부모 공간/패딩 방식, “본문만 스크롤하도록 허용”.
- 필사 안내·액션은 유지하고 본문만 남는 영역에서 스크롤한다. 기본/큰 글자·긴 문장을 iPhone17e 및 SE3에서 검증한다. TCA 상태·입력 조합·저장 계약은 유지한다.
- [독립 설계](2026-10-28-typing-prompt-9f40daf8-plan.md) · [검증/남은 시각 차이](../design-qa/2026-10-28-typing-prompt-9f40daf8-qa.md) · [원본·댓글·AS-IS/TO-BE HTML](../design-qa/2026-10-28-typing-prompt-9f40daf8-report.html).
- 공용 토글·커서 줄바꿈 등 기존 차이 때문에 전체 UI 최종 수용과 구분한다. 저장 팝업 이슈2의 고유 수정은 포함하지 않는다.
