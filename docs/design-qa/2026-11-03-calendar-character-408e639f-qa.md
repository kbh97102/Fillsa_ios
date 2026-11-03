# 5번 · Calendar 미필사 캐릭터·텍스트박스 Figma UI QA

## Reference

- Notion: [textbox 위의 캐릭터 위치 수정](https://app.notion.com/p/textbox-408e639fc7a4804dbcacd70a077de99f), `408e639f-c7a4-804d-bcac-d70a077de99f`. 페이지 본문은 비어 있고 SooJi의 2026-10-29 08:56 UTC 댓글 1건·HEIC 첨부 2개. [Light](assets/2026-11-03-calendar-character-408e639f/notion-1.png)·[Dark](assets/2026-11-03-calendar-character-408e639f/notion-2.png) 보기용 PNG와 원본 HEIC를 보존한다.
- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X
- 목표 전체 프레임: 미필사 Light `2985:21952` 360×816 [PNG](assets/2026-11-03-calendar-character-408e639f/figma-light-2985-21952.png), 미필사 Dark `3039:24906` 360×816 [PNG](assets/2026-11-03-calendar-character-408e639f/figma-dark-3039-24906.png). 루트 배경·status bar·safe area·하단 3탭·광고 영역 포함. 최초 조사 보고서에 나온 완료 Light `2987:22796`은 댓글 첨부와 상태가 달라 5번 목표에서 제외했다.
- 컴포넌트: Light 캐릭터 안내 `2985:22183`/그림 `3039:28637`, 카드 `2985:22146`; Dark 안내 `3039:25079`/그림 `3039:25080`, 카드 `3039:25074`. 캐릭터 100×100pt y517, 카드 320×80pt y601, 16pt 겹침. Figma 레이어 순서는 카드 뒤에 캐릭터를 그려 발이 카드 상단선 위에 보인다.
- 실행 대상: iPhone 17e / iOS 26.4.1 Simulator 390×844pt, Calendar 미필사 fixture(2025-03-17). [수정 전 Light 전체](assets/2026-11-03-calendar-character-408e639f/runtime-asis-light-full.png)·[Dark 전체](assets/2026-11-03-calendar-character-408e639f/runtime-asis-dark-full.png), [수정 후 Light 전체](assets/2026-11-03-calendar-character-408e639f/runtime-tobe-light-full.png)·[Dark 전체](assets/2026-11-03-calendar-character-408e639f/runtime-tobe-dark-full.png). 원본 캡처는 1170×2532px, crop 없음.
- 비교 방법: 이 이슈 HTML 보고서의 AS-IS/Figma/TO-BE 전체 프레임 나란히 비교, 캐릭터 발과 카드 상단선의 상대 레이어를 100pt 캐릭터/80pt 카드 컴포넌트부터 확인. 기기 크기·월간 데이터 차이는 유지한다.

## AS-IS 재현과 원인

- 수정 전 `CalendarSelectedDaySection`은 `VStack(spacing:-16)`에서 안내 뒤 카드를 선언한다. 실제 겹침 위치는 맞지만 SwiftUI가 나중 카드의 배경·테두리를 캐릭터 발 위에 그린다.
- 새 UI 테스트는 카드 상단부터 2~10pt의 캐릭터 영역에서 캐릭터 발 색 `#9791FF` 픽셀을 검사했다. 수정 전 Light는 **0개**로 실패했다(`/tmp/Fiilsa-QA5-red.xcresult`). 제보 첨부와 실행 캡처에서도 발이 카드 경계에 가려진다.
- Android 화면·코드·자산을 iOS UI 기준으로 사용하지 않았다.

## Component inventory

| 컴포넌트 | Figma 노드 | 목표 | 결과 |
|---|---|---|---|
| 100pt 캐릭터/안내 | Light `2985:22183`/`3039:28637`, Dark `3039:25079`/`3039:25080` | 카드보다 위에 그림, 카드 탭 통과 | Light/Dark 실행 캡처·겹침 픽셀 부분 통과 |
| 80pt 명언 카드 | Light `2985:22146`, Dark `3039:25074` | 16pt 겹침, 기존 Home 이동 | 중앙 탭 이동 통과, 상단 5pt 탭은 미작동 확인 |
| 전체 Calendar | `2985:21952`/`3039:24906` | 미필사 전체 화면 | Blocked: 360×816 대 390×844, 날짜/데이터/광고 차이 |

## Validation rounds

### Round 1 · 안내 z 순서 수정

| 범위 | 수정 전 차이 | 수정 | 결과 |
|---|---|---|---|
| 캐릭터 발/카드 상단 | Light 픽셀 0개, 발이 카드에 가려짐 | 미필사 안내 `.zIndex(1).allowsHitTesting(false)` | 수정 후 Light 해당 색 8개, Light/Dark 전체 캡처에서 발이 카드 위로 보임. 최초 검사 임계 20개는 범위보다 높아 테스트 실패(`/tmp/Fiilsa-QA5-green1.xcresult`). |
| 카드 배치 | Figma 16pt 겹침 | 간격·자산·크기 변경 없음 | 두 테마 시각 부분 통과. |

### Round 2 · 실제 발 픽셀과 카드 이동

- 검사 임계값을 실제 8pt 겹침 영역의 색 분포에 맞춰 3개 초과로 교정했다. 수정 전 0개와 달리 수정 후 Light 8개이며 Dark도 통과했다. `/tmp/Fiilsa-QA5-final2.xcresult`: 1건 내부 Light/Dark 2회 통과, 0 실패. [최종 캡처 manifest](assets/2026-11-03-calendar-character-408e639f/xctest-final/manifest.json) 보존.
- 안내에 `.allowsHitTesting(false)`를 적용했고 카드 중앙 탭에서 Home의 `home.quoteCard`가 나타나는 기존 이동을 두 테마에서 확인했다.
- 추가로 카드 상단 5pt 탭은 Home으로 이동하지 않았다(`/tmp/Fiilsa-QA5-final.xcresult`, 2회 실패). 수정 전 같은 좌표는 측정하지 않아 이 변경의 회귀인지 기존 동작인지는 확정하지 않는다. Figma 주석은 카드 선택 시 Home 이동을 명시하므로 카드 전체 hit 영역의 별도 QA가 필요하다. 이 이슈의 캐릭터 겹침 결과와 구분해 남긴다.
- `git diff --check` 통과. 시각 비교는 2차에서 종료하며 최대 5차를 넘지 않았다.

## Final assembled-screen result

- Figma 전체 프레임 수용: **Blocked**. Figma 360×816 및 2025년 3월 예시와 실행 390×844/fixture 날짜·월간 통계·광고 상태가 다르다.
- 캐릭터/카드 겹침은 부분 비교로 판정하고 시스템 chrome 전체 일치를 주장하지 않는다.
- 카드 상단 5pt hit 영역은 미해결. 이 이슈에서 카드의 터치 설계를 바꾸지 않았다.
- Notion 상태 변경 없음.

## 2026-11-03 후속 재검증 · Round 3 준비

- `stage` HEAD `9a59c73`의 Calendar UI 전체 12건 통과(`/tmp/Fiilsa-Reverify-05.xcresult`). 새 Light/Dark 전체 캡처의 캐릭터 발이 카드 테두리 위에 보이고, 중앙 탭으로 Home 이동했다.
- 위에서 미해결로 남긴 상단 5pt 탭을 별도 UI 테스트로 재현했다. Light/Dark 모두 카드 접근성 프레임 내부의 중앙 x·상단+5pt 탭 후 Home으로 이동하지 않았다(`/tmp/Fiilsa-Reverify-05-edge-red.xcresult`). 재현 결과는 겹침 그림 순서 통과와 별도로 처리한다.
- `CalendarSelectedQuoteSection`의 `Button` 라벨은 `quoteContent.padding(.vertical, 21)`이며 보이는 카드 배경은 버튼 바깥 `VStack`에 있다. 버튼의 글자 없는 여백이 plain 스타일에서 터치 영역에 포함되지 않는 것이 원인 후보다. 카드 버튼 라벨의 사각형 hit shape를 명시하고 같은 좌표·완료 카드 액션을 재검증한다.

### Round 3 결과

- 카드 `Button` 라벨의 세로 패딩 뒤에 `.contentShape(Rectangle())`를 추가했다. Light/Dark 카드 상단 5pt 탭이 Home으로 이동하고, 기존 캐릭터 발 픽셀·중앙 탭·완료 카드 액션을 포함한 Calendar UI **13/13 통과**(`/tmp/Fiilsa-Reverify-05-green.xcresult`). 이 변경으로 앱에 새 글자·그림·애니메이션은 생기지 않는다.
- [재검증 Light](assets/2026-11-03-nine-reverification/issue-05/xctest-final/3B0FD36C-CB88-4AF5-8E48-81FF470D0EFF.png)·[Dark](assets/2026-11-03-nine-reverification/issue-05/xctest-final/CCFC6DB2-2BDD-4C12-815B-848FAD4FE794.png) 전체 캡처에서 캐릭터 발과 카드 테두리·레이아웃을 다시 확인했다. [XCTest 요약](assets/2026-11-03-nine-reverification/issue-05/final-summary.json).
- 위 Round 2의 “상단 5pt 미해결”은 당시 결과이며 이번 Round 3에서 해결했다. Figma 360×816과 실행 390×844/예시 데이터 차이 때문에 조립 화면 전체 수용은 여전히 Blocked다.
