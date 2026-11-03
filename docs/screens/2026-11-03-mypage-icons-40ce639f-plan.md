# 3번 · My Page 메뉴 아이콘·Light 로고 · 계획 v1

## 선택·승인 기록

- Notion: [마이페이지 > 메뉴 이모티콘 크기 통일](https://app.notion.com/p/40ce639fc7a4804a9d3cd4597ff8c6f2) (`40ce639f-c7a4-804a-9d3c-d4597ff8c6f2`). 2026-11-02 08:13 UTC 마지막 수정, 2026-11-03 재조회. 댓글 0건.
- 단계: 수정·검증·보고 v1 완료, 전체 화면 시각 수용은 Blocked. 사용자는 2026-11-03 “나머지도 순차적으로 바로 진행해줘 한번에 보고서 받아볼게”라고 3~9번의 순차 진행을 요청했다. 이 계획의 Markdown·HTML 링크를 수정 전에 전달했다.
- 범위: My Page의 테마 메뉴 그림 크기와 Light 상단 로고 자산만. 화면 구조·문구·테마 동작·Dark 로고·Notion 상태는 변경하지 않는다.

## 원문·기준·AS-IS

- Notion 원문: “테마가 유달리 큰것 같은 =,,=”와 “(추가) 상단 Fillsa 로고 이미지가 깨지고 있습니다! 수정요청드립네다 → 다크버전은 안깨지고 있슴다.” [제보 AS-IS](../design-qa/assets/2026-11-03-mypage-icons-40ce639f/notion-as-is.png), [제보 TO-BE](../design-qa/assets/2026-11-03-mypage-icons-40ce639f/notion-to-be.png).
- Figma 파일: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X · 회원 화면 Light [2929:11031](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-11031), 360×720 전체 프레임 [PNG](../design-qa/assets/2026-11-03-mypage-icons-40ce639f/figma-2929-11031.png). 로고 `2929:11034`/`2929:11035`, 테마 메뉴 `2929:11085`, 아이콘 틀 `2929:11087` 20×20, 내부 그림 `2929:11088` 15×15. Figma에서 Dark 로고 변경은 요구되지 않는다.
- 현재 `MyPageItem`은 모든 `MyPageIcon`을 20×20pt로 표시한다. 테마 자산의 SVG viewBox는 15×15이므로 실제 그림이 20×20으로 확대된다. `icn_top_logo.png`는 64×30px **1x만** 있어 64×30pt 표시의 2x/3x 픽셀 밀도가 부족하다. Dark 로고는 SVG다. 이는 코드·자산의 확인된 차이이며 현재 실행 화면 재현과 구분한다.
- 시작 기준은 `stage be3d680`; 1·2번 작업 변경이 작업 트리에 있다. 3번 수정은 독립 파일과 문서로 구분한다.

## 해결 설계

1. `MyPageItem`의 20×20 아이콘 슬롯은 유지한다. `MyPageIcon`의 `.theme`만 내부 그림을 15×15pt로 배치하고 슬롯 중앙에 놓는다. Figma의 20×20 틀·15×15 그림에 대응한다. `MyPageFeature` 상태·액션은 바뀌지 않는다.
2. Figma 로고 `2929:11035`의 SVG를 로컬 asset catalog의 Light 자산으로 사용한다. 벡터 보존 설정을 넣어 2x/3x에서 재래스터화되게 한다. `MyPageView`의 64×30pt 위치와 Dark SVG는 유지한다. 이미지 자산은 Android `res/drawable`에 가까우며, SwiftUI의 `Image`는 Compose `Image` 역할이다.
3. 대안인 3x PNG는 크기별 래스터 자산 관리가 필요하고 확대 시 다시 흐려질 수 있다. 원본 Figma SVG를 보존하는 편이 이 문제에 적합하다. 별도 네트워크 자산 로딩은 하지 않는다.

## 변경 순서

1. 현재 stage 빌드의 My Page Light 전체 화면을 Simulator에서 확보하고 Notion 첨부와 구분한다. 접근 실패 시 그 사실을 기록한다.
2. 화면 문서 `5_mypage.md`에 Figma URL·노드·기준 이미지·컴포넌트·상태·QA 링크를 기록한다.
3. `MyPageIcon.swift`의 테마 내부 크기와 `icn_top_logo.imageset`의 로고 자산만 수정한다.
4. Light/Dark My Page를 다시 빌드·실행하고 메뉴 세 아이콘과 로고를 Figma 기준/전후 화면과 비교한다. 하위 아이콘·로고부터 조립 화면까지 최대 5차. 실행 캡처가 없으면 시각 검증은 `Blocked`.
5. 독립 QA Markdown, AS-IS/TO-BE HTML, 진행 문서를 실제 결과로 작성한다. 보고 직전 Notion 원문·댓글을 다시 읽는다.

## 수용·한계

- 테마 그림이 Figma의 15×15pt와 일치하고 공지·알림의 20×20 슬롯 정렬은 유지된다. Light 로고가 Figma SVG 형상과 64×30pt 배치로 출력되고 Dark 로고 회귀가 없어야 한다.
- Figma 360×720과 현재 Simulator 390×844는 기기 크기가 다르다. 같은 크기·상태의 전체 프레임 비교가 불가능하면 구성요소 부분 통과만 기록하고 화면 전체를 완료로 표시하지 않는다.
- Notion 상태와 다른 이슈 코드는 변경하지 않는다.
