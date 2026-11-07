# [온보딩/로그인 페이지] `1.login`

## 2026-11-03 · Google·로고·약관·안내 후속 QA · 8번

- Figma 파일 https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X, Light 전체 `2438:4854`/Dark `2438:6471` (각 360×720). 하위 로고 `2438:4899`/`2438:6516`, Google 버튼 `2438:4865`/`2812:1508`, 약관 `2438:4898`/`2438:6515`, 안내 문구 `2438:4857`/`2438:6474` (Pretendard Regular 16pt/24pt, 좌우 20pt 안 320pt 중앙). [8번 계획](2026-11-03-login-google-3ffe639f-plan.md)·[독립 QA](../design-qa/2026-11-03-login-google-3ffe639f-qa.md).
- 대상 상태: 회원 전용 첫 로그인/재로그인, Light/Dark, Google 성공·취소, 약관 링크. 기존 정렬 수정은 2026-11-02에 병합된 기준선으로 취급한다. 원문 AS-IS/TO-BE·댓글 첨부와 이번 stage 전체 실행 캡처를 분리해 확인한다. 비회원 버튼은 기존 사용자 정책상 제외한다.
- [8번 결과](../design-qa/2026-11-03-login-google-3ffe639f-qa.md): iPhone 17e 현 stage UI 3건·Google 성공/취소 모의 단위 2건 통과, Light/Dark 전체 캡처에서 세 버튼·로고·안내문 수평 중심 확인. 약관 링크는 접근성 요소와 코드 URL을 확인했고 실제 Safari 목적지 탭은 이번 실행에서 미검증. 실계정 Google OAuth·서버 로그인, Figma 전체 프레임은 Blocked. production 변경 없음.

## 2026-11-03 · 탈퇴된 계정의 로그인 화면 이동 QA · 2번

- [Notion 원문](https://app.notion.com/p/40ce639fc7a4808295c5e5d7a2fffaf2): 타 기기 탈퇴 뒤 iOS 회원 세션이 로그인 화면으로 이동하지 않는 기능 제보.
- 화면 이동 목적지 Figma 기준: [Light 2438:4854](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2438-4854), [Dark 2438:6471](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2438-6471), 각 360×720. [전체 기준 Light](../design-qa/assets/qa-login-caption-3ffe639f-20261102/figma-login-light.png)·[Dark](../design-qa/assets/qa-login-caption-3ffe639f-20261102/figma-login-dark.png). UI 요소·상태 추가 없음.
- 컴포넌트: 기존 로그인 화면 진입 경로만 대상. 인증 API 응답 → 앱 루트 세션 이벤트 → 로그인 화면. 표시 데이터는 기존 로그인 화면 그대로이며, 일반 404·네트워크 오류와 새 로그인 세션을 보호한다.
- 계획 [Markdown](2026-11-03-login-withdrawn-40ce639f-plan.md) · [HTML](2026-11-03-login-withdrawn-40ce639f-plan.html), [독립 QA 기록](../design-qa/2026-11-03-login-withdrawn-40ce639f-qa.md). 모의 404/1002 응답은 수정 전 이벤트 없음 → 수정 후 이벤트·로그인 이동으로 검증했다. 실계정 2기기 원본 제보 검증은 Blocked.

## 2026-11-02 로그인 안내 문구 정렬 QA · 계획 v1

- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2438-4854
- 대상 전체 프레임: Light `2438:4854` / Dark `2438:6471`, 각 360×720pt. 루트 배경과 status bar, 하단 영역을 포함한 기준 이미지: [Light](../design-qa/assets/qa-login-caption-3ffe639f-20261102/figma-login-light.png) / [Dark](../design-qa/assets/qa-login-caption-3ffe639f-20261102/figma-login-dark.png).
- 대상 컴포넌트: 로그인 안내 문구 Light `2438:4857` / Dark `2438:6474`. Figma에서는 화면 좌우 20pt 안쪽의 320pt 너비, 16pt Pretendard Regular, 24pt 줄 높이, 가운데 정렬이다.
- 대상 상태: 첫 진입/재로그인에서 Light/Dark 및 기기 너비에 따른 1줄·2줄 문구. 변경 범위는 안내 문구의 수평 정렬이다. 현재 Figma의 비회원 버튼과 기존 회원 전용 정책의 차이는 이번 이슈 범위 밖의 기존 기록이다.
- 컴포넌트 검증 상태: 문구 중앙 정렬은 Light/Dark iPhone SE 3세대(2줄)·17e·17 Pro Max(1줄) 캡처에서 부분 통과. Figma 360×720pt와 실행 기기 크기 및 기존 비회원 버튼 차이 때문에 조립 화면 최종 수용은 Blocked다. [QA 기록](../design-qa/2026-11-02-login-caption-3ffe639f-qa.md).
- [이슈별 Markdown 계획 v1](2026-11-02-login-caption-3ffe639f-plan.md) · [HTML 계획 v1](2026-11-02-login-caption-3ffe639f-plan.html).

| 컴포넌트 | Figma 노드 | 책임 | 조립 위치 | 검증 상태 |
|---|---|---|---|---|
| 안내 문구 | Light `2438:4857`, Dark `2438:6474` | 1줄·2줄 문구와 가운데 정렬 | `LoginView`의 로고와 Apple 버튼 사이 | 부분 통과: 375pt 2줄·390/440pt 1줄 가운데 정렬 |
| 전체 로그인 | Light `2438:4854`, Dark `2438:6471` | 배경, 로고, 안내 문구, 버튼, 약관을 포함한 전체 프레임 | 앱 로그인 진입점 | Blocked: 프레임 크기·기존 버튼 차이 |

온보딩 로그인(첫 진입)과 이후 재로그인 화면 두 가지로 구분된다.

카카오 버튼은 Android와 동일하게 카카오톡 앱 로그인을 시작한다. 카카오톡이 설치되지 않은 기기에서는 `카카오톡 설치 후 이용해주세요.` 안내 다이얼로그를 표시하고, 카카오계정 브라우저 로그인으로 대체하지 않는다.

## iOS 회원 전용 진입과 로그아웃 — 1차 구현 완료 (2026-10-09)

- 수정 순서와 테스트: [회원 전용 시작 및 로그아웃 구현 계획](1_login_member_only_implementation_plan.md)
- 실행 결과와 캡처: [회원 전용 시작 및 로그아웃 QA](1_login_member_only_qa_2026-10-09.md)
- 이번 화면 이동 변경은 2026-10-09 사용자 요청에 따라 Figma 대조 없이 진행한다.
- iOS는 로그인한 회원만 Home에 진입한다. 스플래시에서 **첫 실행 여부와 로그인 여부를 모두 확인**하고, 결과별 이동은 [랜딩/스플래시 계획](0_onboarding.md)에 따른다.
- My Page에서 로그아웃하면 로컬 세션 정리 후 **항상 로그인 화면으로 이동**한다. My Page를 비회원 상태로 다시 보여주지 않는다.
- 로그아웃 완료는 `MyPageFeature`가 상위 `AppFeature`에 전달하고, `AppFeature`가 로그인 화면 전환과 회원 화면 상태 정리를 담당한다. 이는 Android의 ViewModel/MVI 이벤트를 상위 내비게이션에서 처리하는 방식에 해당한다.
- 로그아웃 요청을 UserDefaults에 먼저 기록하고 Keychain 토큰을 정리한다. 토큰 삭제가 실패해도 남은 토큰만으로 Home에 진입할 수 없으며, 정상 로그인 후 차단 표시를 해제한다.
- 수용 조건: 로그아웃 직후 로그인 화면 표시, 로그아웃 후 앱 재시작 시 로그인 화면 표시, 로그인된 상태로 재시작 시 Home 표시, 첫 실행에서 미로그인 상태일 때 로그인 화면 표시.
- 스플래시 분기, 로그아웃 후 이동, 재시작 시 세션 판정은 구현됐다. 로그아웃 버튼 행 전체를 탭할 수 있도록 터치 영역도 지정했다.
- 로그인 화면의 닫기 동작, 세션 만료, 회원 탈퇴, 남아 있는 비회원 전용 경로가 회원 전용 원칙과 충돌하는지 후속 검토한다. 해당 동작의 변경 범위는 별도로 정한다.

### 2차 회원 전용 전환 — 구현 (2026-10-11)

- 상세 순서: [화면 진입·세션 종료 계획](1_login_member_only_followup_implementation_plan.md), [비회원 코드 정리 계획](1_login_guest_cleanup_implementation_plan.md). 검증 결과: [회원 전용 QA](../design-qa/2026-10-11-member-only-qa.md).
- 스플래시에서 미로그인으로 판정된 뒤에는 로그인 성공 전까지 Home, 온보딩 가이드, 회원 화면으로 이동하지 않는다. 현재 로그인 화면에서 표시하지 않는 X의 액션과 비회원 시작 액션도 제거한다.
- 세션 만료와 회원 탈퇴 완료는 수동 로그아웃과 동일하게 로그인 화면으로 이동하고 이전 회원 화면 상태를 정리한다. 서버 탈퇴 실패·사용자 취소는 기존 회원 화면에 남는다.
- 예전 버전에서 기기에 저장된 비회원 필사 데이터도 서버에 동기화하지 않는다. 로그인 과정에서 이를 읽거나 자동 삭제하지 않으며, 새 비회원 필사도 생성하지 않는다. 현재 API 계약의 `syncData`는 빈 배열로 전송한다.
- 회원 전용 화면 이동은 2026-10-09의 Figma 없이 진행하라는 사용자 지시를 따른다. 기존 회원 화면의 시각 요소는 변경하지 않았다. 비회원 전용 UI 제거는 회원 fixture UI 테스트로 확인했다.

---

## 온보딩 로그인 (첫 진입)

### 버튼

| 버튼 | 동작 |
|------|------|
| 카카오 간편 로그인 | 카카오톡 SDK 로그인 후 서버 로그인. 카카오톡 미설치 시 `카카오톡 설치 후 이용해주세요.` 안내 다이얼로그 표시 |
| Apple로 시작하기 | Apple 로그인 진행 |

2026-10-09: iOS 로그인 화면의 비회원 시작 버튼은 사용자 요청으로 제거한다. 이번 변경은 버튼 표시만 대상으로 하며 Figma 대조는 사용자 요청에 따라 생략한다.

### 문구

- "로그인 후, 나만의 필사를 안전하게 저장할 수 있습니다."
- "로그인 시, [이용약관](https://home.fillsa.store/7vgjr4m1n5gkk2dwpy86) 및 [개인정보 처리방침](https://home.fillsa.store/3p4kj92yn5qwkm57q1x8)에 동의하는 것으로 간주됩니다."
  - 이용약관 / 개인정보 처리방침 클릭 시 해당 노션 페이지로 이동

---

## 재로그인 화면 (로그인 페이지 진입 시)

### 버튼

| 버튼 | 동작 |
|------|------|
| 카카오 간편 로그인 | 카카오톡 SDK 로그인 후 서버 로그인. 카카오톡 미설치 시 `카카오톡 설치 후 이용해주세요.` 안내 다이얼로그 표시 |
| Apple로 시작하기 | Apple 로그인 진행 |

로그인 화면의 닫기 버튼과 비회원 시작 경로는 회원 전용 전환에서 제거했다.

### 문구

- "로그인 후, 나만의 필사를 안전하게 저장할 수 있습니다."
- "로그인 시, [이용약관](https://home.fillsa.store/7vgjr4m1n5gkk2dwpy86) 및 [개인정보 처리방침](https://home.fillsa.store/3p4kj92yn5qwkm57q1x8)에 동의하는 것으로 간주됩니다."
  - 이용약관 / 개인정보 처리방침 클릭 시 해당 노션 페이지로 이동

---

## 모달

### `modal_login` — 비회원 사진 업로드 접근 시

> "로그인을 통해 사진 업로드 기능을 누려보세요!"

| 버튼 | 동작 |
|------|------|
| 로그인 하러가기 | 로그인 페이지로 이동 |
| 취소 | 모달 닫기 |

---

## API

### 로그인

```
POST /api/v1/auth/login
```

**Request Body: `LoginRequest`**

| 필드 | 타입 | 설명 |
|------|------|------|
| (Firebase/Kakao SDK 토큰 등 소셜 인증 정보) | — | 소셜 로그인 후 서버 인증 |

**Response: `LoginResponse`**

#### Apple 로그인 요청값

- [2026-11-06 My Page 프로필 조사](../design-qa/2026-11-06-mypage-profile-40ee639f-research.md)에서 Apple 최초 승인 시점과 로그인 응답·표시 경로를 확인했다. 실제 계정·서버 재현은 하지 않았다.

- `loginData.userData.oAuthProvider`: `"APPLE"`
- `loginData.userData.oAuthId`: `ASAuthorizationAppleIDCredential.user` (`sub`)
- `loginData.deviceData.osType`: `"IOS"`
- `loginData.userData.nickname`: Apple이 최초 인증에서 제공한 `fullName`으로 만든 표시 이름
- Apple은 이름을 최초 동의 시 한 번만 제공하므로, 재로그인에서 `fullName`이 없으면 빈 nickname을 보내고 서버의 기존 회원정보를 사용한다.
- Apple은 프로필 이미지를 제공하지 않으므로 `profileImageUrl`은 빈 문자열을 보낸다.
- FCM 토큰을 이미 받을 수 있으면 `deviceData.pushToken`, `deviceData.pushAgreed`를 함께 보낸다. 토큰이 아직 없으면 두 필드는 생략하고, 토큰 발급 뒤 별도 푸시 기기 등록 API로 보정한다.

### iOS 전환 결정

- 이전 iOS 결정은 Apple/Kakao만 제공하는 것이었으나, 2026-10-25 QA와 사용자 제공 Figma에 따라 Apple/Kakao/Google로 갱신한다.
- Apple 로그인은 `AuthenticationServices`의 `ASAuthorizationAppleIDProvider`를 사용한다.
- Apple 로그인 결과의 `credential.user`를 서버 로그인 요청의 `oAuthId`로 전달하고, provider 값은 `"APPLE"`을 사용한다.
- Apple 인증 성공 후 카카오와 동일하게 `POST /api/v1/auth/login`을 호출하고, 응답의 access/refresh token과 사용자 정보를 로컬에 저장한다.
- Apple 로그인은 앱의 entitlements와 Apple Developer App ID capability에서 `Sign in with Apple`이 활성화되어야 한다.
- 카카오 로그인은 `KakaoSDKUser`로 카카오톡 앱 인증을 수행한다. 인증 후 카카오 사용자 ID, 닉네임, 프로필 이미지 URL을 provider `"KAKAO"`와 함께 기존 로그인 API에 보낸다.
- 사용자가 카카오 인증을 취소하면 로그인 화면에 남는다. 카카오톡 미설치와 일반 인증 실패는 각각 설치 안내 다이얼로그와 `"로그인에 실패했습니다."` toast로 표시한다.

### 토큰 갱신 (인터셉터 자동 처리)

```
POST /api/v1/auth/refresh
```

**Request Body: `TokenRefreshRequest`**  
**Response: `TokenInfo`**

- 401/403 응답 수신 시 자동 토큰 갱신 후 재시도

## 2026-10-25 iOS QA 수정 기준

- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X
- 사용자 제공 페이지 `2438:3437`, iOS Light `2438:4854`/Dark `2438:6471` (360×720). 로고 `2438:4899`/`2438:6516`, Google 버튼 `2438:4865`/`2812:1508`, 약관 `2438:4898`/`2438:6515`. 컴포넌트: 로고, Apple/Kakao/Google 버튼, 개별 약관 링크. 기존 Google 제외 결정은 이번 QA와 사용자 제공 Figma에 따라 갱신한다. 비회원 시작은 사용자 지시에 따라 계속 제외한다. 대상: Light/Dark 및 인증 성공/실패/취소.
- 기준 이미지/QA: [2026-10-25 QA](../design-qa/2026-10-25-ios-qa.md). 구현·기능 테스트 및 전체 캡처 비교 완료. 컴포넌트 부분 통과, 동일 크기 프레임·폰트 차이로 조립 화면 최종 수용 Blocked.
- 구현 계획: [iOS QA](../superpowers/plans/2026-10-25-ios-qa.md).

### 인증 연결 및 진입 정책

- GoogleSignIn 10.1.0의 공식 인증창을 사용하고 `GoogleService-Info.plist`의 client ID 및 대응 URL scheme을 연결한다. provider `GOOGLE`과 SDK user ID를 기존 로그인 API로 전달한다.
- 약관/개인정보 링크는 `https://www.fillsa.com/terms/`, `https://www.fillsa.com/privacy/`. 전체 문단의 투명 버튼 대신 해당 문자열에만 링크를 부여한다.
- Apple/Kakao/Google 인증 성공 뒤 가이드 완료 기록을 확인한다. 설치 후 처음이면 가이드, 완료/건너뛰기 기록이 있으면 홈. [온보딩 정책](0_onboarding_guide.md).
- Google SDK 구성 참고: https://developers.google.com/identity/sign-in/ios/sign-in, https://github.com/google/GoogleSignIn-iOS/releases/tag/10.1.0 . 실제 계정의 OAuth 및 서버 연동은 별도 실기기 확인 대상.
