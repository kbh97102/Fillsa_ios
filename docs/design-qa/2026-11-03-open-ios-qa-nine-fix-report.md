# 2026-11-03 · iOS Notion QA 9건 순차 처리 종합 보고

## 범위·실행 환경

- 원본 [9건 조사 보고서](2026-11-03-open-ios-qa-nine-report.html)와 각 Notion 페이지·댓글을 이슈별로 확인했다. `stage` 시작 HEAD `be3d680`의 기존 병합 수정을 기준으로 1→9번 순서로 별도 계획 Markdown·HTML, QA Markdown, AS-IS/TO-BE HTML을 만들었다. 보고서 작성 당시 Notion은 변경하지 않았다. 후속 사용자 요청으로 1~5번을 `Not started`에서 `In progress`로 옮겼고 6~9번은 이미 `In progress`였으며, 9건 모두 다시 조회해 상태를 확인했다. 본문·댓글은 수정하지 않았다.
- `AGENTS.md`와 `docs/ui-redesign-workflow.md`를 따랐다. UI 기준은 Figma 파일 `VdFocqyqTgevMVCQxwAQ2X`의 각 대상 프레임이며 Android 화면·코드·자산은 iOS UI 판단에 사용하지 않았다.
- Computer Use로 Xcode와 Simulator 접근을 실제 시도했으나 Xcode는 “Computer Use was not approved to use Xcode”, Simulator도 승인 실패/창 미표시 상태라 GUI 제어가 불가능했다. 채팅 답변을 권한 승인으로 간주하지 않았다. 허용된 `xcodebuild`, `xcrun simctl`, XCTest 및 Figma·Notion 커넥터로 검증했다. 주 시뮬레이터는 iPhone 17e, iOS 26.4.1, 390×844pt다.
- Figma 전체 프레임은 360pt 폭, 일부 720/816/821pt 높이, 완료 Calendar는 1101pt 긴 화면이다. UI 대상 1·3~9번은 데이터·상태·기기 차이가 남아 전체 화면의 최종 Figma 수용을 **Blocked**로 기록했다. 2번은 UI 변경이 없는 기능 이슈이며 실계정 원본 제보 검증을 **Blocked**로 기록했다. 하위 컴포넌트와 기능 테스트의 통과를 이 판정과 구분한다.

## 이슈별 결과

| 순서 | 이슈·계획 | 수정/재확인 | 검증·잔여 | 독립 보고 |
|---|---|---|---|---|
| 1 | My Page 탈퇴 팝업 딤 · [MD](../screens/2026-11-03-mypage-resign-40ce639f-plan.md) / [HTML](../screens/2026-11-03-mypage-resign-40ce639f-plan.html) | 사용자 승인 범위인 회원·3탭을 유지하고 팝업을 루트에 올려 하단 탭까지 딤 처리 | Light/Dark 딤 테스트 통과. OS status bar 아이콘, 팝업 높이 별도 테스트 실패, 전체 화면 Blocked | [AS-IS/TO-BE](2026-11-03-mypage-resign-40ce639f-report.html) · [QA](2026-11-03-mypage-resign-40ce639f-qa.md) |
| 2 | 타 기기 탈퇴 계정 로그인 이동 · [MD](../screens/2026-11-03-login-withdrawn-40ce639f-plan.md) / [HTML](../screens/2026-11-03-login-withdrawn-40ce639f-plan.html) | 인증 API의 `404/1002/Withdrawal user`를 토큰 지문으로 현재 세션에 묶어 로그인 이동 | 모의 응답 30건 통과. 실제 두 기기·서버 재현 Blocked | [AS-IS/TO-BE](2026-11-03-login-withdrawn-40ce639f-report.html) · [QA](2026-11-03-login-withdrawn-40ce639f-qa.md) |
| 3 | My Page 아이콘·Light 로고 · [MD](../screens/2026-11-03-mypage-icons-40ce639f-plan.md) / [HTML](../screens/2026-11-03-mypage-icons-40ce639f-plan.html) | 테마 15pt 표시, Light 로고를 Figma SVG로 교체 | 회원 화면 UI 2건 통과. 전체 화면 Blocked | [AS-IS/TO-BE](2026-11-03-mypage-icons-40ce639f-report.html) · [QA](2026-11-03-mypage-icons-40ce639f-qa.md) |
| 4 | Home 한영 전환 터치 · [MD](../screens/2026-11-03-home-locale-40ce639f-plan.md) / [HTML](../screens/2026-11-03-home-locale-40ce639f-plan.html) | 스위치의 투명 터치 영역 확대 | 수정 전 실패 재현, Light/Dark 좌표 테스트 1건 통과. 전체 화면 Blocked | [AS-IS/TO-BE](2026-11-03-home-locale-40ce639f-report.html) · [QA](2026-11-03-home-locale-40ce639f-qa.md) |
| 5 | Calendar 미필사 캐릭터 겹침 · [MD](../screens/2026-11-03-calendar-character-408e639f-plan.md) / [HTML](../screens/2026-11-03-calendar-character-408e639f-plan.html) | 캐릭터를 카드 위에 그리고 카드 터치를 통과 | 겹침 픽셀 Light/Dark 1건 통과. 카드 상단 5pt 터치 미작동, 전체 화면 Blocked | [AS-IS/TO-BE](2026-11-03-calendar-character-408e639f-report.html) · [QA](2026-11-03-calendar-character-408e639f-qa.md) |
| 6 | 필사 작성 안내·복사 · [MD](../screens/2026-11-03-typing-prompt-3ffe639f-plan.md) / [HTML](../screens/2026-11-03-typing-prompt-3ffe639f-plan.html) | 현재 stage의 캐릭터·Bold·Figma 복사 아이콘 재확인, production 변경 없음 | UI 2건과 실제 pasteboard 확인. 한/A 토글 색·전체 화면 Blocked | [AS-IS/TO-BE](2026-11-03-typing-prompt-3ffe639f-report.html) · [QA](2026-11-03-typing-prompt-3ffe639f-qa.md) |
| 7 | 필사 저장 결과 팝업 · [MD](../screens/2026-11-03-typing-result-3ffe639f-plan.md) / [HTML](../screens/2026-11-03-typing-result-3ffe639f-plan.html) | 연속 완료 Light/Dark 1x PNG를 Figma SVG로, 새 일반 완료 Light 캐릭터를 Figma 인사 SVG로 교체 | 수정 전/중/후 UI 2+2+1건 통과. 새 일반 완료 Dark 기준·실서버 저장·전체 화면 Blocked | [AS-IS/TO-BE](2026-11-03-typing-result-3ffe639f-report.html) · [QA](2026-11-03-typing-result-3ffe639f-qa.md) |
| 8 | 로그인 Google·로고·약관·안내 · [MD](../screens/2026-11-03-login-google-3ffe639f-plan.md) / [HTML](../screens/2026-11-03-login-google-3ffe639f-plan.html) | 시작 stage의 병합 수정 회귀 없음, production 변경 없음 | UI 3건·Google 모의 2건 통과. 실 OAuth·약관 실제 탭·전체 화면 Blocked | [AS-IS/TO-BE](2026-11-03-login-google-3ffe639f-report.html) · [QA](2026-11-03-login-google-3ffe639f-qa.md) |
| 9 | Calendar 완료 액션 · [MD](../screens/2026-11-03-calendar-actions-3f4e639f-plan.md) / [HTML](../screens/2026-11-03-calendar-actions-3f4e639f-plan.html) | 현 iOS 동작 재확인, 등록 이미지 UI fixture·검증 추가. production Calendar 변경 없음 | 관련 21건 및 추가 2건 통과, 실제 clipboard 확인. 실서버 좋아요/이미지·전체 화면 Blocked | [AS-IS/TO-BE](2026-11-03-calendar-actions-3f4e639f-report.html) · [QA](2026-11-03-calendar-actions-3f4e639f-qa.md) |

## 수용 판단과 다음 검증 경계

- **수정 반영:** 1·2·3·4·5·7번. **현 stage 재확인:** 6·8·9번. 9번의 테스트 fixture는 제품 UI 동작 변경이 아니다.
- 개별 테스트 통과는 위 표와 독립 QA의 증거 범위에만 적용한다. 실서버 탈퇴/좋아요/이미지, 실제 Google OAuth, 사진 선택, 실기기 제보 모델, 일치하는 Figma 전체 상태는 이번 회차에서 완료 판정하지 않았다.
- `git diff --check`와 보고서 로컬 링크 검사를 수행했다. 상태 전환 후 사용자 요청에 따라 이 변경을 `stage`에 병합한다.
