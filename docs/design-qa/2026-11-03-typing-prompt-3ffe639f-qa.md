# 6번 · 필사 작성 캐릭터·안내·복사 독립 QA

## 출처·범위

- Notion: [필사 작성 화면 > 캐릭터 미적용](https://app.notion.com/p/3ffe639fc7a480269f40daf8cf01f20c), `3ffe639f-c7a4-8026-9f40-daf8cf01f20c`. 상태 `In progress`, 낮음/UI/iOS·Android, 마지막 수정 2026-10-29 06:32 UTC. 보고 직전 2026-11-03 12:01 UTC 페이지·댓글 재조회. Notion 변경 없음.
- 본문: AS-IS 2열 중 iOS [원본 HEIC](assets/2026-11-03-typing-prompt-3ffe639f/notion-1.heic)·[보기 PNG](assets/2026-11-03-typing-prompt-3ffe639f/notion-1.png), 다른 본문 이미지 [2](assets/2026-11-03-typing-prompt-3ffe639f/notion-2.png), TO-BE “상단 캐릭터 + ‘오늘의 문장을 따라 써주세요.’” [이미지](assets/2026-11-03-typing-prompt-3ffe639f/notion-3.png). Android 표기는 원문 구성일 뿐 iOS UI 근거가 아니다.
- 2026-10-29 06:27 UTC SooJi 댓글 1건(06:43 수정), [첨부 원본](assets/2026-11-03-typing-prompt-3ffe639f/notion-comment.heic)·[보기 PNG](assets/2026-11-03-typing-prompt-3ffe639f/notion-comment.png): “@보훈 강 보훈님, 캐릭터 이제 잘 나옵니당. 다만, 아래의 내용들이 적용되어 있지 않아 확인 부탁드립니다!\n\n  1. iOS에서 ‘오늘의 문장을 따라 써주세요.’ 텍스트 부분 bold 로 수정이 필요합니당(현재 폰트 regular 적용되어 있음)\n\n  2. iOS에서 필사 작성 화면 > 복사하기 버튼이 작동하지 않으며, 복사하기 버튼에 노란 컬가 들어간 부분이 있어서 디자인과 같이 수정 부탁드립니다.”
- 시작 HEAD `be3d680`, 1~5번 독립 변경이 미커밋. 계획: [Markdown](../screens/2026-11-03-typing-prompt-3ffe639f-plan.md)·[HTML](../screens/2026-11-03-typing-prompt-3ffe639f-plan.html).

## Figma 기준과 현재 실행

- Figma 파일: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. Light 전체 `2929:17920` 360×720 [PNG](assets/2026-11-03-typing-prompt-3ffe639f/figma-light-2929-17920.png), Dark 전체 `3087:28815` 360×720 [PNG](assets/2026-11-03-typing-prompt-3ffe639f/figma-dark-3087-28815.png). 안내/캐릭터 `3087:28754`/`3087:28753`, 복사 `3087:28758`/`3087:28759` [24pt PNG](assets/2026-11-03-typing-prompt-3ffe639f/figma-copy-3087-28758.png).
- 실행: iPhone 17e iOS 26.4.1, 390×844pt, UI fixture 한국어. [Light 전체](assets/2026-11-03-typing-prompt-3ffe639f/runtime-light-current.png), [Dark 전체](assets/2026-11-03-typing-prompt-3ffe639f/runtime-dark-current.png), [복사 탭](assets/2026-11-03-typing-prompt-3ffe639f/runtime-copy-tapped.png). 원본 XCTest 캡처는 [manifest](assets/2026-11-03-typing-prompt-3ffe639f/xctest-all/manifest.json)에 보존.
- AS-IS는 Notion 제보 이미지이고 TO-BE는 이번 `stage` 실행 화면이다. 이번 6번에서 production 변경이 없으므로 실행 전후를 서로 다른 빌드로 가장하지 않는다. 제보 앱의 빌드·커밋은 불명이다.

## 컴포넌트·원인 조사

| 컴포넌트 | Figma 기준 | 이번 실행 결과 |
|---|---|---|
| 상단 캐릭터 | 60pt, 테마별 입력 캐릭터 | Light/Dark 캡처에 표시. 원래 캐릭터 제보는 댓글에서 해소 확인 |
| 안내 | Pretendard Bold 16pt/24pt, #5C65FF | `FillsaTypography.subtitle1`은 `Pretendard-Bold` 16pt, 앱 Info.plist에 글꼴 등록. 실행에서 굵게 표시 |
| 복사 아이콘 | 24pt 슬롯 안 19.2pt #212121 단색 | 로컬 Light SVG와 Figma 원본 SVG SHA-256 `d895ad311b5f46d21ff42bebac81d765264e7aa5da7fc1f3f9c7c300cf38fc41` 일치. 실행에도 노란 채움 없음 |
| 복사 기능 | 현재 선택 언어 문장·줄바꿈·저자 | UI 버튼 탭 후 `simctl pbpaste`: `사랑이라는 선물은 억지로 줄 수 없고 받아들여지기를 기다릴 뿐이다.\n존우든` 확인 |
| 조립 화면 | 전체 360×720, 예시 키보드·토글 | 실행 390×844, 실제 키보드와 문장 다름. 한/A 토글의 실행 노랑은 Figma 연보라와 다름. 전체 화면 수용 Blocked |

현재 `stage`에는 세 후속 증상이 재현되지 않았다. 원래 제보 이미지의 앱 빌드 차이 가능성은 추론이며 확인되지 않았다. 복사 액션은 `TypingQuoteView.bottomSection`의 `UIPasteboard.general.string` 쓰기다. 별도 토스트나 화면 전환은 Figma에 없다.

## 검증 차수

### Round 1 · 현 stage 컴포넌트 및 조립 화면

- `xcodebuild` UI 테스트 `/tmp/Fiilsa-QA6.xcresult`: `TypingLayoutUITests.testCopyButtonCanBeTappedOnTypingScreen`, `testPromptAndSaveRemainAccessibleWithKeyboard` 2건 통과, 0 실패. 두 번째 테스트는 Light/Dark·기본/긴 문장, 키보드 위 저장 버튼, 영문 전환·복귀를 확인한다.
- 복사 탭 후 Simulator CLI `pbpaste`에서 기대 문장과 저자의 줄바꿈 값을 확인했다. XCTest 내부 pasteboard 읽기는 iOS 앱 간 붙여넣기 확인창을 일으킬 수 있어 CLI로 분리했다.
- 하위 캐릭터·안내·복사 아이콘/기능은 부분 통과. Figma 전체 프레임과 실행은 크기·키보드·샘플 데이터·토글 색이 달라 조립 화면 최종 수용은 **Blocked**. 1차에서 종료하고 production 코드는 수정하지 않았다.
- `git diff --check`는 별도 확인. Notion 상태 변경 없음.

## 2026-11-03 후속 재검증

- 현재 `stage` 병합본의 `TypingLayoutUITests` 2/2 통과(`/tmp/Fiilsa-Reverify-06.xcresult`). Light/Dark 기본·긴 문장에서 안내와 저장 버튼이 키보드 위에 남고, 스크롤·한/A 전환·복귀가 작동했다. [XCTest 요약](assets/2026-11-03-nine-reverification/issue-06/summary.json).
- 복사 탭 테스트 전에 Simulator 클립보드를 `reverify-six-sentinel`로 초기화했다. 테스트 뒤 CLI `simctl pbpaste`는 `사랑이라는 선물은 억지로 줄 수 없고 받아들여지기를 기다릴 뿐이다.\n존우든`을 반환했다. 따라서 단순 버튼 존재가 아니라 실제 문장·저자 기록을 확인했다.
- [새 Light 전체 캡처](assets/2026-11-03-nine-reverification/issue-06/xctest/807A94B4-FB63-476F-81C9-9FBE94E14C44.png)에서 캐릭터·굵은 안내·단색 복사 아이콘과 키보드를 확인했다. 복사 탭은 Figma에 없는 토스트나 화면 이동을 만들지 않았다.
- 이번에도 원 제보의 세 증상은 재현되지 않아 production 변경은 없다. 입력 화면 한/A 토글의 현재 노랑과 Figma 연보라 차이, 360×720 대 390×844 및 예시 데이터 차이로 전체 화면 수용은 Blocked다. 토글 색은 이 QA의 복사 아이콘 색과 구분한다.
