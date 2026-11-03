# 2번 · 탈퇴된 계정의 iOS 로그인 이동 QA

- 원문: [Notion 40ce639f-c7a4-8082-95c5-e5d7a2fffaf2](https://app.notion.com/p/40ce639fc7a4808295c5e5d7a2fffaf2), 2026-11-03 조회, 댓글 0건.
- 계획: [Markdown](../screens/2026-11-03-login-withdrawn-40ce639f-plan.md) · [HTML](../screens/2026-11-03-login-withdrawn-40ce639f-plan.html), v1.
- 수정 전 상태: 타 기기 탈퇴 실계정 재현 없음. 모의 보호 API의 `404/1002/Withdrawal user`에 대해 오류는 호출자에게 전달됐지만 세션 소실 이벤트는 없었다. [수정 전 실패 결과](assets/2026-11-03-login-withdrawn-40ce639f/red-tests.json)에서 이벤트 이유·토큰 지문 모두 nil. 기존 401 갱신 테스트는 통과.
- 로그인 UI 기준(화면 이동 목적지, 이번 이슈에 시각 변경 없음): [Light 2438:4854](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2438-4854), [Dark 2438:6471](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2438-6471). 기존 [Light 이미지](assets/qa-login-caption-3ffe639f-20261102/figma-login-light.png)·[Dark 이미지](assets/qa-login-caption-3ffe639f-20261102/figma-login-dark.png).
- 변경: `APIClientFactory.authenticated`의 클라이언트에만 세션 이벤트 콜백을 주입했다. `APIClient`는 실제 HTTP 404와 응답 본문의 `httpStatus 404`, `errorCode 1002`, `message Withdrawal user`, 요청 Bearer 토큰을 모두 확인해 `.withdrawnAccount`와 실패 토큰 지문을 보낸다. `AppFeature`의 기존 지문 비교·로그인 이동을 재사용한다.
- 기능 검증: iPhone 17e / iOS 26.4.1에서 `TokenRefreshTests`·`AppFeatureTests` 30건 통과. [최종 XCTest 요약](assets/2026-11-03-login-withdrawn-40ce639f/final-summary.json), `/tmp/Fiilsa-QA2-final.xcresult`. 탈퇴 오류 이벤트 1회, 일반 404·무인증 오류 이벤트 0회, 기존 401 갱신, 일치 세션 로그인 이동·상태 정리, 이전 응답이 새 세션을 지우지 않음을 확인했다.
- 원본 제보 재현: 실제 서버·두 기기 동일 계정으로의 탈퇴 시험 미실시. 서버의 실제 응답 상태/본문도 미확인.
- 최종 결과: **모의 응답 기능 부분 통과 / 실계정 원본 제보 검증 Blocked**. 빌드·단위 테스트만으로 현장 문제 완료를 선언하지 않는다. Notion 상태 변경 없음.

## 2026-11-03 후속 재검증

- 현재 `stage` 병합본에서 `TokenRefreshTests`와 `AppFeatureTests` **30/30 통과**(`/tmp/Fiilsa-Reverify-02.xcresult`, [요약](assets/2026-11-03-nine-reverification/issue-02/summary.json)). URLProtocol 가짜 응답으로 정확한 `HTTP 404`·본문 `httpStatus 404`·`errorCode 1002`·`Withdrawal user`·Bearer 토큰 조합만 탈퇴 이벤트를 발생시키는지 재확인했다.
- 일반 404, 인증 없는 요청, 401 토큰 갱신은 기존 경로를 유지했다. 현재 토큰 지문과 일치하는 탈퇴 이벤트는 로그인 이동·세션 정리로 이어지고, 지문이 다른 오래된 응답은 새 세션을 지우지 않았다.
- 실제 다른 기기에서 탈퇴 후 동일 계정 iOS 요청과 서버 응답 본문은 이번에도 검증하지 않았다. 따라서 기능 모의 테스트 부분 통과와 현장 재현 Blocked를 구분한다. 이번 재검증의 production 변경은 없다.
