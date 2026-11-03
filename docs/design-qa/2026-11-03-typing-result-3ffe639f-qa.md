# 7번 · 필사 저장 결과 팝업 독립 QA

## Reference·원문

- Notion [필사 저장하기 팝업 안뜸](https://app.notion.com/p/3ffe639fc7a48056b876d1ab3e28f520), ID `3ffe639f-c7a4-8056-b876-d1ab3e28f520`, 상태 In progress, UI·iOS·중간. 마지막 수정 2026-10-31 07:09 UTC. 본문 최초 제보: “저장하기 클릭 시 아래 3가지 케이스의 팝업이 뜨지 않음.” 하위: “오늘의 필사 완료했을때”, “연속 필사 완료했을때”, “필사 미완료 했을때”. [본문 이미지](assets/2026-11-03-typing-result-3ffe639f/notion-asis-image.png). 이후 페이지의 2026-10-25 원인 분석·진행·정책·결과 문단도 재조회했다.
- 댓글 1, SooJi 2026-10-29 06:42 UTC: “@보훈 강 이제 저장하기 클릭 시 팝업이 모두 잘 뜹니다! 다만, 추가로 아래 내용 적용이 필요합니다!\n\n  1. iOS 에서 text 부분들 bold 처리를 부탁드립니다.(현재 regular로 적용되어 있음)\n  2. iOS에서 ‘연속 필사 완료’ 팝업만 캐릭터가 깨져보이고 있습니다! 이 부분 수정 부탁드리겠습니당”
- 댓글 2, 다영 이 2026-11-02 07:42 UTC: “[완료 케이스 분기 필요] cc. @보훈 강\n  • iOS (정상)\n      ◦ 오늘 필사 완료시 → 연속 필사 완료\n      ◦ 이전 필사 완료시 → 필사 완료\n  • AOS(버그)\n      ◦ 오늘 필사 완료시 → 오늘도 이어서 필사를 해주세요\n      ◦ 이전 필사 완료시 → 연속 필사 완료”. Android 내용은 원문 보존용이며 UI/분기 근거로 쓰지 않는다.
- 댓글 3, SooJi 2026-11-02 08:53 UTC: “‘필사 완료’ 팝업이 리뉴얼 버전 디자인에서 누락되어 있어 추가해두었습니다. @다영 이 @보훈 강\n  • 히스토리 확인 : https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X/✒️필사?node-id=2929-17193#1990279153”. 2026-11-03 12:13 UTC 페이지·댓글 3건 재조회, 변경 없음.
- 계획 [Markdown](../screens/2026-11-03-typing-result-3ffe639f-plan.md)·[HTML](../screens/2026-11-03-typing-result-3ffe639f-plan.html). 시작 HEAD `be3d680`, 앞 1~6번 변경은 별도.

## Figma 기준·컴포넌트

- 파일 https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X, 새 일반 완료 Light 전체 `3566:2674` [PNG](assets/2026-11-03-typing-result-3ffe639f/figma-completed-new-light-3566-2674.png), 카드 `3566:2737`, 인사 캐릭터 `3566:2743`. Light 연속 전체 `2988:23962` [PNG](assets/2026-11-03-typing-result-3ffe639f/figma-streak-light-2988-23962.png)/캐릭터 `3039:28689`; Dark 연속 전체 `2929:9844` [PNG](assets/2026-11-03-typing-result-3ffe639f/figma-streak-dark-2929-9844.png)/캐릭터 `3025:24708`. 기존 격려·미완료 Light `2988:23906`/`2988:24015`, Dark `2929:9801`/`2929:9884`.
- 결과 카드 320pt, 캐릭터 120pt, 제목 Pretendard Bold 20pt/30pt, 버튼 49pt. `TypingResultPopup` 공유 컴포넌트는 `FillsaTypography.heading4` = Pretendard-Bold 20pt를 사용하며 Light/Dark 네 결과에 노출한다. 새 일반 완료 Dark 대응 프레임은 Figma에서 확인하지 못했다.

## AS-IS 원인과 수정

- iPhone 17e iOS 26.4.1 390×844pt fixture의 [수정 전 Light 연속](assets/2026-11-03-typing-result-3ffe639f/runtime-asis-streak-light.png)·[Dark 연속](assets/2026-11-03-typing-result-3ffe639f/runtime-asis-streak-dark.png)에서 120×120px 단일 PNG가 3x 화면에 확대되어 가장자리·얼굴/불꽃이 흐릿하게 보인다. 제목은 Bold로 보이고 4종 팝업이 모두 뜬다. 수정 전 XCTest `/tmp/Fiilsa-QA7-asis.xcresult`: Light/Dark 2건, 내부 각 4종/확인·취소 동작 통과.
- Figma 캐릭터 `3039:28689`/`3025:24708`에서 추출한 SVG의 캐릭터 그룹·그라디언트만 120×120pt 벡터로 저장하고 asset catalog의 vector preservation을 켰다. Figma export에 섞인 화면/카드 배경은 제외했다. 다른 캐릭터나 TCA 상태·효과·분기 코드는 바꾸지 않았다. [수정 후 Light](assets/2026-11-03-typing-result-3ffe639f/runtime-tobe-streak-light.png)·[Dark](assets/2026-11-03-typing-result-3ffe639f/runtime-tobe-streak-dark.png)에서 Figma 형태를 유지하며 선명하게 표시. `/tmp/Fiilsa-QA7-vector.xcresult` UI 2건 통과, 0 실패.
- 새 일반 완료 Light Figma는 기존 [AS-IS 필기 캐릭터](assets/2026-11-03-typing-result-3ffe639f/runtime-asis-completed-light.png)와 달리 인사 캐릭터다. `typing_result_completed_light.svg`를 `3566:2743` [Figma 원본 SVG](assets/2026-11-03-typing-result-3ffe639f/figma-completed-new-character-light.svg)와 동일 해시로 교체했다. [TO-BE](assets/2026-11-03-typing-result-3ffe639f/runtime-tobe-completed-light.png). `/tmp/Fiilsa-QA7-final.xcresult` Light UI 1건 내부 4종/버튼 이동 통과. Dark 일반 완료는 목표 새 프레임 미확인으로 기존 필기 자산 유지.
- SwiftUI의 이미지 자산은 Compose의 drawable처럼 asset catalog에서 불러온다. 1x PNG는 3x 디스플레이에서 확대되지만 벡터는 원하는 화면 배율에서 경계를 다시 그린다. 3x PNG도 대안이나 여러 배율 파일 관리가 필요하고 Figma 벡터가 직접 제공된다.

## Validation rounds·판정

| 차수 | 컴포넌트·조립 화면 결과 |
|---|---|
| 1 · AS-IS | 4종 팝업·Bold·버튼 UI 2건 통과. 연속 캐릭터 흐림 확인. 새 Light 일반 완료 캐릭터 불일치 확인. [캡처 manifest](assets/2026-11-03-typing-result-3ffe639f/xctest-asis/manifest.json) |
| 2 · 연속 벡터 | Light/Dark 캐릭터 선명도·모양 부분 통과, UI 2건 통과. [캡처 manifest](assets/2026-11-03-typing-result-3ffe639f/xctest-vector/manifest.json) |
| 3 · 새 일반 완료 Light | 인사 캐릭터·Bold 제목·카드/확인 부분 통과, Light UI 1건 통과. [캡처 manifest](assets/2026-11-03-typing-result-3ffe639f/xctest-final/manifest.json) |

- 3차에서 종료, 최대 5차 이내. `git diff --check` 통과. Figma 전체 360×720과 실행 390×844/예시 데이터·시스템 바·토글 색이 달라 전체 화면 수용 **Blocked**. Dark 새 일반 완료 기준 없음. 실서버 POST/완료 분기는 UI fixture만으로 최종 확인 불가. Notion 상태 변경 없음.
