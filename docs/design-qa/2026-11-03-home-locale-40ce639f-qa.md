# 4번 · Home 한영 전환 터치 영역 Figma UI QA

## Reference

- Notion: [Home > 한영변환 버튼 클릭반경 확대요청](https://app.notion.com/p/Home-40ce639fc7a4804981e2f4b81e2c775d), `40ce639f-c7a4-8049-81e2-f4b81e2c775d`. 원문 3문단, [스위치 표시 첨부](assets/2026-11-03-home-locale-40ce639f/notion-attachment.png), 댓글 0건(첫 조회).
- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X
- 전체 기준: Light `2929:13556` 360×821 [PNG](assets/2026-11-03-home-locale-40ce639f/figma-home-light-2929-13556.png) (루트·status bar·3탭·광고 포함), Dark `3039:26518` [기존 PNG](assets/home-figma-2929-9603/2026-09-07/figma-dark-3039-26518-default.png).
- 컴포넌트: 스위치 `2929:13611` 60×28 [PNG](assets/2026-11-03-home-locale-40ce639f/figma-locale-2929-13611.png), 카드 `2929:13642`, 사이 4pt.
- 실행 대상: iPhone 17e / iOS 26.4.1 Simulator, 390×844pt, Home fixture. [수정 전 Light 전체](assets/2026-11-03-home-locale-40ce639f/runtime-asis-light-full.png), [수정 후 Light 전체](assets/2026-11-03-home-locale-40ce639f/runtime-tobe-light-full.png). 둘 다 1170×2532px, crop 없음.
- 비교 방법: HTML 보고서의 AS-IS/Figma/TO-BE 나란히 비교. Figma 360×821과 실행 390×844의 차이를 보존하며 스위치 보이는 크기·카드 간격을 논리 pt로 부분 비교한다.

## AS-IS 재현

- `HomeLocaleSwitch`의 보이는 Button은 60×28pt. `HomeQuoteCard`는 4pt 아래에 있다. 2026-11-03 수정 전 새 UI 테스트에서 스위치 왼쪽 6pt를 탭하자 `home.localeSwitch`가 사라지고 `typing.locale`이 나타났다. 즉, **필사 입력 화면으로 이동하는 제보를 현재 stage에서 재현**했다. `/tmp/Fiilsa-QA4-red.xcresult` 1건 실패.
- Android 화면/자산은 iOS UI 판단에 사용하지 않았다.

## Component inventory

| 컴포넌트 | Figma 노드 | 목표 | 상태 |
|---|---|---|---|
| 스위치 캡슐 | `2929:13611` | 보이는 60×28pt, 한/A·색 유지 | 수정 후 부분 통과: Light 캡처 |
| 보이지 않는 탭 영역 | Figma 시각 레이어 없음, Notion 터치 확대 요청 | 좌우 +8, 위 +12, 아래 +4pt; 카드와 비중첩 | Light/Dark 좌표 테스트 통과 |
| 명언 카드 | `2929:13642` | 카드 내부 탭 필사 이동 | Light/Dark 좌표 테스트 통과 |
| 전체 Home | `2929:13556`/`3039:26518` | 전체 화면 | Blocked 예상: 기기·데이터 상태 차이 |

## Validation rounds

### Round 1 · contentShape 확장만 적용

| 범위 | 차이 | 수정 | 결과 |
|---|---|---|---|
| 스위치 왼쪽 6pt | 터치 시 입력 화면 이동 | Button `contentShape` 경로를 프레임 밖으로 확장, 안내 행 `zIndex` 상향 | 실패. Button 바깥 hit test가 확장되지 않아 입력 화면 이동 지속. `/tmp/Fiilsa-QA4-green1.xcresult` 1건 실패. |

### Round 2 · 버튼 실제 탭 영역 확대

| 범위 | 차이 | 수정 | 결과 |
|---|---|---|---|
| 스위치 왼쪽 6pt·아래 2pt | 첫 수정에서 입력 화면 이동 | Button 라벨에 좌우 8/위 12/아래 4pt 투명 padding과 직사각형 hit shape, 바깥 음수 padding으로 화면 배치 유지 | Light 좌표 테스트 통과. `/tmp/Fiilsa-QA4-green2.xcresult` 1건 통과. |
| 카드 내부 | 스위치 확장이 카드 탭을 가로채지 않아야 함 | 아래쪽은 4pt만 확장 | 카드 중앙 탭으로 필사 화면 이동 통과. |
| 보이는 스위치·조립 | Figma 60×28와 4pt 간격 유지 | 투명 영역만 확대 | 수정 후 Light 전체 캡처에서 보이는 위치·형상 변화 없음. 전체 프레임은 크기·fixture 차이로 Blocked. |

### Round 3 · Light/Dark 동일 좌표 회귀

- `/tmp/Fiilsa-QA4-final.xcresult`: UI 테스트 1건(내부 Light/Dark 2회) 통과, 0 실패. 스위치 왼쪽 6pt에서 `kor → eng`, 아래 2pt에서 `eng → kor`, 두 탭 후 Home 유지, 카드 내부 탭 후 필사 화면 이동을 두 테마에서 확인했다.
- [Dark 전체 캡처](assets/2026-11-03-home-locale-40ce639f/runtime-tobe-dark-full.png)는 XCTest 보존 첨부를 복사한 1170×2532px 원본이다. [첨부 manifest](assets/2026-11-03-home-locale-40ce639f/xctest-final/manifest.json)에 장치와 시각을 기록한다. Light/Dark 모두 스위치 캡슐과 카드의 보이는 배치는 유지된다.
- `git diff --check` 통과. 전체 Figma 비교는 프레임·데이터 상태 차이로 Blocked.

## Final assembled-screen result

- 전체 프레임 Figma 시각 수용: **Blocked**. Figma 360×821과 Simulator 390×844, 날짜·문장·질문·광고 상태가 달라 같은 상태 전체 화면 Pass를 증명할 수 없다.
- 기능 좌표 테스트와 스위치·카드 시각 부분 결과는 독립 판정한다.
- Notion 상태 변경 없음.

## 2026-11-03 후속 재검증 · Round 4

- 현재 `stage` 병합 커밋 `9a59c73`에서 Home UI 전체 20건 중 19건 통과, 1건 실패. 실패한 스트릭 tooltip 화살표 테스트는 [2026-10-11 기록](2026-10-11-member-only-qa.md)에 같은 82pt 대 90.33pt 차이로 이미 남아 있다. 스위치의 기존 좌·하단·카드 내부 테스트는 통과했다.
- 경계 테스트에 오른쪽 6pt와 상단 좌표를 추가했다. 첫 상단 좌표는 `home.quoteCard`의 접근성 프레임 시작점을 보이는 카드 상단으로 오인해 스위치 상단보다 약 20pt 위를 눌렀다. 실제 카드 그림은 접근성 프레임보다 약 14pt 아래에서 시작한다. 따라서 첫 실패(`/tmp/Fiilsa-Reverify-04-edges.xcresult`)는 제품 결함의 증거가 아니다.
- `home.localeSwitch`의 접근성 프레임 `(304.33, 141, 73.67, 45)`와 카드 프레임 `(20, 173.33, 350, 176)`을 확인했다. 보이는 스위치 상단은 약 153pt다. 상단 좌표를 카드 접근성 프레임 상단 -25pt, 곧 보이는 스위치 상단 -6pt로 고쳤다. 원래 제품 코드에서 Light/Dark 모두 좌·우·상·하단 전환, 카드 안쪽 필사 이동을 통과했다(`/tmp/Fiilsa-Reverify-04-original-corrected.xcresult`). 임시 제품 레이아웃 수정은 되돌렸다.

## 2026-11-06 · 11월 4일 재제보 확인

- Notion 페이지·댓글을 2026-11-06 13:22 UTC 재조회했다. SooJi가 2026-11-04 13:41 UTC “아직 iOS 에 적용되지 않은 것으로 보여 확인 부탁드립니다!”라고 적었다. 14:04 UTC의 두 번째 댓글은 Android에서 터치 반경은 반영됐고 “한영변환 토글 컬러가 디자인과 달라용”이라고 적는다. 본문 3문단·이미지 1개, 댓글 2건, `has_more=false`다. 두 댓글은 기존 11월 3일 보고 이후의 요구다.
- 현재 HEAD `c11ac42`에서 Home은 `HomeLocaleSwitch(selected: $selectedLocale, expandsHomeHitArea: true)`를 사용한다. 버튼 라벨의 투명 padding은 왼쪽·오른쪽 8pt, 위 12pt, 아래 4pt이고 외부 음수 padding이 보이는 배치를 보존한다. 동일 컴포넌트를 쓰는 필사·문장 상세의 기본 호출에는 확장 옵션을 전달하지 않는다. 이번 재검증에서 제품 코드는 바꾸지 않았다.
- iPhone 17e / iOS 26.4.1: `HomeUITests.testLocaleSwitchEdgeHitAreaDoesNotOpenTyping` 1건 통과. 테스트 내부의 Light/Dark 좌·우·상·하단 탭은 언어를 바꾸고 Home을 유지했으며 카드 안쪽 탭은 필사 입력으로 이동했다. [Light 전체](assets/2026-11-06-recheck-17e/31DC34E5-F433-4D17-AAC1-27B60E413291.png)·[Dark 전체](assets/2026-11-06-recheck-17e/E17E38D5-D2AD-4D6A-8D8F-F2D055CF660E.png), [manifest](assets/2026-11-06-recheck-17e/manifest.json), `/tmp/Fiilsa-QA-20261106-recheck-17e.xcresult`.
- iPhone SE 3세대 / iOS 26.4.1: 같은 테스트 1건 통과, Light/Dark 경계·카드 탭을 확인했다. [Light 전체](assets/2026-11-06-home-compact/22F72B71-500E-497B-94E4-53D09BF53745.png)·[Dark 전체](assets/2026-11-06-home-compact/80345BC2-552A-4032-BFCD-37B1E351A2BC.png), [manifest](assets/2026-11-06-home-compact/manifest.json), `/tmp/Fiilsa-QA-20261106-home-compact.xcresult`.
- 현재 Figma Home 스위치 `2929:13611`을 11월 6일 다시 추출했다. PNG SHA-256은 저장된 11월 3일 [기준 이미지](assets/2026-11-03-home-locale-40ce639f/figma-locale-2929-13611.png)와 동일하고, 둘 다 노란 캡슐이다. 현재 Home 런타임 캡슐도 노란색이다. 따라서 이 Home 노드와 현재 iOS 화면 사이의 색 차이는 확인되지 않았다. 색 댓글은 Android를 직접 언급하므로 이번 iOS Home 수정 범위로 확대하지 않는다.
- 제보 기기의 실제 빌드 번호·기종·탭 좌표는 제공되지 않아 “iOS에 아직 미적용”의 배포본 원인은 확정하지 못했다. 기능 좌표는 현재 소스의 두 기기에서 통과했지만 Figma 전체 화면 360×821과 실행 화면 크기·데이터 차이로 조립 화면 최종 수용은 계속 `Blocked`다. Notion 상태·본문·댓글은 변경하지 않았다.
