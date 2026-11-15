# Share · `2-4.img_share`

## 2026-11-15 · 6번 첫 클릭 흰 공유 시트 후속 계획 v2

- [계획 Markdown](2026-11-15-share-408e639f-plan-v2.md) · [계획 HTML](2026-11-15-share-408e639f-plan-v2.html) · [v2 QA](../design-qa/2026-11-15-share-408e639f-qa.md) · [코드 수준 AS-IS/TO-BE 보고서](../design-qa/2026-11-15-share-408e639f-report.html). 목표 Share Light `2929:18543`/Dark `2929:10850`을 기준으로 첫 탭 빈 시트를 재현해 단일 이미지 item으로 수정했다. Light/Dark 첫·재탭과 관련 회귀 6/6, Home 첫 진입 1/1이 통과했다. 실제 카카오톡 수신과 Share 조립 화면 전체 Figma 수용은 Blocked다.

## Figma UI 기준 · 2026-11-01 QA

- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X
- 대상 전체 프레임: Light [`2929:18543`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-18543), Dark [`2929:10850`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-10850), 각 360×720pt. 상태바·루트 배경·하단 홈 인디케이터 포함.
- 대상 컴포넌트: Light 아이콘 줄 `2929:18548`, Dark 아이콘 줄 [`2929:10851`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-10851), 상단 제목/설명 Light `2929:18565`·Dark `2929:10868`, 뒤로가기 Light `2929:18546`·Dark `2929:10879`, 카드 Light `2929:18569`·Dark `2929:10872`.
- 기준 이미지: [Light 전체](../design-qa/assets/qa-share-408e639f-20261101/figma-share-light.png), [Dark 전체](../design-qa/assets/qa-share-408e639f-20261101/figma-share-dark.png), [Dark 아이콘 줄](../design-qa/assets/qa-share-408e639f-20261101/figma-share-actions-dark.png).
- 표시 상태: 첫 가이드가 닫힌 공유 화면, Light/Dark, 카드 배경 선택, 저장/복사/카카오톡. 저장 결과 이미지는 화면 카드의 둥근 모서리 없이 직사각형 이미지다.
- 동작: 뒤로가기, 카드 좌우 선택, 사진 저장, 텍스트 복사, 공유 시트. 이 QA는 Notion 댓글의 상단 표시·아이콘 3개·저장 이미지 반경을 다룬다.
- 검증 상태: 요청 컴포넌트 수정·시뮬레이터 기능 검증 통과. 전체 Figma 화면은 360×720pt 기준과 390×844pt 런타임, 인접 카드·문구 차이로 `Blocked`. [QA 기록](../design-qa/2026-11-01-share-408e639f-qa.md) · [AS-IS/TO-BE HTML](../design-qa/2026-11-02-share-408e639f-report.html).

### 컴포넌트 분해

| 컴포넌트 | Figma 노드 | 책임 | 조립 위치 | 검증 상태 |
|---|---|---|---|---|
| 상단 뒤로가기·문구 | Light `2929:18546`, `2929:18565`; Dark `2929:10879`, `2929:10868` | 모드별 가시성, 문구, 위치 | `ShareView` 상단 | 요청 항목 Pass |
| 카드 미리보기 | Light `2929:18569`, Dark `2929:10872` | 둥근 화면 카드와 배경 선택 | `ShareView` 중앙 | radius 유지 확인 |
| 하단 액션 | Light `2929:18548`, Dark `2929:10851` | 48pt 원형 저장·복사·카카오톡 아이콘과 라벨 | `ShareView` 하단 | 요청 항목 Pass |
| 내보낸 이미지 | 카드 콘텐츠 | 사진 저장·공유용 직사각형 이미지 | `ShareView` 렌더러 | 모서리·사진 저장 Pass |
| Share 전체 | Light `2929:18543`, Dark `2929:10850` | 상태바와 하단 홈 인디케이터를 포함한 조립 화면 | `ShareView` | Blocked |
