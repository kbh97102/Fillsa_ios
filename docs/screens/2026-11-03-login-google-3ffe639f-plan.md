# 8번 · 로그인 Google·로고·약관·안내 중앙 정렬 · 계획 v1

## 출처·승인

- Notion [로그인 > 구글 계정으로 시작하기 누락](https://app.notion.com/p/3ffe639fc7a480b0b19cf56f597ddba9), ID `3ffe639f-c7a4-80b0-b19c-f56f597ddba9`, 상태 In progress, 기능·iOS·높음. 본문은 Google 버튼·로고·약관 URL의 원래 누락을 제보하고 2026-10-31/11-02 댓글은 안내문 가로 중심을 다시 지적한다.
- 사용자 “나머지도 순차적으로 바로 진행해줘 한번에 보고서 받아볼게”에 따라 이 계획을 먼저 보여주고 8번의 재확인·검증을 진행했다. 기존 [안내 정렬 v1](2026-11-02-login-caption-3ffe639f-plan.md)은 승인·stage 병합 완료됐으므로 같은 수정을 다시 성과로 기록하지 않는다. 시작 HEAD `be3d680`, 1~7번 미커밋 변경 보존. 결과: 현 stage 제보 증상 미재현, production 변경 없음, 실계정 OAuth/전체 Figma 수용 Blocked. Notion 상태 변경 없음.

## Figma·현재 설계

- [Figma 파일](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X), Light 전체 [`2438:4854`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2438-4854), Dark 전체 [`2438:6471`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2438-6471), 360×720. 문구 `2438:4857`/`2438:6474`: Pretendard Regular 16pt/24pt, 좌우 20pt의 320pt 영역에서 중앙 정렬. 로고 `2438:4899`/`2438:6516`, Google `2438:4865`/`2812:1508`, 약관 `2438:4898`/`2438:6515`. 기존 회원 전용 정책으로 비회원 버튼은 제외한다.
- 현재 LoginView에 Apple/Kakao/Google 버튼, Figma 로고, `.frame(maxWidth:.infinity, alignment:.center)` 안내문이 있다. `LoginAgreementText`는 이용약관 `https://www.fillsa.com/terms/`, 개인정보 `https://www.fillsa.com/privacy/`에 실제 링크를 설정한다. Google은 `LoginFeature`의 TCA action/effect에서 SocialAuthClient를 거쳐 기존 서버 로그인 경로에 연결된다. 코드는 존재하지만 이번 빌드의 런타임 검증 전에는 완료로 표시하지 않는다.
- 제보 첨부와 과거 `stage` 수정 전 화면을 AS-IS로, 이번 `stage` 실행 화면을 현 TO-BE 후보로 구분한다. 원래 제보 실기기와 같은 환경은 확보되지 않았다. Android UI는 기준에 쓰지 않는다.

## 해결 설계·순서

1. Notion 원문·체크 상태·댓글 2건/첨부와 Figma 전체·문구·버튼·로고 기준을 보존한다. [로그인 화면 계획](1_login.md)에 이번 QA 링크와 상태를 추가한다.
2. iPhone 17e Light/Dark 로그인 전체 화면을 캡처하고 문구의 수평 중심, 버튼 순서/표시, 로고·약관 링크 접근성을 Figma 하위 컴포넌트부터 대조한다. 앞선 SE/Pro Max 결과는 이전 수정의 증거로만 인용한다.
3. `LoginDarkModeUITests` 및 Google `LoginFeatureTests` 성공·취소를 재실행한다. 실계정 Google OAuth, 서버 로그인 성공·취소·실패/재실행은 현재 계정·서버 접근 조건이 없다면 미검증으로 명시한다.
4. 현재 stage에서 결함이 재현될 때만 Login Presentation/TCA/인증 연결의 원인 범위를 최소 수정한다. 원래 정렬 수정이 이미 반영되어 있으면 중복 변경하지 않는다. 전체 Figma 비교는 최대 5차다.
5. 보고 직전 Notion 재조회 후 독립 QA Markdown·AS-IS/TO-BE HTML을 작성한다. Figma 360×720과 Simulator 390×844 및 비회원 버튼 정책 차이는 전체 화면 Blocked로 분리한다.

SwiftUI View는 Compose 화면처럼 상태를 보여주고, TCA reducer/effect는 Android MVI ViewModel의 이벤트 처리에 해당한다. 실제 Google SDK 창을 여는 통합 검증은 모의 `SocialAuthClient` 단위 테스트보다 넓은 범위이며 별도 기록한다.
