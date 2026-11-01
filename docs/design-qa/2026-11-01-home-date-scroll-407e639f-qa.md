# Home 날짜 스크롤 QA · 계획 단계

- Notion: [원본 이슈](https://app.notion.com/p/Home-407e639fc7a48023a54fece5aa7bb156), ID `407e639f-c7a4-8023-a54f-ece5aa7bb156`.
- 계획: [Markdown](../screens/2026-11-01-home-date-scroll-407e639f-plan.md) · [HTML](../screens/2026-11-01-home-date-scroll-407e639f-plan.html), v1 검토 대기. 구현·TO-BE 검증은 시작하지 않았다.
- 기준 코드: `stage` `2c99ab1`. 기존 Xcode 사용자 상태 파일 수정은 이번 이슈 범위에서 제외한다.

## Reference

- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X
- Target: Light `2929:13556`, Dark `3039:26518`, 주간 날짜 `3204:2435`.
- Full frame: [Light](assets/qa-home-date-407e639f-20261101/figma-home-light.png), [Dark](assets/qa-home-date-407e639f-20261101/figma-home-dark.png), 각 360×821pt. 루트 배경·상태바·하단 영역 포함.
- Component: [Figma 주간 날짜](assets/qa-home-date-407e639f-20261101/figma-week-strip.png), 240×40pt.
- Runtime target: iPhone 17e / iOS 26.4.1 / 390×844pt / Light / `-ui-testing-home` fixture. 동일 크기 Dark는 구현 후 캡처 예정.
- Runtime AS-IS: [전체 프레임](assets/qa-home-date-407e639f-20261101/as-is-home-light.png). Crop 없음. Figma와 30×23pt 크기 차이가 있어 화면 전체 픽셀 일치 판정에 사용하지 않는다.
- Notion 댓글 첨부: [제보 이미지](assets/qa-home-date-407e639f-20261101/notion-comment-image.png), 원본의 주간 날짜와 주석 표시. 런타임 AS-IS와 구분한다.

## 수정 전 결과

| 검사 | 결과 | 한계 |
|---|---|---|
| `HomeUITests.testHomeDateAndStreakUseFigmaInsets` | 1 통과, 0 실패 | 월·선택 날짜 위치를 검사하며 스크롤은 검사하지 않는다 |
| 코드 재현 | `HomeWeekStrip`은 7일 `HStack`이고 수평 스크롤·주 이동 액션 없음 | 제스처를 누른 런타임 자동 검사는 구현 전 추가 예정 |

## Component inventory

| Component | Figma node | Target state | Current result |
|---|---|---|---|
| 월 선택 | `2929:15667` | Light/Dark, 날짜 줄 제스처와 분리 | 기존 구현, 새 변경 미검증 |
| 주간 날짜 | `3204:2435` | 초기 오늘 오른쪽 끝, 완료/선택, 이전·다음 주 | 스크롤 미구현 |
| 전체 Home | `2929:13556`, `3039:26518` | 두 색상 모드, 전체 프레임 | 수정 전 Light만 확보, 최종 미검증 |

## Validation rounds

구현 전이다. 승인 후 최초 조립 화면 비교를 1차로 기록하고 최대 5차까지 컴포넌트·전체 화면을 대조한다.

## Final assembled-screen result

- Result: 미착수. 수정·TO-BE 런타임 캡처 없음.
- Remaining differences: 날짜 줄 좌우 스크롤 미구현. Figma/런타임 화면 크기 차이.
