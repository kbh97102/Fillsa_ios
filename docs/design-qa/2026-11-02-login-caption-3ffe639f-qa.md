# 로그인 안내 문구 Figma UI QA

## Reference

- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2438-4854
- Target frames/nodes: Light `2438:4854` / caption `2438:4857`; Dark `2438:6471` / caption `2438:6474`.
- Full-frame reference: [Light](assets/qa-login-caption-3ffe639f-20261102/figma-login-light.png), [Dark](assets/qa-login-caption-3ffe639f-20261102/figma-login-dark.png), 360×720pt, 전체 프레임.
- Runtime target: iPhone 17e / iOS 26.4.1, 390×844pt, Light/Dark 로그인 fixture. 추가 너비 검증은 별도 기록.
- Runtime full-frame capture: 수정 전 [Light](assets/qa-login-caption-3ffe639f-20261102/as-is-login-light.png), [Dark](assets/qa-login-caption-3ffe639f-20261102/as-is-login-dark.png), 전체 1170×2532px / 390×844pt.
- Crop boundaries: 두 기준 이미지 전체 360×720pt, 실행 이미지 전체 390×844pt. 자르지 않고 나란히 비교.
- Comparison method: AS-IS / Figma / TO-BE 전체 화면 side-by-side, 문구 위치는 컴포넌트별 대조.

## Component inventory

| Component | Figma node | Target state | Final result |
|---|---|---|---|
| 로그인 안내 문구 | `2438:4857`, `2438:6474` | Light/Dark, 1줄·2줄 | 미검증 |
| 로그인 전체 | `2438:4854`, `2438:6471` | Light/Dark | 미검증 |

## Validation rounds

수정 전 `LoginDarkModeUITests` Light/Dark 2건 통과, 0 실패 (`/tmp/fiilsa-qa-login-caption-as-is.xcresult`). 문구는 한 줄이며 외부 프레임의 `.leading` 때문에 내용의 좌측 시작점이 약 20pt다. 제보 기기와 동일한 중앙 정렬 깨짐은 iPhone 17e에서 크게 드러나지 않았다. 다른 기기 너비와 수정 후 비교는 계획 승인 후 기록한다. 최대 5회.

## Final assembled-screen result

- Result: 미검증.
