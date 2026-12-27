# 이미지형 이벤트 팝업 QA

[계획](../screens/2026-12-27-event-popup-plan.md) · [Figma 전체 화면 3643:2878](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X/필사?node-id=3643-2878) · [데스크톱 기준 캡처](2026-12-27-event-popup-figma.jpeg)

밝은 홈 360×720, 섹션 3643:2530, 이미지형 3643:3007. Figma 데스크톱 확대율 118%, 캡처 내 화면 경계 x411~729, y58~695. MCP는 재인증 필요. 목표 런타임은 iPhone 17 Pro iOS 26.5 밝은 모드다.

| 항목 | 기준 | 검증 상태 |
|---|---|---|
| 이미지 3643:3015 | 상단 320×310, 전체 탭 | 미검증 |
| 하단 3643:3008 | 경계선과 40 높이의 버튼 행, 양쪽 20 여백 | 미검증 |
| 팝업 3643:3007 | 320×350, 반경 8 | 미검증 |
| 조립 화면 3643:2878 | 화면 중앙, 배경 음영 | 미검증 |

전체 화면 최종 판정은 Blocked. 동일 조건의 전체 프레임 검증 전에는 통과로 처리하지 않는다.

## 1차 비교

[실행 전체 화면](2026-12-27-event-popup-round1.png)과 [Figma 전체 화면](2026-12-27-event-popup-figma.jpeg)을 나란히 확인했다. iPhone 17 Pro iOS 26.5, 밝은 모드, 402×874pt, 1206×2622px 전체 캡처다. 원본 캡처는 자르지 않았다. 로컬 home-dialog-wide는 가로로 긴 빨간 테스트 이미지이며 이벤트 소재가 아니다. 시스템 URL 실행과 숨김 저장은 UI 테스트에서 대체했다.

| 범위 | 관찰 | 조치 |
|---|---|---|
| 이미지 | 가로형 테스트 이미지는 여백이 생겨 실제 터치 영역이 줄 수 있음 | 이미지 로드 성공 후 버튼의 영역을 상단 전체로 확장 |
| 하단 | 왼쪽 ‘오늘 그만 보기’, 오른쪽 ‘닫기’ 동작 확인 | 두 경로 모두 별도 실행해 닫힘 확인 |
| 컨테이너 | 안전 영역 기준으로 중앙 정렬되어 화면 중앙보다 아래로 이동 | 이벤트형에서만 상하 안전 영역을 포함해 배치 |
| 전체 | 기준과 화면 크기, 홈 콘텐츠, 시스템 영역 및 이미지가 다름 | 동일 조건 최종 비교 보류 |

최초 일반 테스트 빌드에서 SessionPersistenceTests.swift와 TokenRefreshTests.swift의 기존 actor 격리 오류를 확인했다. 두 파일을 명령행 빌드 설정으로만 제외했다. 빌드 설정 파일에는 반영하지 않았다.

## 2차 비교 및 최종 판정

[실행 전체 화면](2026-12-27-event-popup-runtime.png)과 [전체 기준](2026-12-27-event-popup-figma.jpeg)을 나란히 확인했다. 1차와 같은 기기, 밝은 모드와 테스트 이미지를 사용했으며 전체 캡처를 유지했다.

| 범위 | 재검증 결과 |
|---|---|
| 이미지 | XCUITest에서 클릭 영역 320×310pt를 오차 1pt 이내로 검증했다. 좌상단 10% 지점 탭 후 계속 표시된다. 빨간 가로 띠는 테스트용 이미지다. |
| 하단 | ‘확인’ 없음, ‘닫기’와 ‘오늘 그만 보기’ 모두 표시 및 각각 닫힘 확인. 저장 호출과 늦은 응답은 Reducer 테스트에서 검증했다. |
| 컨테이너 | 이미지 중앙에서 아래로 20pt인 위치가 전체 화면 중심과 가로, 세로 모두 1pt 이내다. |
| 전체 | 최종 Blocked. 실제 행사 이미지, 같은 크기의 홈 화면 및 시스템 영역 대조, Figma MCP 재인증, 실기기 구글폼 연결 검증이 남았다. |

테스트 결과는 AppFeatureTests 27개, Swift Testing 3개 스위트 21개, EventPopupUITests 1개 전부 통과했다. 화면 테스트의 외부 이동은 모의 실행이다. 실제 운영 링크를 열거나 폼을 제출하지 않았다. [계획서](../screens/2026-12-27-event-popup-plan.md)의 명령에 아래 옵션을 사용했다.

```sh
-parallel-testing-enabled NO -disableAutomaticPackageResolution -skipPackageUpdates \
'EXCLUDED_SOURCE_FILE_NAMES=SessionPersistenceTests.swift TokenRefreshTests.swift'
```

## 12월 27일 19시 33분 추가 검증 · 외부 브라우저

**통과** — iPhone 17 Pro 시뮬레이터(iOS 26.5)에서 테스트 이미지의 좌상단 10% 위치를 눌렀다. Safari가 전면에 나타나고 [기획안의 실제 구글폼](https://docs.google.com/forms/d/e/1FAIpQLSf9aNVP7RTQwRWDdHmLUlz48lRY7YtFCyxEYXjZsIwsIw9vIQ/viewform?usp=dialog)에 ‘필사(fillsa) 캐릭터 이름을 지어주세요!’가 표시됐다. 앱 복귀 후 팝업이 남아 있고 닫기를 누르면 사라졌다. 입력과 제출은 하지 않았다. [Safari 전체 캡처](2026-12-27-event-popup-safari.png)

기존 49개 검사와 별개로 임시 XCUITest 1건을 실행했다. DEBUG 테스트 데이터에 기획안의 URL을 전달하고 실제 openURL을 사용했다. 테스트 종료 후 임시 코드를 제거하고 FiilsaApp.swift의 체크섬이 실행 전과 같음을 확인했다.

**최종 시각 검증 보류** — 운영 일반 팝업은 X-App-Version 1.0.14에서 30004 NOTICE, NONE, linkUrl null이다. Figma 데스크톱 전체 페이지의 ‘이벤트’ 검색 결과 15건은 공통 안내와 예시이며 ‘지어주세요’는 검색되지 않았다. 이미지로만 등록된 소재까지 배제할 수 없다. 최종 소재와 운영 EVENT 응답, 동일 조건 전체 프레임 비교, 실기기 검증은 남아 있다.
