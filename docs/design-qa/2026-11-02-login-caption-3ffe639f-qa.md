# 로그인 안내 문구 Figma UI QA

## Reference

- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2438-4854
- Target frames/nodes: Light `2438:4854` / caption `2438:4857`; Dark `2438:6471` / caption `2438:6474`.
- Full-frame reference: [Light](assets/qa-login-caption-3ffe639f-20261102/figma-login-light.png), [Dark](assets/qa-login-caption-3ffe639f-20261102/figma-login-dark.png), 360×720pt, 전체 프레임.
- Runtime target: iPhone 17e / iOS 26.4.1, 390×844pt, Light/Dark 로그인 fixture. 추가 검증: iPhone 17 Pro Max / iOS 26.4.1, 440×956pt 및 iPhone SE 3세대 / iOS 26.4.1, 375×667pt.
- Runtime full-frame capture: 수정 전 17e [Light](assets/qa-login-caption-3ffe639f-20261102/as-is-login-light.png), [Dark](assets/qa-login-caption-3ffe639f-20261102/as-is-login-dark.png), 전체 1170×2532px / 390×844pt. 수정 후 17e [Light](assets/qa-login-caption-3ffe639f-20261102/to-be-login-light-17e.png), [Dark](assets/qa-login-caption-3ffe639f-20261102/to-be-login-dark-17e.png), 전체 1170×2532px. 수정 후 17 Pro Max [Light](assets/qa-login-caption-3ffe639f-20261102/to-be-login-light-promax.png), [Dark](assets/qa-login-caption-3ffe639f-20261102/to-be-login-dark-promax.png), 전체 1320×2868px. 수정 후 iPhone SE 3세대 [Light](assets/qa-login-caption-3ffe639f-20261102/to-be-login-light-compact.png), [Dark](assets/qa-login-caption-3ffe639f-20261102/to-be-login-dark-compact.png), 전체 750×1334px.
- Crop boundaries: 두 기준 이미지 전체 360×720pt, 실행 이미지 전체 390×844pt. 자르지 않고 나란히 비교.
- Comparison method: AS-IS / Figma / TO-BE 전체 화면 side-by-side, 문구 위치는 컴포넌트별 대조.

## Component inventory

| Component | Figma node | Target state | Final result |
|---|---|---|---|
| 로그인 안내 문구 | `2438:4857`, `2438:6474` | Light/Dark, 1줄·2줄 | 부분 통과: 375pt에서 2줄, 390pt·440pt에서 1줄 중앙 정렬 확인. Figma와 같은 360pt 기기는 미검증 |
| 로그인 전체 | `2438:4854`, `2438:6471` | Light/Dark | Blocked: 기준 360×720pt와 실행 390×844pt/440×956pt 차이, 기존 비회원 버튼 차이 |

## Validation rounds

### 수정 전 재현

- `LoginDarkModeUITests` Light/Dark 2건 통과, 0 실패 (`/tmp/fiilsa-qa-login-caption-as-is.xcresult`). iPhone 17e 390×844pt 캡처에서 문구가 한 줄이며 왼쪽 시작점이 약 20pt다. 화면 중앙 이탈은 작은 편이다. Notion 1206×2622px [제보 첨부](assets/qa-login-caption-3ffe639f-20261102/notion-comment-1.png)에는 한 줄 문구가 중심에서 벗어난 상태가 보인다. 동일 실기기를 재현한 것은 아니다.
- 코드 원인: `LoginView`의 내부 `.multilineTextAlignment(.center)`와 외부 `.frame(maxWidth: .infinity, alignment: .leading)`이 서로 다른 정렬 책임을 가진다. 넓은 기기에서 내용 뷰가 왼쪽으로 배치될 수 있다.

### Round 1 · 승인 v1 수정 후

| Scope | Difference | Fix | Result |
|---|---|---|---|
| 안내 문구 Light `2438:4857` | 17e 수정 전 한 줄 문구의 좌우 여백이 다름 | 외부 확장 프레임을 `.center`로 변경 | 17e 수정 후 좌우 여백이 균형을 이룸. Figma는 360pt에서 두 줄이라 동일 줄바꿈 판정 불가. 부분 통과 |
| 안내 문구 Dark `2438:6474` | Light와 같은 외부 `.leading` 배치 | 동일한 한 줄 수정 | 17e Dark에서 중앙 정렬 확인. 부분 통과 |
| 넓은 기기 Light/Dark | 제보에서 다른 기기 폭 확인 요청 | 17 Pro Max 440×956pt 실행 | UI 테스트 각 1건 통과, 캡처에서 한 줄 문구의 중심 확인. 캡처 순간 일부 버튼 글자가 늦게 그려져 전체 프레임 판정 근거로 쓰지 않음 |
| 작은 기기 Light/Dark | Figma의 두 줄 줄바꿈이 다른 폭에서도 유지되는지 확인 필요 | iPhone SE 3세대 375×667pt 실행 | UI 테스트 각 1건 통과, 캡처에서 두 줄 모두 가운데 정렬 확인. Dark 버튼 글자는 캡처 순간 늦게 그려짐 |
| 조립 화면 Light/Dark | Figma 360×720pt에 비해 런타임 390×844pt이고 기존 회원 전용 정책에 따라 비회원 버튼 없음 | 이번 문구 범위 외 | 전체 화면 Blocked. status bar·하단 공간·버튼 구성도 다름 |

비교는 원본 비율을 유지한 전체 프레임 side-by-side이며 crop은 없다. 문구, 글꼴 크기, 배경 색, 로고, 버튼, 약관을 확인했다. 17e Light/Dark는 수정 전후 문구의 수평 위치만 바뀌고 버튼·약관 순서는 유지됐다. 추가 수정 차수는 실행하지 않았다. Pro Max 캡처의 일시적인 버튼 글자 누락은 화면 로딩 안정화 전 캡처로 보이며 이번 범위의 수정 성과로 기록하지 않는다.

## Functional verification

| Procedure | Time | Result | Evidence |
|---|---|---|---|
| 로그인 Light/Dark UI fixture, iPhone 17e | 2026-11-02 | 2건 통과, 0 실패 | `/tmp/fiilsa-qa-login-caption-to-be-17e.xcresult` |
| 같은 UI fixture, iPhone 17 Pro Max | 2026-11-02 | 2건 통과, 0 실패 | `/tmp/fiilsa-qa-login-caption-to-be-promax.xcresult` |
| 같은 UI fixture, iPhone SE 3세대 | 2026-11-02 | 2건 통과, 0 실패; 2줄 문구 중심 확인 | `/tmp/fiilsa-qa-login-caption-to-be-compact.xcresult` |
| 실기기/실계정 OAuth | 미실행 | 미검증, 이 문구 수정과 별개 | 없음 |

## Final assembled-screen result

- Full-frame reference/capture comparison: Figma Light/Dark 360×720pt와 17e Light/Dark 390×844pt를 전체 프레임으로 나란히 확인. Pro Max 440×956pt와 SE 375×667pt는 각각 1줄·2줄 문구 중심의 보조 확인.
- Final runtime capture: 17e Light/Dark TO-BE 이미지 링크 위 참조.
- Result: **Blocked**. 문구 컴포넌트는 적용된 기기에서 부분 통과하나 전체 Figma 화면 수용은 하지 않는다.
- Remaining differences: 서로 다른 프레임 크기(360×720pt 기준과 375×667pt/390×844pt/440×956pt 실행), 기존 회원 전용 결정으로 비회원 버튼 미표시, 실행 기기별 status bar·하단 공간 차이. Figma와 같은 크기·상태에서 최종 재검증이 필요하다.
- HTML 보고서: [AS-IS/TO-BE](2026-11-02-login-caption-3ffe639f-report.html). 브라우저 도구를 사용할 수 없어 HTML의 넓은/좁은 화면 시각 점검은 미실시, 상대 링크·이미지 존재는 정적 점검한다.
