# 3번 · Apple 로그인 후 My Page 프로필 정보 조사

- Notion 원본: [마이페이지 > 프로필](https://app.notion.com/p/40ee639fc7a480edbe72d76f93a2885f), `40ee639f-c7a4-80ed-be72-d76f93a2885f`. 원문 상태 `In progress`, 우선순위 `높음`, iOS/기능/My page. 마지막 수정 2026-11-06 09:48 UTC.
- 범위: 사용자의 “이건 자료조사만해서 올려줘”에 따라 읽기·조사만 수행. 앱 코드, 서버, Apple 계정, Notion은 변경하지 않았다. 기준 코드 `c11ac42568cc82d24a60bfbd6be2428ba1263870`.
- Notion 재조회: 2026-11-06 13:11 UTC. 본문 4블록·페이지 댓글 1건·댓글 이미지 1개, 추가 페이지 없음. 마지막 수정 시각은 처음 조회와 같았다.
- 결론: **Apple이 이름을 제공하는 시점과 현재 iOS 전달·저장 경로는 확인했다. 제보 계정에서 실제로 값이 비는 최초 지점은 서버 응답/실행 기록 없이 확정할 수 없다.**
- 2026-11-07 재조회: Notion 본문 4블록·댓글 1건·마지막 수정 2026-11-06 09:48 UTC 그대로다. 사용자의 후속 “2번을 뺀 수정 모두” 요청을 반영해 재평가했으나, 실제 Apple 재로그인 요청의 nickname 유무·서버 응답·My Page 표시값이 없어 iOS 코드 원인을 특정하지 못했다. 서버 본문에는 빈 nickname 덮어쓰기 수정이 기록돼 있다. 실제 증거를 받기 전 iOS 데이터 경로를 추측해 수정하면 저장된 이름을 잘못 덮어쓸 수 있어 코드 변경은 보류한다.

## 1. 원본 제보와 후속 설명

- SooJi의 2026-11-04 04:19 UTC 댓글: “\[iOS\] - 마이페이지\n애플계정으로 로그인했을 때, 프로필에 정보가 나오지 않고 있습니다”. [댓글 첨부 Dark 전체 화면](assets/2026-11-06-mypage-profile-40ee639f/notion-comment-attachment.png)은 1170×2532px이다. 노란 표시가 이름 영역을 가려 이미지에서 실제 닉네임을 읽을 수 없다.
- 2026-11-06 수정된 Notion 본문(다영 이)은 아래 원문 4블록이다. 실제 서버 배포와 이 제보 계정의 재로그인 결과는 확인되지 않았다.

  > iOS 같은 경우, 현재 로그인시 프로필 이미지는 받고 있지 않고 nickname 만 전달받고 있습니다.
  >
  > 이 정보는 최초 apple 로그인 시 첫 1회만 제공해주고 있으며, 이후 로그인 시에는 제공하지 않아서 제가 “”(빈값)으로 계속 업데이트 치고 있어서 이부분 수정하였습니다.
  >
  > 해당 테스트를 위해 아래와 같이 기기 설정에서 별도의 apple 로그인 탈퇴가 필요합니다! cc. @SooJi @보훈 강
  >
  > 설정 > 계정 > Apple로 로그인 > 'XC kbhdev Fiilsa' > 삭제
- Notion 본문의 Apple 연결 삭제 절차는 실행하지 않았다. 최초 인증을 다시 시작할 때 계정 승인 상태가 바뀌기 때문이다.

## 2. Apple은 이름을 언제 주나

- Apple 공식 문서에 따르면 사용자가 앱에 **처음 Sign in with Apple을 승인할 때** 이름을 전달한다. 같은 앱에 다시 로그인하거나 다른 기기에서 같은 앱으로 로그인하면 이름을 다시 요청하지 않는다. Apple 연결을 끊고 다시 연결할 때 최초 동의 흐름이 재개될 수 있다. [Apple 인증 안내](https://developer.apple.com/documentation/signinwithapple/authenticating-users-with-sign-in-with-apple), [계정 연결 해제 안내](https://developer.apple.com/documentation/technotes/tn3194-handling-account-deletions-and-revoking-tokens-for-sign-in-with-apple).
- 이름은 identity token에 포함되지 않고 앱이 받은 `fullName`을 저장해 사용해야 한다. 반복 로그인에서 `fullName`이 빈 값인 것은 정상 경로다. [Apple identity token 문서](https://developer.apple.com/documentation/signinwithapple/receiving-a-users-identity-token).
- **Android에서 Google로 먼저 로그인했는지는 Apple의 최초 승인 여부를 결정하지 않는다.** Apple의 승인 대상은 이 앱과 Apple 계정 관계다. 다만 Fillsa 서버에서 두 공급자를 한 회원으로 묶을지는 별도 서버 정책이다.

## 3. 현재 iOS 코드의 값 흐름

| 단계 | 코드 근거 | 확인한 동작 |
|---|---|---|
| Apple 인증 | [`SocialAuthClient.swift`](../../Fiilsa/Core/Dependencies/SocialAuthClient.swift) | `.fullName`과 `.email`을 요청한다. 성공 시 `credential.user`를 `oAuthId`, `credential.fullName`으로 만든 문자열을 nickname, 빈 문자열을 이미지 URL로 둔다. |
| Google 인증 | [`SocialAuthClient.swift`](../../Fiilsa/Core/Dependencies/SocialAuthClient.swift) | Google `userID`, `profile.name`, `profile.imageURL`을 별도의 `GOOGLE` 공급자 값으로 만든다. |
| 서버 요청 | [`AuthUseCasesDependency.swift`](../../Fiilsa/Core/Dependencies/AuthUseCasesDependency.swift), [`AuthRequests.swift`](../../Fiilsa/Domain/Requests/AuthRequests.swift) | `POST /api/v1/auth/login`에 `oAuthProvider`, `oAuthId`, `nickname`, `profileImageUrl`을 보낸다. 요청에는 이메일·다른 공급자의 ID·계정 연동 토큰이 없다. |
| 서버 응답·저장 | [`AuthUseCasesDependency.swift`](../../Fiilsa/Core/Dependencies/AuthUseCasesDependency.swift), [`AuthResponses.swift`](../../Fiilsa/Domain/Responses/AuthResponses.swift) | iOS는 **서버 응답의 `nickname`과 `profileImageUrl`**을 로컬 저장한다. Apple 요청 이름을 화면에 직접 표시하지 않는다. |
| My Page 표시 | [`MyPageFeature.swift`](../../Fiilsa/Presentation/MyPage/MyPageFeature.swift), [`MyPageLoginSection.swift`](../../Fiilsa/Presentation/MyPage/MyPageLoginSection.swift) | 저장된 이름을 읽어 `Text(userName)`으로 그린다. 이미지 URL이 비어 있으면 기본 프로필 아이콘을 그린다. |

이 흐름은 TCA의 로그인 effect가 서버 응답을 저장하고 My Page state가 그 값을 읽는 구조다. Android로 보면 로그인 UseCase가 DataStore에 표시 이름을 저장하고 ViewModel/MVI state가 Compose에 전달하는 흐름과 가깝다. Apple의 프로필 사진이 없는 경우 기본 아이콘이 나오는 것은 현재 코드의 예정된 동작이다.

## 4. Android Google 선로그인 가설

- iOS의 Apple 요청은 `APPLE` + Apple 사용자 ID, Google 요청은 `GOOGLE` + Google 사용자 ID를 보낸다. Apple ID와 Google ID는 서로 다른 공급자의 식별자다. Google은 계정 식별에 안정적인 `sub`를 사용하라고 안내한다. [Google OpenID Connect](https://developers.google.com/identity/openid-connect/openid-connect).
- **추론:** Android에서 Google로 만든 회원과 iOS에서 Apple로 로그인한 회원이 자동으로 같은 회원이 되려면 서버의 명시적 연동 또는 기존 매핑이 필요하다. 현재 iOS 로그인 요청에는 이메일·Google ID·연동 토큰이 없어, 이 요청 내용만으로 두 계정을 연결할 근거는 보이지 않는다. 백엔드 코드/DB 정책이 없어 실제로 별도 계정이 생성됐는지는 알 수 없다.
- 두 로그인에서 서버가 반환한 `memberSeq`가 같은지 비교하면 같은 Fillsa 회원으로 처리됐는지 확인할 수 있다. 서로 다르면 계정 분리가 프로필 데이터 차이의 후보 원인이다. 이 값과 개인 ID는 보고서에 공개하지 않고 같은지 여부만 기록한다.

## 5. 어느 지점의 문제인지 구분하는 방법

| 관측값 | 해석 | 필요한 증거 |
|---|---|---|
| Apple `fullName` 없음, 이전 Apple 승인 이력 있음 | 정상적인 반복 인증 가능성 | Apple 연결 상태, 첫 승인 시각. 계정 연결 삭제는 별도 승인 후에만. |
| Apple 이름 있음 → iOS 요청 nickname 있음 → 서버 응답 nickname 없음 | 서버 응답·회원 저장 경로 후보 | 해당 요청/응답의 빈 값 여부와 서버 로그. 실제 이름·토큰은 마스킹. |
| Apple 이름 없음 → 빈 요청 → 서버 응답에 기존 nickname 있음 → My Page 빈칸 | iOS 로컬 저장·조회·표시 경로 후보 | 동일 로그인 직후 응답/로컬 값/UI 접근성 값. |
| Android Google과 iOS Apple의 서버 회원 번호가 다름 | 공급자 계정이 분리됐을 가능성 | 백엔드 계정 연결 정책, 두 응답의 회원 동일 여부. |
| 서버 응답도 닉네임 없음, Apple 첫 승인 이름도 없음 | 앱만으로 이름을 복원할 근거 없음 | 서버의 기존 회원정보·Apple 승인 이력·추가 프로필 정책. |

## 6. 현재 판정과 다음에 필요한 자료

- **확인:** Apple 이름의 최초 승인 제공, iOS의 이름 요청·서버 응답 저장·My Page 표시 경로, Apple 이미지 URL이 빈 값으로 전달되는 코드. Notion에는 서버 빈 이름 덮어쓰기 수정 기록이 있다.
- **미확인:** 제보 계정의 Apple 첫 승인 이력, 같은 계정의 Google/Apple 서버 회원 동일 여부, 수정 서버 배포 여부, 실제 로그인 요청/응답의 nickname, 현재 런타임 My Page 표시값. 이 자료 없이 “서버 문제” 또는 “앱 문제”로 단정하지 않는다.
- 다음 확인은 개인 값을 남기지 않는 시험 계정으로 Apple 로그인 1회와 재로그인 각각에서 `fullName` 유무, 요청·응답 nickname 유무, 응답 회원 동일 여부, My Page 표시 유무를 한 줄씩 기록하는 것이다. 현재 조사 범위에서는 이 계정 작업을 실행하지 않았다.
- Google iOS 공식 문서는 백엔드 신원 확인에 프로필 정보나 `userID` 대신 검증 가능한 ID token을 권장한다. 현재 코드의 raw ID 전달은 별도 인증 설계 검토 대상이며 이번 프로필 표시 원인으로 입증된 것은 아니다. [Google iOS 프로필 문서](https://developers.google.com/identity/sign-in/ios/people).
