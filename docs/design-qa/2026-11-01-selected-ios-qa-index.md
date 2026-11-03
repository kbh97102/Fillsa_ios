# 선택된 iOS QA 4건 · 독립 진행 색인

기준 브랜치: `stage` `2c99ab1`. 각 Notion page ID마다 설계·계획 버전, 승인, 구현, QA, 보고를 분리한다. 이 문서는 승인이나 완료 판정을 대신하지 않는다.

| 순서 | 이슈 | 단계 | 브랜치 / 계획 | QA / HTML 보고 |
|---|---|---|---|---|
| 1 | [Home 날짜 영역 좌우 스크롤](https://app.notion.com/p/Home-407e639fc7a48023a54fece5aa7bb156) `407e639f-c7a4-8023-a54f-ece5aa7bb156` | 계획 v1 승인·기능 통과·전체 화면 Figma Blocked | `codex/qa-20261101-home-date` · [Markdown](../screens/2026-11-01-home-date-scroll-407e639f-plan.md) · [HTML](../screens/2026-11-01-home-date-scroll-407e639f-plan.html) | [QA](2026-11-01-home-date-scroll-407e639f-qa.md) · [AS-IS/TO-BE](2026-11-01-home-date-scroll-407e639f-report.html) |
| 2 | [공유하기 화면](https://app.notion.com/p/408e639fc7a480d2a244f2918f3e034c) `408e639f-c7a4-80d2-a244-f2918f3e034c` | 독립 분석 대기 | 별도 설계·브랜치 예정 | 미착수 |
| 3 | [온보딩 화면 후속 요청](https://app.notion.com/p/3ffe639fc7a4805db27dc6ee06e671be) `3ffe639f-c7a4-805d-b27d-c6ee06e671be` | 독립 분석 대기 | 별도 설계·브랜치 예정 | 미착수 |
| 4 | [로그인 안내 문구 정렬](https://app.notion.com/p/3ffe639fc7a480b0b19cf56f597ddba9) `3ffe639f-c7a4-80b0-b19c-f56f597ddba9` | 독립 분석 대기 | 별도 설계·브랜치 예정 | 미착수 |

- 기존 `auth-refresh-stage` 워크트리에서 `stage` 점유를 해제했다. 이후 루트 작업 폴더가 별도로 `stage`를 체크아웃한 것이 Git 기록에서 확인된다. 기존 워크트리의 Xcode 관련 미커밋 변경은 `stash@{0}` (`preserve auth-refresh-stage local Xcode changes 2026-11-01`)에 저장했다. stash 번호는 이후 새 stash에 따라 달라질 수 있으므로 설명으로 찾는다.
- 이슈 1 계획 v1은 사용자 “v1 승인”으로 승인되었다. 다른 이슈의 선택은 해당 계획 승인을 뜻하지 않는다.
