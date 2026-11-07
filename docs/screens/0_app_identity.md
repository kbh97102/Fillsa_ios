# 앱 아이콘과 iOS 홈 화면 이름

## Figma UI 기준

- Figma 파일: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. 사용자가 전달한 공통 리뉴얼 페이지 `2929:3720`, 이름 표기 대상 노드 [로고 `2929:3725`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-3725).
- [로고 기준 이미지](../design-qa/assets/2026-11-06-app-name-410e639f/figma-logo-2929-3725.png)는 180×150이며 `Fillsa` 철자를 보여준다. 제공된 Figma 페이지에는 iOS Springboard의 아이콘 아래 이름 라벨 전체 프레임은 없다. 사용자는 “ios만 따로 있지는않아 플랫폼 공통이야”라고 설명했다.
- [Notion 410e639f 제보 첨부](../design-qa/assets/2026-11-06-app-name-410e639f/notion-attachment.png)는 앱 아이콘 아래 `Fiilsa`로 표시된 기존 홈 화면 262×294px 크롭이다. Figma 기준 이미지 또는 현재 실행 캡처로 취급하지 않는다.
- 대상 표시 상태: 설치된 iOS 앱의 홈 화면 아이콘 아래 `Fillsa`; 앱 내부 로고·아이콘 그림과 Light/Dark 화면은 범위 밖. UI 상호작용 없음. 2026-11-07 App Library 시스템 검색과 [홈 아이콘 전체 캡처](../design-qa/assets/2026-11-06-app-name-410e639f/runtime-tobe-home-icon.png)에서 `Fillsa` 표시를 확인했다. 시스템 홈 화면 전체의 Figma 수용은 Blocked다.
- [이슈별 계획 v1](2026-11-06-app-name-410e639f-plan.md) · [HTML](2026-11-06-app-name-410e639f-plan.html) · [QA 기록](../design-qa/2026-11-06-app-name-410e639f-qa.md) · [AS-IS/TO-BE 보고](../design-qa/2026-11-07-app-name-410e639f-report.html).

### 컴포넌트 분해

| 컴포넌트 | Figma 범위 | 책임·상태 | 조립 위치 | 검증 상태 |
|---|---|---|---|---|
| 브랜드 이름 | `2929:3725` | `Fillsa` 철자 | 공통 로고 | Figma 철자·App Library·홈 아이콘 이름 확인 |
| 앱 아이콘 아래 라벨 | Figma 전체 프레임 없음 | 설치 앱 이름 표시 | iOS Springboard | 직접 캡처 통과; Figma 전체 대조 Blocked |
