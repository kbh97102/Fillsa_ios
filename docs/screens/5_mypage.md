# [마이 페이지] `5.mypage`

## 2026-11-06 Apple 로그인 프로필 QA · 조사만

- 사용자 요청에 따라 [Notion 40ee639f 조사 계획 v2](2026-11-06-mypage-profile-40ee639f-plan.md) · [HTML](2026-11-06-mypage-profile-40ee639f-plan.html) · [조사 보고](../design-qa/2026-11-06-mypage-profile-40ee639f-research.md) · [보고 HTML](../design-qa/2026-11-06-mypage-profile-40ee639f-research.html)만 작성했다. 실제 Apple 계정·서버 재현과 앱 UI 변경은 수행하지 않았다.

## 2026-11-03 메뉴 아이콘·Light 로고 QA · 3번 진행 중

- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X
- 대상 프레임: 회원 My Page Light [`2929:11031`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-11031), 360×720. [전체 프레임 기준 이미지](../design-qa/assets/2026-11-03-mypage-icons-40ce639f/figma-2929-11031.png)는 루트 배경·status bar·하단 3탭·광고 영역을 포함한다.
- 하위 노드: 로고 틀 `2929:11034` 64×30, 벡터 그림 `2929:11035` 60×26.666; 메뉴 `2929:11070`, 테마 행 `2929:11085`, 아이콘 틀 `2929:11087` 20×20과 내부 그림 `2929:11088` 15×15.
- 표시 데이터·구조: 회원 카드, 공지사항·알림·테마, 로그아웃·버전·회원탈퇴, 3탭. 로고와 아이콘만 3번 수정 대상이며 회원 데이터·메뉴 동작은 유지한다.
- 대상 상태·엣지: Light 로고 선명도·테마 아이콘 크기, Dark 로고 회귀, 390×844 Simulator와 Figma 360×720 기기 크기 차이. 제보 AS-IS/TO-BE는 실행 증거와 구분한다.
- 수정 전 실행 화면: [Light 전체 캡처](../design-qa/assets/2026-11-03-mypage-icons-40ce639f/runtime-asis-light-full.png), iPhone 17e 계열 390×844pt / iOS 26.4 fixture. 로고 흐림과 테마 그림 확대를 확인했다.
- 계획: [Markdown](2026-11-03-mypage-icons-40ce639f-plan.md) · [HTML](2026-11-03-mypage-icons-40ce639f-plan.html). QA 기록: [3번 독립 QA](../design-qa/2026-11-03-mypage-icons-40ce639f-qa.md).

| 컴포넌트 | Figma 노드 | 책임·상태 | 조립 위치 | 검증 상태 |
|---|---|---|---|---|
| Light 로고 | `2929:11034`/`2929:11035` | 64×30 틀과 벡터 그림 | My Page 헤더 | 수정 후 부분 통과 |
| 메뉴 테마 아이콘 | `2929:11087`/`2929:11088` | 20×20 틀·15×15 그림 | 테마 메뉴 행 | 수정 후 부분 통과 |
| 메뉴 조립 | `2929:11070` | 공지·알림·테마 정렬 | My Page 본문 | 수정 후 부분 통과 |
| 전체 화면 | `2929:11031` | 상단부터 3탭·시스템 영역 | AppView | Blocked: 프레임·데이터 상태 차이 |

## 2026-11-03 탈퇴 팝업 딤 QA · 1번 진행 중

- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X
- 대상 프레임/노드: Light [2936:20033](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2936-20033), Dark [2936:20153](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2936-20153); 각 360×720, 탈퇴 팝업 표시 상태.
- 기준 이미지: [Light 전체 프레임](../design-qa/assets/2026-11-03-mypage-resign-40ce639f/figma-light-2936-20033.png), [Dark 전체 프레임](../design-qa/assets/2026-11-03-mypage-resign-40ce639f/figma-dark-2936-20153.png). 루트 배경·status bar·하단 영역 포함.
- 표시 데이터·구조: 두 Figma 프레임은 비회원 카드·4탭이다. 2026-11-03 사용자가 현재 회원 전용·3탭 유지와 팝업·딤만 적용을 확인했다. 탈퇴 팝업의 문구·탈퇴하기·취소와 본문/하단/시스템 영역 딤을 대상으로 한다. 비회원 카드·4탭은 이 이슈 범위가 아니다.
- 상태/엣지: Light/Dark, 팝업 전/후, 취소 후 탭 재활성화, 전역 로딩과의 겹침. 화면 전체 Figma 수용은 프레임 상태·크기 차이를 기록해야 한다.
- 검증 상태: iPhone 17e 수정 전 Light/Dark 전체 화면에서 하단 3탭 딤 누락 재현. 루트 팝업 이동과 Figma 딤 색 적용 후 탈퇴 팝업 XCTest 통과. 팝업·3탭 딤은 부분 통과, status bar 아이콘과 Figma 전체 프레임의 상태·크기 차이로 조립 화면 수용은 Blocked. [2차 QA 기록](../design-qa/2026-11-03-mypage-resign-40ce639f-qa.md).
- QA 기록: [1번 독립 QA](../design-qa/2026-11-03-mypage-resign-40ce639f-qa.md). 계획 [Markdown](2026-11-03-mypage-resign-40ce639f-plan.md) · [HTML](2026-11-03-mypage-resign-40ce639f-plan.html).

### 컴포넌트 분해
| 컴포넌트 | Figma 범위 | 책임·상태 | 조립 위치 | 검증 상태 |
|---|---|---|---|---|
| 탈퇴 팝업 딤 | Light `2936:20117`, Dark `2936:20249` | 팝업 중 전체 화면 회색 처리 | `AppView` 루트 | 본문·3탭 부분 통과, status bar 아이콘 차이 |
| 탈퇴 팝업 카드 | Light `2936:20119`, Dark `2936:20251` | 문구·버튼·Light/Dark 카드 | 루트 팝업 내부 | 2차 부분 통과: Light 그림자 포함 |
| 회원 My Page 조립 | Light `2936:20033`, Dark `2936:20153`의 승인된 팝업·딤 범위 | 회원 화면의 3탭까지 딤 | `AppView` | Blocked: Figma 상태·크기, 시스템 아이콘 차이 |

## 2026-10-09 iOS 테마 팝업 QA 대상

- Figma 파일: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X
- 전체 프레임: Light [`2929:11178`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-11178), Dark [`2929:11694`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-11694); Light 기준 360×634pt, 테마 팝업 표시 상태.
- Light 전체 프레임 기준 이미지: `docs/design-qa/assets/ios-qa-preplan-2026-10-09/figma-theme.png` (루트 배경·상태바·하단 내비게이션 포함). Dark 프레임은 Figma MCP에서 재조회했고 [QA 기록](../design-qa/2026-10-11-mypage-qa.md)에 노드 참조를 남겼다.
- QA 기록: [2026-10-11 My Page QA](../design-qa/2026-10-11-mypage-qa.md), [사전 계획](../design-qa/2026-10-09-ios-qa-preplan.html).
- 배치 원칙: 팝업 부모의 좌우 20pt 화면 여백, 카드 자식의 좌우 12pt 내부 패딩과 세로 간격으로 크기를 정한다. Figma의 320×237pt는 360pt 화면에서의 검증값이며 고정 프레임으로 사용하지 않는다. 배경·테두리는 내부 패딩까지 포함한 카드 경계에 적용한다.
- 표시/동작: Light/Dark/System 선택, 확인 액션, 팝업 표시 중 상태바·하단 내비게이션·홈 인디케이터까지 전체 딤. 현재 승인된 3탭 구조를 유지한다.

| 컴포넌트 | Figma 노드 | 책임·상태 | 조립 위치 | 검증 상태 |
|---|---|---|---|---|
| `MyPageThemeDialog` | Light `2929:11178`, Dark `2929:11694`의 팝업 | 선택 행·확인 버튼, Light/Dark/System | `AppView` 오버레이 | 부분 확인; 전체 화면 Blocked |
| 전체 My Page | `2929:11178`, `2929:11694` | 하단 내비게이션을 포함한 딤·팝업 위치 | `AppView` | 부분 확인; 전체 화면 Blocked |

- 2026-10-11 결과: 팝업 패딩과 전체 딤을 구현하고 Light/Dark 390×844pt 캡처를 확보했다. Figma 360×634pt와 크기 및 회원 데이터가 달라 [전체 화면 결과는 Blocked](../design-qa/2026-10-11-mypage-qa.md).

## 회원 전용 전환 — 구현 (2026-10-11)

스플래시와 루트 화면 이동에서 회원 세션만 My Page에 접근한다. 비회원 카드·로그인 버튼을 제거했고, 인증 소실·로그아웃·탈퇴 완료는 로그인 화면으로 이동한다. 아래 비회원 설명은 이전 화면 명세의 기록이다. [검증 기록](../design-qa/2026-10-11-member-only-qa.md).

## 공통 (비회원 / 회원)

| 항목 | 동작 |
|------|------|
| 공지사항 버튼 | 공지사항 페이지로 이동 |
| 알림 버튼 | 알림 페이지로 이동 |
| 버전 표시 | 현재 앱 버전 노출 |
| 테마 버튼 (V2) | 테마 팝업 노출 (라이트 / 다크 / 시스템) |

## 레이아웃

- Figma 360pt 캔버스에서 본문 카드의 x=20, width=320은 화면 좌우 20pt 여백을 뜻한다.
- 회원 정보, 로그인, 메뉴 카드는 320pt로 고정하지 않는다. 화면 루트에서 좌우 20pt를 한 번만 적용하고, 카드는 남은 너비를 채운다.
- 2026-10-09 테마 선택 팝업은 부모 여백과 자식 패딩으로 크기를 정하고, Figma 측정값은 비교에 사용한다.

## 비회원

- 로그인 버튼 → 로그인 페이지로 이동

## 회원

- 회원 정보 노출: 프로필 사진, 닉네임
- 로그아웃 버튼 → 로컬 세션 정리 후 로그인 화면으로 이동. 로컬 정리 오류가 나도 로그인 화면으로 이동하며, 로그아웃 요청 기록으로 재시작 시 Home 진입을 막는다. [결정 및 수용 조건](1_login.md), [실행 캡처](evidence/2026-10-09-member-logout-login.png).
- 하단 메뉴 순서: `로그아웃` → `버전` → `회원탈퇴`
- `회원탈퇴`는 별도 카드·화살표 없이 50pt 행으로 직접 노출한다. 텍스트는 `#616161`이다.
- Figma 기준: `2929:11031`

### 회원 탈퇴

- `회원탈퇴` 클릭 시 확인 모달을 표시한다.
- Figma 기준: 라이트 `2936:20033`, 다크 `2936:20153`
- 모달은 화면 중앙의 `320×189pt` 카드이며, 라이트는 `#FFFFFF`, 다크는 `#424242` 배경과 `#616161` 외곽선을 사용한다.
- 모달 하단에는 12pt 간격의 `142×49pt` 버튼 두 개를 배치한다. `탈퇴하기`는 보라색 채움·흰 텍스트, `취소`는 흰 배경·보라색 1pt 외곽선·보라색 텍스트다.

> "탈퇴하시겠습니까?"
> "탈퇴 후에는 작성하신 필사 정보를 되돌릴 수 없습니다. 😢"

| 버튼 | 동작 |
|------|------|
| 탈퇴하기 | 계정 삭제 처리 |
| 취소 | 모달 닫기 |

---

## API

### 회원 스트릭 조회

```
GET /api/v1/member-streaks
```

**Response: `MemberStreakResponse`**

### 회원 탈퇴

```
DELETE /api/v1/auth/withdraw
```

**Response: `204 No Content` 또는 빈 본문의 2xx 응답**

- 인증 토큰 필요
- 성공 시 로컬 토큰, 사용자명, 프로필 이미지 정보를 삭제하고 Home으로 이동한다. 탈퇴 API가 성공한 뒤 로컬 정리가 실패해도 이미 삭제된 계정을 실패로 안내하지 않고 Home으로 이동한다.
- 서버가 이미 탈퇴된 사용자에게 `404 / errorCode 1002 / Withdrawal user`를 반환하면, 로컬에 남은 이전 토큰을 정리하고 탈퇴 완료와 동일하게 Home으로 이동한다. 그 밖의 탈퇴 API 오류는 실패 안내를 표시한다.
- 모든 인증 API 인터셉터와 로그인/로그아웃은 앱 전역의 동일한 Keychain 토큰 저장소를 사용한다. 이는 Android의 단일 DataStore를 주입하는 것과 같으며, 로그인·탈퇴 뒤 이전 refresh token이 메모리 캐시에 남지 않게 한다.

### 회원 전용 2차 변경 목표 — 계획, 미구현

- 탈퇴 API 성공과 이미 탈퇴된 계정(`404 / errorCode 1002 / Withdrawal user`)은 로컬 인증 정보 정리 결과와 관계없이 로그인 화면으로 이동한다. 그 밖의 서버 오류는 현재 My Page와 실패 안내를 유지한다.
- 로컬 정리 중 취소나 오류가 발생해도 서버에서 탈퇴가 확정됐다면 회원 화면에 남지 않는다.
- 비회원 My Page 카드와 로그인 버튼은 회원 전용 진입 경로를 닫은 후 제거한다. 회원 카드·로그아웃·버전·탈퇴의 표시와 순서는 유지한다.
- 구현 순서와 검증은 [화면 진입·세션 종료 계획](1_login_member_only_followup_implementation_plan.md), [비회원 코드 정리 계획](1_login_guest_cleanup_implementation_plan.md)을 따른다.

### 버전 업데이트 팝업 확인

```
GET /api/v1/popups/version-update?currentVersion={currentVersion}
```

**Query Parameter**

| 파라미터 | 기본값 | 설명 |
|----------|--------|------|
| currentVersion | `0.0.2` | 현재 앱 버전 |

**Response: `PopupResponse`**

### 일반 팝업 확인

```
GET /api/v1/popups/general
```

**Response: `PopupResponse`**

---

## 전역 팝업 표시 흐름

Android 기준:

- `MainActivityViewModel.getPopupGeneral()`이 일반 팝업과 버전 업데이트 팝업을 조회한다.
- 팝업 표시 우선순위는 `VERSION_UPDATE` → `NOTICE` → `EVENT` 순서다.
- 일반 팝업은 `CheckPopupIsHiddenUseCase`로 hidden 여부를 확인한 뒤 표시한다.
- 버전 업데이트 팝업은 hidden 여부를 확인하지 않고 표시 큐에 넣는다.
- `GeneralDialogs`에서 `VERSION_UPDATE` 또는 이미지가 있는 `NOTICE`/`EVENT`는 이미지 전용 팝업으로 표시한다.
- 이미지가 없는 `NOTICE`/`EVENT`는 제목/내용 팝업으로 표시하고 `오늘 보지 않기`를 제공한다.
- `오늘 보지 않기`는 `AddHiddenPopupUseCase`로 popup seq를 저장한다.
- Android는 `ClearHiddenInfoWorker`를 매일 00:30에 실행해 hidden popup 목록을 비운다.

주의:

- 현재 Android `MainActivity.onCreate()`의 `mainActivityViewModel.getPopupGeneral()` 호출은 주석 처리되어 있다.
- iOS는 Android에 존재하는 ViewModel/Dialog 흐름을 기준으로, main 화면 진입 후 한 번 팝업을 조회하는 방식으로 구현한다.
