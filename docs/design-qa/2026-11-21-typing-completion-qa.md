# 필사 완료 판정 QA

## Reference

- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X
- Target frames/nodes: 입력 Light `2929:17920`, Dark `3087:28815`; 결과 일반 완료 Light `3566:2674`, 연속 완료 Light `2988:23962`/Dark `2929:9844`, 미완료 Light `2988:24015`/Dark `2929:9884`.
- Full-frame reference image: `assets/qa-selected-2026-10-28/figma-2929-17920.png`, `figma-3087-28815.png`; 결과 `assets/ios-qa-2026-10-25/figma-2988-24015.png`, `figma-2929-9884.png`. 입력 프레임 360×720pt, 키보드 포함. 2026-11-21 Figma MCP 재추출 해시가 보관된 Light/Dark 기준과 일치한다.
- Runtime target: iPhone 17 Pro, iOS 26.5, 402×874pt, Light/Dark 입력 상태. 한글 조합 저장은 `UITextView` 단위 재현.
- Runtime full-frame capture: `assets/2026-11-21-typing-completion/runtime-light-full.png`, `runtime-dark-full.png` (1206×2622px, 3x).
- Crop boundaries: 두 기준과 실행 캡처 모두 전체 프레임. 실행 이미지는 비교 HTML에서 높이 720px로 축소해 나란히 표시.
- Comparison method: [전체 프레임 나란히 보기](assets/2026-11-21-typing-completion/comparison.html). 화면 크기·문장 fixture·키보드 형태가 달라 픽셀 합격 판정은 불가.

## Component inventory

| Component | Figma node | Target state | Final result |
|---|---|---|---|
| 입력 본문 | `2929:17920` / `3087:28815` | 한글 조합 중 입력 | 입력 동기화 테스트 통과, 전체 시각 Blocked |
| 저장 버튼 | 같은 입력 프레임 | 조합 중 저장 | 기존 화면 UI 테스트 통과, 실서버 미검증 |
| 미완료 결과 팝업 | `2988:24015` / `2929:9884` | 서버 미완료 응답 | 누락 레코드 오판 수정, 전체 시각 Blocked |

## Validation rounds

### Round 1

| Scope | Difference | Fix | Result |
|---|---|---|---|
| `UITextView` 조합 입력 → TCA 저장 상태 | `markedTextRange`가 있을 때 표시용 `composingWrite`만 갱신하고 저장용 `write`를 갱신하지 않았다. 마지막 한글 글자가 화면에 보여도 POST 요청에는 빠질 수 있다. | 같은 `textView.text`를 `write`에도 반영. | 수정 전 재현 테스트 실패: 저장값 `""` ≠ 표시값 `"가"`. 수정 후 통과. |
| POST 성공 → 월간 완료 조회 | 대상 `dailyQuoteSeq` 기록이 없으면 `nil == true`가 `false`가 되어 미완료 팝업을 띄웠다. 기록 부재는 미완료의 증거가 아니다. | 대상 기록을 반드시 찾고, 없으면 기존 공통 오류 경로로 전환. 실제 `completed=false`는 계속 미완료 팝업. | `missingMonthlyRecordDoesNotClaimIncomplete` 수정 전 실패·수정 후 통과. |
| 입력 전체 화면 Light/Dark | Figma 360×720pt와 실행 402×874pt, fixture 문장 및 시스템 키보드가 다르다. 크기 외에도 기준의 일부 입력 상태와 실행의 빈 입력 상태가 다르다. | 시각 요소 변경 없음. | [나란히 비교](assets/2026-11-21-typing-completion/comparison.html) 보관, 전체 시각 Blocked. |

### Round 2 · Android 저장 API 흐름에 맞춘 날짜별 조회

| Scope | AS-IS | TO-BE | Result |
|---|---|---|---|
| 저장 결과 데이터 | POST 뒤 월별 GET을 호출하고 목록에서 문장 ID를 검색했다. | POST 뒤 저장 대상 날짜의 `GET /api/v2/member-quotes/daily?quoteDate=...`를 호출해 `date`, `dailyQuoteSeq`, `completed`를 직접 확인한다. | 날짜별 경로·쿼리·디코딩 테스트 통과. 날짜/ID 불일치와 `completed=nil`은 오류 처리. |
| 저장 결과 분기 | 월간 `completed`와 오늘 날짜, 과거 문장일 때 `isTodayWritten`으로 분기. | 분기 정책은 유지하고 날짜별 `completed`를 사용한다. `completedChanged=false`인 재저장도 완료로 판정할 수 있다. | `TypingFeatureTests` 통과. `saveAndBack`은 완료 조회 생략. |
| 결과 팝업 Light/Dark | 기존 UI 4종. | 같은 UI 4종에 날짜별 조회 fixture를 연결했다. | `TypingResultUITests` Light/Dark 2/2 통과, [전체 화면 8장](assets/2026-11-21-typing-completion/ui-post-daily/manifest.json). Figma 360×720pt 대 실행 402×874pt와 문장 fixture 차이로 전체 시각 수용 Blocked. |

## 기능 검증

- `TypingQuoteBodySectionTests.testMarkedKoreanTextIsAvailableToSaveWhileVisible`: iOS `UITextView.setMarkedText("가")`로 실제 조합 상태를 만들고 저장 바인딩 값을 검사. 수정 전 실패, 수정 후 통과.
- `TypingFeatureTests.missingMonthlyRecordDoesNotClaimIncomplete`: 과거 날짜 문장 POST 성공 후 월간 응답에 대상 기록이 없는 모의 사례에서 미완료 팝업을 금지. 수정 전 실패·수정 후 통과. 실제 `completed=false` 재시도 테스트도 통과. 제보 문장의 날짜는 확인되지 않았다.
- `xcodebuild test -only-testing:FiilsaTests`: 서명된 iPhone 17 Pro iOS 26.5 시뮬레이터에서 최종 163/163 통과. 최초 `CODE_SIGNING_ALLOWED=NO` 실행은 Keychain 접근 오류 `-34018`로 세션 보관 테스트 3건 실패했고, 서명 활성 상태에서 같은 테스트 5/5 및 최종 전체 163/163 통과.
- `TypingLayoutUITests.testPromptAndSaveRemainAccessibleWithKeyboard`: Light/Dark, 보통·긴 문장 fixture의 키보드·저장 버튼 표시 1/1 통과. 실행 캡처는 위 경로에 보관.
- 실제 회원 계정의 제보 당시 입력과 서버 `completed` 응답은 확보하지 못했다. 따라서 제보 사례의 원인이 이 조합 상태였다고 확정할 수 없다.
- 연결된 iPhone 15 Pro 실서버 별도 검증: 오늘 문장 첫 저장은 `completedChanged=true`, 같은 입력 재저장은 `false`였고 두 번 모두 날짜별 `completed=true`. [민감 정보 제외 결과](assets/2026-11-21-typing-completion/live-api-result.json). 원래 제보 당시 응답과 구분한다.
- 날짜별 조회 수정 후 iPhone 17 Pro · iOS 26.5 시뮬레이터 전체 단위 테스트 **164/164 통과**. 저장 결과 UI 테스트 Light/Dark **2/2 통과**, 총 8개 팝업 화면 캡처 보관.
- UI 테스트 실행 중 시뮬레이터 화면 녹화: [Light 40초](assets/2026-11-21-typing-completion/videos/typing-results-light-demo.mov), [Dark 40초](assets/2026-11-21-typing-completion/videos/typing-results-dark-demo.mov). 각 영상에서 완료·연속 완료·이어서 필사 안내·미완료 팝업을 프레임 OCR로 확인했다. 이 영상은 UI fixture 결과이며 실서버 응답 영상은 아니다.
- `TypingResultUITests.testKoreanTypingThenSave` **1/1 통과**: 화면에서 한글 문장 전체를 입력하고 `UITextView` 값을 확인. 저장 테스트 의존성이 받은 `typingKorQuote`가 같은 문장일 때만 성공하도록 검증. [입력 → 저장 → 완료 팝업 17초 영상](assets/2026-11-21-typing-completion/videos/typing-korean-input-and-save.mov). 시뮬레이터 UI fixture를 사용했으며 실서버 저장 영상은 아니다.

## 배포 전 재검증 · 2026-11-21

- iPhone 17 Pro · iOS 26.5, Xcode 기본 서명: `xcodebuild test -only-testing:FiilsaTests` **164/164 통과**, 실패 0·건너뜀 0. 결과 번들 `/private/tmp/fillsa-prerelease-20261121-unit.xcresult`의 `xcresulttool get test-results summary`로 확인.
- 로그인·홈·달력·알림·My Page·공유·필사 주요 화면 UI 테스트: **15/15 통과**, 실패 0·건너뜀 0. 이전 배포 전 표적 14건에 한글 입력 후 저장 1건을 추가했다. 결과 번들 `/private/tmp/fillsa-prerelease-20261121-ui.xcresult`로 확인.
- `Release` 시뮬레이터 빌드 및 generic iOS 기기 빌드: 둘 다 `xcodebuild ... CODE_SIGNING_ALLOWED=NO build` 종료 코드 0. 빌드 로그는 각각 `/private/tmp/fillsa-prerelease-20261121-release-sim.log`, `/private/tmp/fillsa-prerelease-20261121-release-device.log`.
- 전체 `FiilsaUITests`: **84/86 통과, 2/86 실패**. `HomeUITests.testStreakTooltipArrowIsAnchoredToStatusButton`는 실제 `97.0pt` 대 기대 `105.333pt`(허용 ±1pt), `MyPageUITests.test_themeDialogShowsSelectsAndConfirms`는 실제 높이 `238.333pt` 대 기대 `237pt`(허용 ±1pt). 두 테스트만 단독 재실행해도 **0/2 통과**, 같은 좌표 오차가 반복됐다. 전체 결과 번들 `/private/tmp/fillsa-prerelease-20261121-all-ui.xcresult`, 재실행 결과 번들 `/private/tmp/fillsa-prerelease-20261121-ui-failures-rerun.xcresult`.
- **배포 전 테스트 최종 판정: Fail.** 필사 표적 테스트는 통과했으나 전체 UI 회귀 2건이 남아 있다. 이 두 화면은 이번 필사 변경 범위 밖이므로 제품 UI·테스트 기대값을 임의로 바꾸지 않았다. 기기 Release 빌드는 서명 없이 컴파일만 확인했으며 배포 서명·Archive·TestFlight 제출은 검증하지 않았다. 전체 Figma 시각 수용 상태도 앞서 기록한 대로 Blocked다.

## Final assembled-screen result

- Full-frame reference/capture comparison: [Light/Dark 나란히 보기](assets/2026-11-21-typing-completion/comparison.html). 동일 크기·문장·키보드 상태가 아니므로 합격 판정 불가.
- Final runtime capture: `assets/2026-11-21-typing-completion/runtime-light-full.png`, `runtime-dark-full.png`.
- Result: Blocked.
- Remaining differences: 360×720pt 대 402×874pt, 문장/입력 상태 및 키보드 차이. 실제 회원의 제보 사례 실서버 재현 미완료.
- 수정 후 결과 화면: [UI 테스트 캡처 목록](assets/2026-11-21-typing-completion/ui-post-daily/manifest.json), 예: [미완료 Light 전체 화면](assets/2026-11-21-typing-completion/ui-post-daily/F6E42593-B693-4095-8C2F-F502B28194D5.png). 새 UI 요소는 없고 조회 데이터 경로만 변경했다. 동일 프레임·동일 문장 기준의 최종 Figma 수용은 여전히 Blocked.
