# 8번 · 로그인 Google·로고·약관·안내 정렬 독립 QA

## Reference·Notion 원문

- Notion [로그인 > 구글 계정으로 시작하기 누락](https://app.notion.com/p/3ffe639fc7a480b0b19cf56f597ddba9), `3ffe639f-c7a4-80b0-b19c-f56f597ddba9`. 상태 In progress, iOS/기능/높음, 마지막 수정 2026-10-31 07:00 UTC. 본문: “구글 계정으로 시작하기’ 누락됨”, “Fillsa 로고 이미지 ‘TO-BE’ 이미지로 변경필요!”, “이용약관, 개인정보 처리방침 → 링크 기능 미적용”, URL `https://www.fillsa.com/terms`, `https://www.fillsa.com/privacy`. TO-BE 메모 “비회원으로 시작하기 없는게 맞음!”. [AS-IS 이미지](assets/2026-11-03-login-google-3ffe639f/notion-asis.png)·[TO-BE 이미지](assets/2026-11-03-login-google-3ffe639f/notion-tobe.png). 페이지 내 2026-10-25 원인/구현 기록도 확인했다.
- 댓글 1, 다영 이 2026-10-31 07:00 UTC: “[디자인-iOS]\n’로그인 후, 나만의 필사를 안전하게 저장할 수 있습니다.’ → 해당 부분 중앙정렬 다른 기기에서도 확인 요청드려요!\n제 폰에서는 현재 중앙정렬이 깨지네유 cc. @SooJi ” [첨부](assets/2026-11-03-login-google-3ffe639f/notion-comment.png).
- 댓글 2, SooJi 2026-11-02 06:25 UTC: “@SooJi 확인해보았는데, 저도 다영님이 남겨주신 QA 캡쳐본 처럼 나타나고 있습니다!” 2026-11-03 12:18 UTC 페이지·댓글 2건 재조회. Notion 변경 없음.
- 2026-11-02 [정렬 계획](../screens/2026-11-02-login-caption-3ffe639f-plan.md)·[QA](2026-11-02-login-caption-3ffe639f-qa.md)의 수정은 현재 stage에 병합된 시작 기준이다. 이번 8번은 그 수정을 다시 한 것으로 기록하지 않는다. 시작 HEAD `be3d680`, 1~7번 변경은 별도. 이번 [계획 Markdown](../screens/2026-11-03-login-google-3ffe639f-plan.md)·[HTML](../screens/2026-11-03-login-google-3ffe639f-plan.html).

## Figma·조립 화면

- Figma 파일 https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. Light 전체 `2438:4854` [PNG](assets/2026-11-03-login-google-3ffe639f/figma-light-2438-4854.png), Dark 전체 `2438:6471` [PNG](assets/2026-11-03-login-google-3ffe639f/figma-dark-2438-6471.png), 각 360×720. 로고 `2438:4899`/`2438:6516`, Google 버튼 `2438:4865`/`2812:1508`, 약관 `2438:4898`/`2438:6515`, 안내 문구 `2438:4857`/`2438:6474` (320pt 영역, Regular 16pt/24pt, 중앙).
- 현재 stage iPhone 17e iOS 26.4.1 390×844pt fixture [Light 전체](assets/2026-11-03-login-google-3ffe639f/runtime-light-current.png)·[Dark 전체](assets/2026-11-03-login-google-3ffe639f/runtime-dark-current.png), XCTest [manifest](assets/2026-11-03-login-google-3ffe639f/xctest/manifest.json). 원본 1170×2532px, crop 없음.
- Notion 제보/댓글 이미지를 AS-IS, 현재 stage 실행을 TO-BE 후보로 구분한다. 이번 8번에서 production 변경은 없어 새 전후 빌드를 가장하지 않는다. Figma에는 비회원 버튼이 있지만 회원 전용 정책/Notion TO-BE 메모에 따라 앱에는 없다.

## 컴포넌트·기능 조사

| 항목 | 현재 stage 확인 | 제한 |
|---|---|---|
| Fillsa 로고 | Light/Dark 원본 자산이 실행에 보임 | Figma 전체 픽셀 일치는 기기 크기 차이로 미판정 |
| Apple/Kakao/Google | UI에서 세 버튼 존재, 순서 Apple→Kakao→Google. Google TCA action/effect에서 `SocialAuthClient`와 서버 로그인 사용 | 실제 Google 계정 SDK 창·서버 응답 미검증 |
| 약관 2개 | XCTest 접근성 `Link` 존재, `LoginAgreementText`의 실제 URL은 `/terms/`, `/privacy/` | 이번 실행에서 실제 링크 탭/브라우저 도달은 미검증 |
| 안내 문구 | Light/Dark 17e 현재 캡처에서 1줄 수평 중앙. `.frame(maxWidth:.infinity, alignment:.center)`는 이전 병합 변경 | 제보 실기기와 같은 모델 미확인. 375pt 2줄/440pt 1줄은 11-02 기록을 인용하며 이번 재실행 아님 |

## Validation rounds·최종 판정

- Round 1, 현재 stage: `xcodebuild` `/tmp/Fiilsa-QA8.xcresult`, `LoginDarkModeUITests` 3건(두 테마/세 공급자·로고·링크 존재, Kakao 미설치 대화상자)과 `LoginFeatureTests` Google 성공·취소 2건, 총 5건 통과·0 실패. 모의 Google 성공은 provider `GOOGLE` 사용자 → backend 로그인 → 홈 delegate를, 취소는 로그인 화면 유지/메시지 없음을 확인한다. 실계정 OAuth를 테스트한 결과로 확대하지 않는다.
- 하위 로고·버튼·문구는 현재 fixture 부분 통과. 2026-11-02 병합 수정의 현 stage 회귀는 발견하지 못했다. 1차에서 종료, production 변경 없음. `git diff --check` 통과.
- 조립 화면은 Figma 360×720과 실행 390×844, Figma 비회원 버튼과 회원 전용 정책, 시스템 바/줄바꿈 차이로 **Blocked**. 실제 Google 계정 OAuth·서버 로그인 및 이번 회차 실제 약관 링크 탭은 미검증. Notion 상태 변경 없음.

## 2026-11-03 후속 재검증

- 현재 `stage` 병합본에서 `LoginDarkModeUITests` 4건과 `LoginFeatureTests` 6건이 **10/10 통과**했다(`/tmp/Fiilsa-Reverify-08.xcresult`, [요약](assets/2026-11-03-nine-reverification/issue-08/summary.json)). UI는 Light/Dark 로고, Apple→Kakao→Google 순서, 비회원 버튼 부재, Kakao 미설치 안내와 문구의 수평 중심 오차 1pt 이내를 확인했다. [Light](assets/2026-11-03-nine-reverification/issue-08/xctest/A0D97E32-A1E7-4761-B283-AD66A3C3EEFA.png)·[Dark](assets/2026-11-03-nine-reverification/issue-08/xctest/BD66F7BF-869B-4003-B735-93A01FB48A91.png) 전체 캡처를 보존했다.
- 앞선 회차의 “약관 링크 실제 탭 미검증”을 해소했다. 두 링크를 각각 눌러 Safari 전면 전환과 실제 `서비스 이용약관`/`개인정보 처리방침` 문서 제목 노출을 확인했다(`/tmp/Fiilsa-Reverify-08-links-final.xcresult`, [요약](assets/2026-11-03-nine-reverification/issue-08/links-final-summary.json), [약관](assets/2026-11-03-nine-reverification/issue-08/safari-final/15807A68-72AB-4C47-A06A-1E7B0D8D943E.png)·[개인정보](assets/2026-11-03-nine-reverification/issue-08/safari-final/5DE308B1-DE87-4ED9-A2E2-10B8C21D7002.png)). 앱 코드의 목적지는 `https://www.fillsa.com/terms/`와 `/privacy/`다.
- Google 성공·취소는 가짜 SocialAuthClient/backend 응답에서만 확인했다. 실제 계정 SDK·서버 왕복, 제보 실기기와 같은 모델의 줄바꿈, Figma 전체 360×720 일치는 미검증/Blocked다. 이번 재검증의 production 변경은 없다.

## 2026-11-06 · 11월 4일 재제보 확인

- Notion 페이지·댓글을 2026-11-06 13:22 UTC 재조회했다. 추가 댓글 2건(SooJi, 2026-11-04 13:34 UTC “아직 iOS 중앙정렬이 깨지고 있습니다”; 14:06 UTC “Android도 중앙정렬이 깨지고 있습니다”)을 확인했다. 기존 두 댓글과 합쳐 페이지 댓글 4건, `has_more=false`. iOS 조사 기준은 Figma Light `2438:4854` / Dark `2438:6471`, 문구 `2438:4857` / `2438:6474`다. Android 화면은 iOS 판단에 쓰지 않았다.
- 현재 HEAD `c11ac42`의 `LoginView` 문구는 `.multilineTextAlignment(.center)`와 `.frame(maxWidth: .infinity, alignment: .center)`를 갖는다. 11월 2일 승인된 정렬 수정이 소스에 남아 있어 새 코드 수정은 하지 않았다.
- iPhone 17e / iOS 26.4.1: `LoginDarkModeUITests` Light/Dark 2건이 통과했고 문구 접근성 프레임의 수평 중심이 앱 프레임 중심에서 1pt 이내였다. Home 별도 테스트를 포함한 [3/3 결과](assets/2026-11-06-recheck-17e/manifest.json)의 로그인 [Light 전체](assets/2026-11-06-recheck-17e/E485C62C-A638-45A0-BDBB-C440AE69531A.png)·[Dark 전체](assets/2026-11-06-recheck-17e/DA5CD954-EDED-49F7-9687-C81417E6E142.png)를 보존했다. 실행 결과 `/tmp/Fiilsa-QA-20261106-recheck-17e.xcresult`.
- iPhone SE 3세대 / iOS 26.4.1: 같은 Light/Dark 2건 [2/2 통과](assets/2026-11-06-recheck-compact/manifest.json). 두 줄 안내 문구가 가운데에 배치된 [Light 전체](assets/2026-11-06-recheck-compact/BFDDA7F3-FCBD-4708-90DD-3C6E220BB1FC.png)·[Dark 전체](assets/2026-11-06-recheck-compact/2C53266C-8BCE-4343-BFEB-F78787BAC0DC.png)를 직접 확인했다. 실행 결과 `/tmp/Fiilsa-QA-20261106-recheck-compact.xcresult`.
- 현재 소스·두 시뮬레이터에서 재제보 증상은 재현되지 않았다. 제보 당시 실기기 모델·TestFlight 빌드 번호가 없어 배포본이 같은 소스인지, 해당 기기에서 여전히 문제가 있는지 판정할 수 없다. Figma 전체 프레임 360×720과 런타임 크기·비회원 정책 차이로 조립 화면 최종 수용도 기존처럼 `Blocked`다. Notion은 변경하지 않았다.
