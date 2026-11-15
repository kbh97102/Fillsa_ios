# 5번 · Calendar 캐릭터 위치 · v2 QA

- Notion [원본](https://app.notion.com/p/textbox-408e639fc7a4804dbcacd70a077de99f): `In progress`, 마지막 댓글 2026-11-04 13:37 UTC “아직 iOS 에 적용되지 않은 것으로 보여 확인 부탁드립니다!”. 테스터 빌드·기기 정보 없음. [계획 v2](../screens/2026-11-15-calendar-character-408e639f-plan-v2.md).
- 기준 코드: `3529baf711eee5d139017c9fce0d8e3b77035cce`. 이번 조사에서 제품 코드 변경 없음.
- Figma 파일 [Light `2985:21952`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2985-21952)·[Dark `3039:24906`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3039-24906), 각 360×816pt. [Light 기준](assets/2026-11-03-calendar-character-408e639f/figma-light-2985-21952.png)·[Dark 기준](assets/2026-11-03-calendar-character-408e639f/figma-dark-3039-24906.png)은 전체 프레임이다.
- 현 실행: iPhone 17e / iOS 26.5 Simulator, 390×844pt, 미필사 fixture Light/Dark. [Light 전체](assets/2026-11-15-calendar-character-408e639f/preplan-attachments/B7D2D269-6E7B-4B29-B66F-6A4FF5AA2C2C.png)·[Dark 전체](assets/2026-11-15-calendar-character-408e639f/preplan-attachments/DD990AFD-15F1-4949-AC7E-FCD73B9059C1.png); crop 없음. [XCTest 요약](assets/2026-11-15-calendar-character-408e639f/preplan-test-summary.json), [첨부 manifest](assets/2026-11-15-calendar-character-408e639f/preplan-attachments/manifest.json).
- 2026-11-15 표적 UI 테스트: 캐릭터 발 픽셀/카드 중앙 이동, 카드 상단 5pt 이동 **2/2 통과**. 실행 명령은 `xcodebuild test -project Fiilsa.xcodeproj -scheme Fiilsa -configuration Debug -destination 'platform=iOS Simulator,id=CE56066E-B7A3-4A0D-8249-0095E5227289' -derivedDataPath /tmp/fiilsa-qa-plan-20261115 -parallel-testing-enabled NO -only-testing:FiilsaUITests/CalendarUITests/testNoWritingCharacterIsDrawnAboveQuoteCardInBothAppearances -only-testing:FiilsaUITests/CalendarUITests/testNoWritingQuoteCardTopEdgeNavigatesHomeInBothAppearances test`. 실제 실행에는 Share 화면 테스트도 함께 지정해 결과 묶음은 3/3이다.
- 현 컴포넌트는 Figma의 카드 앞 캐릭터 발 상태와 맞는 것으로 부분 확인했다. 전체 프레임은 Figma 360×816pt와 실행 390×844pt, fixture 날짜/광고 차이로 `Blocked`; 같은 조건의 overlay 비교는 수행하지 않았다. 테스터가 본 배포 빌드와 동일한지 미확인이다.
- 아래 승인 후 재검증까지 마쳤다. 테스터 조건과 동일한 전체 Figma 수용은 확보되지 않아 최종 완료로 판정하지 않는다.

## 승인 후 v2 결과 · 2026-11-15

- 사용자 “둘다 수정하고 보고서에 코드레벨로 어디서부터 어디까지 왜 수정되었고 기획은 뭐고 의도는뭔지 모두 설명하는 보고서를 만들어줘”로 계획 v2를 승인받았다.
- 현 HEAD의 2개 UI 테스트와 Light/Dark 전체 캡처에서 이전 발 가림과 카드 상단 탭 실패를 재현하지 못했다. `CalendarSelectedDaySection`의 기존 `.zIndex(1).allowsHitTesting(false)`와 `CalendarSelectedQuoteSection`의 `.contentShape(Rectangle())`가 유지된다. **v2 제품 코드 변경 없음.** 재현되지 않은 UI를 임의로 다시 조정하지 않았다.
- Notion 원문·페이지 댓글 2건을 2026-11-15 06:11:10 UTC 재조회했다. 댓글 `has_more=false`; 최신 댓글의 테스터 앱 빌드·기기·선택 날짜는 여전히 없다.
- 영향 컴포넌트의 현 빌드 부분 검증은 Pass, 테스터 빌드 동일성과 Figma 360×816pt 전체 조립 화면은 Blocked. [코드 수준 AS-IS/TO-BE 보고서](2026-11-15-calendar-character-408e639f-report.html)에 v1 역사와 v2 결과를 분리했다. Notion 상태 변경 없음.
