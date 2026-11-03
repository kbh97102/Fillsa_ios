# 3번 · My Page 메뉴 아이콘·Light 로고 Figma UI QA

## Reference

- Notion: [마이페이지 > 메뉴 이모티콘 크기 통일](https://app.notion.com/p/40ce639fc7a4804a9d3cd4597ff8c6f2), `40ce639f-c7a4-804a-9d3c-d4597ff8c6f2`. 원문은 테마 그림 크기와 Light 로고 깨짐, Dark 로고 정상. 댓글 0건(2026-11-03 조회).
- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X
- 대상 전체 프레임: Light `2929:11031`, 360×720. [기준 PNG](assets/2026-11-03-mypage-icons-40ce639f/figma-2929-11031.png)는 루트 배경·status bar·3탭·광고 영역을 포함한다.
- 하위 노드: 로고 틀 `2929:11034` 64×30, 로고 벡터 `2929:11035` 60×26.666, 테마 슬롯 `2929:11087` 20×20, 내부 그림 `2929:11088` 15×15. [원본 로고 SVG](assets/2026-11-03-mypage-icons-40ce639f/figma-logo.svg).
- 실행 대상: iOS 26.4 Simulator `9B78ECEC-FE02-4E25-982B-B323D537030C`, 390×844pt, 회원 fixture. [수정 전 Light 전체](assets/2026-11-03-mypage-icons-40ce639f/runtime-asis-light-full.png), [수정 후 Light 전체](assets/2026-11-03-mypage-icons-40ce639f/runtime-tobe-light-full.png), [수정 후 Dark 전체](assets/2026-11-03-mypage-icons-40ce639f/runtime-tobe-dark-full.png). 모두 status bar·본문·3탭 포함 1170×2532px.
- 비교 방법: [3번 HTML 보고서](2026-11-03-mypage-icons-40ce639f-report.html)의 AS-IS/Figma/TO-BE 나란히 비교. 각 이미지는 전체 프레임이며 crop 없음. 서로 다른 화면 크기는 화면 요소의 논리 pt 크기와 상대 정렬로 부분 비교한다.

## Component inventory

| 컴포넌트 | Figma 노드 | 목표 상태 | 1차 결과 |
|---|---|---|---|
| Light 로고 | `2929:11034`/`2929:11035` | 64×30 틀, 벡터 형상 | 부분 통과: SVG와 실행 이미지 선명도 확인 |
| 테마 아이콘 | `2929:11087`/`2929:11088` | 20×20 슬롯, 15×15 그림 | 부분 통과: 표시 그림 축소·중앙 배치 확인 |
| 공지·알림 메뉴 | `2929:11071`/`2929:11078` | 기존 20×20 슬롯 유지 | 부분 통과: 전후 캡처에서 변화 없음 |
| Dark 로고 | 이 Light 프레임 대상 밖 | 기존 Dark SVG 회귀 없음 | 부분 통과: 수정 후 Dark 실행 캡처 확보 |
| 전체 My Page | `2929:11031` | 360×720 Light 회원 화면 | Blocked: 실행 기기 390×844·회원 데이터/광고 상태 차이 |

## Validation rounds

### Round 1 · 2026-11-03

| 범위 | 수정 전 차이 | 수정 | 결과 |
|---|---|---|---|
| 테마 아이콘 | 15×15 SVG를 20×20pt까지 늘려 공지·알림보다 커 보임 | `MyPageIcon`의 `.theme` 내부 그림만 15×15pt | 수정 후 15pt 그림 확인, 부분 통과 |
| Light 로고 | 64×30px 1x PNG의 고밀도 화면 확대 흐림 | Figma `2929:11035` SVG를 64×30 틀로 asset catalog에 보존 | 수정 후 선명한 실행 로고 확인, 부분 통과 |
| 조립 화면 | Figma 360×720과 Simulator 390×844, 실제 닉네임·버전·광고 상태 차이 | 승인 범위 밖 구성은 유지 | 전체 프레임 수용 Blocked |

- 컴포넌트 비교: 메뉴 영역은 Figma 전체 프레임 x20~340/y200~405와 실행 화면의 대응 영역을 눈으로 나란히 비교했다. 동일 crop을 강제로 맞추지 않았다. 로고는 Figma x148~212/y40~70와 실행 헤더의 중앙 64×30pt를 대조했다.
- 시스템 영역: status bar, home indicator와 하단 탭은 전후 전체 캡처에 포함한다. Figma와 OS/기기 차이가 있어 시스템 chrome 수용으로 판정하지 않는다.
- 남은 차이: Figma의 360×720/광고/예시 회원 이름·버전과 실행 화면의 390×844/광고 없음/fixture 회원 이름·버전. 이 이슈의 아이콘·로고 외 화면 전체에 대한 수용은 불가하다.

## Final assembled-screen result

- 전체 프레임 비교: Figma/수정 전/수정 후 Light를 HTML에 나란히 제공. 수정 후 Dark 전체 캡처 별도 제공.
- 결과: **컴포넌트 부분 통과 · 전체 화면 Blocked**. 크기·데이터·광고 상태가 다른 Figma 기준만 있어 동일 상태 전체 화면 Pass를 주장하지 않는다.
- 자동 검증: `xcodebuild` iPhone 17e / iOS 26.4.1의 `test_memberLightFramePresence`, `test_memberDarkFramePresence` 2건 통과, 0 실패. `/tmp/Fiilsa-QA3-ui.xcresult`와 `/tmp/Fiilsa-QA3-ui.log`(일시 경로). 앱 빌드 성공, `git diff --check` 통과. 이 테스트들은 화면 존재·회원 카드 위치를 확인하며 Figma 픽셀 일치의 근거로 사용하지 않는다.
- Notion 상태: 변경하지 않음.

## 2026-11-03 후속 재검증

- 현재 `stage` 병합본의 My Page 표적 UI **3/3 통과**(`/tmp/Fiilsa-Reverify-03.xcresult`, [요약](assets/2026-11-03-nine-reverification/issue-03/summary.json)). 회원 Light/Dark 화면 존재와 테마 선택·탈퇴 카드 경로를 확인했다. 새 [Light](assets/2026-11-03-nine-reverification/issue-03/runtime-light.png)·[Dark](assets/2026-11-03-nine-reverification/issue-03/runtime-dark.png) 1170×2532px 전체 캡처에서 Light 로고가 선명하고 테마 내부 15pt 그림이 20pt 슬롯에 들어가는지 다시 확인했다.
- Light 로고 자산의 SVG 포장 파일 해시는 Figma SVG와 다르지만 내부 8개 path가 각각 동일하고 asset catalog의 벡터 보존 옵션이 켜져 있다. 공지·알림 아이콘과 Dark 로고는 수정 범위 밖이며 실행에서 기존 모양을 유지한다.
- Figma 360×720의 예시 이름·광고 상태와 현 390×844 fixture가 달라 화면 전체 픽셀 일치는 주장하지 않는다. 이번 재검증의 production 변경은 없다.
