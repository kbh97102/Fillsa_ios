# 2번 · 오전 9시 알림 미수신 · 계획 v1

## 선택·승인 기록

- Notion: [오전9시 알람 오지 않음](https://app.notion.com/p/9-40ee639fc7a480f8b78cc68b8b689b62), page ID `40ee639f-c7a4-80f8-b78c-c68b8b689b62`; 마지막 수정 2026-11-04 05:23 UTC.
- 플랫폼: iOS 및 Android. 이 계획은 **iOS만** 대상으로 한다. Notion 상태 `Not started`, 원문 우선순위 `높음`, 분류 `기능`.
- 선택·보류: 사용자의 “알림 미수신은 일단 보류”에 따라 수정하지 않았다. 2026-11-07 “2번의 이슈는 들어오면 안 돼” 정정으로 이번 iOS QA 실행 범위에서 **제외**했다. [QA 기록](../design-qa/2026-11-06-alert-nine-am-40ee639f-qa.md) · [HTML 계획](2026-11-06-alert-nine-am-40ee639f-plan.html).

## 문제와 근거

- Notion 본문 블록 0개, 페이지 댓글 1개. SooJi, 2026-11-04 05:23 UTC: “오늘 오전 9시 알림이 오지 않아서 확인 부탁드립니다”. 첨부 없음. 조회 시각: 2026-11-06 22시 KST경.
- 화면 계획 [5_2_inform.md](5_2_inform.md)는 토글 ON 시 iOS의 `UserNotifications` 반복 로컬 알림을 오전 9시에 예약하고 OFF 시 취소한다고 정한다. 현재 본문은 고정 문구다.
- 재현 조건: 알림 권한 허용, 앱 안의 알림 토글 ON, 다음 오전 9시 도달. 기대 결과는 알림 수신이다. 제보 기기의 권한·집중 모드·예약 목록·시각·앱 빌드는 제공되지 않았다.
- 현재 작업 환경에서 제보 시점의 기기와 오전 9시 미수신을 재현하지 못했다. 부팅된 iOS 26.4.1 시뮬레이터에는 앱이 설치되어 있지만 해당 앱의 `alarm_key` 저장값은 없어 제보 설정과 같지 않다. **제보 원인은 미확정**이다.

## AS-IS와 원인 분석

- 수정 전 리비전 `c11ac42568cc82d24a60bfbd6be2428ba1263870`, 작업 트리 변경 없음(첨부 보존과 계획 작성 전). 제보 시점 실행 캡처·알림 로그 없음.
- `NotificationPermissionClient.liveValue`는 `UNCalendarNotificationTrigger`의 시·분을 `9:00`, 반복을 `true`로 설정하고 `daily_quote_notification` 하나를 예약한다. 예약 전 같은 ID의 요청을 제거한다.
- `AlertFeature.alarmToggled(true)`는 권한과 예약 실패를 처리하며, 성공 후 로컬 `alarm_key`를 켠다. 반면 `SplashFeature.onAppear`의 최초 권한 허용 경로는 **예약하기 전에** `alarm_key=true`를 저장하고 예약 오류를 `try?`로 버린다. 재방문 경로도 예약 오류를 버린다. 따라서 예약 실패 시 토글은 ON인데 대기 중인 알림은 없을 수 있다. 이 실패 경로는 코드에서 확인되지만, Notion의 특정 미수신 원인인지는 확인되지 않았다.
- `PushRegistrationClient`는 FCM 토큰·동의 상태를 서버에 동기화한다. 서버 푸시 미발송 여부는 현재 증거가 없고, iOS의 9시 알림 기준 구현은 로컬 반복 예약이다.
- 기존 `SplashFeatureTests`는 화면 이동 분기만 확인한다. 권한 허용 후 예약 실패, 재실행 시 예약 복구, 토글과 예약의 일치 여부를 검사하지 않는다.

## 해결 설계 / TO-BE

1. **권장안:** `SplashFeature`의 최초 실행·재실행 두 경로에서 예약이 성공한 뒤에만 로컬 알림 설정을 ON으로 둔다. 실패 시 설정을 OFF로 기록하고 기존 알림을 취소한다. `AlertFeature`의 기존 토글 처리와 같은 상태 의미로 맞춘다. 화면 문구·레이아웃·알림 문구·시각은 바꾸지 않는다.
2. 앱 설정 토글은 사용자의 선택(`alarm_key`)을 나타내고 `NotificationPermissionClient`는 OS 권한·예약을 담당한다. Splash reducer의 effect가 권한 확인 → 예약 → 설정 저장 → 기존 푸시 동기화 순서를 조율한다. 새 domain/data 계약이나 새 TCA 상태·액션은 필요 없다.
3. 실패·경계: 권한 거부면 예약을 취소하고 OFF로 둔다. 예약 실패면 OFF로 둔다. 재시작 때 권한 허용·ON이면 재예약한다. 서버 동기화 실패는 기존 재시도 정책을 유지한다. 로컬 예약 성공이 실제 배너 노출을 보장하지 않으므로 OS 집중 모드와 실제 9시 전달은 별도 검증한다.
4. 대안인 FCM 전환은 서버 스케줄, 중복 발송 방지, 오프라인 정책을 바꿔야 하므로 이번 제보의 원인을 확인하기 전에는 범위가 크다. 예약 재시도를 무한 반복하는 방식은 오류를 숨길 수 있어 채택하지 않는다.
5. 이 수정은 3번 프로필 등 다른 선택 이슈와 코드를 공유하지 않는다. 13번 만료 팝업도 별도 이슈다.

## 변경 순서와 범위

1. `FiilsaTests/SplashFeatureTests.swift`: 예약 실패 시 ON이 되지 않는 경우와 재방문 실패를 재현하는 reducer 테스트를 추가한다. 기존 설정·권한 mock을 사용한다.
2. `Fiilsa/Presentation/Splash/SplashFeature.swift`: 두 예약 경로의 오류 처리와 설정 저장 순서를 고친다. TCA 관점에서 이는 Android ViewModel/MVI의 시작 이벤트 effect와 비슷하다. `UserNotifications` 호출은 기존 `@Dependency`(Hilt 주입에 대응)로 유지한다.
3. 필요할 때만 `NotificationPermissionClient.swift`의 예약 요청 검사에 작은 진단 기능을 추가한다. 추가 변경이 필요하면 구현 전 근거를 QA에 남긴다. 알림 토글 화면의 UI와 Figma 자산은 수정하지 않는다.
4. `docs/screens/5_2_inform.md`, 이 이슈의 QA 기록·HTML 보고서, `docs/development-progress.md`를 실제 결과로 갱신한다. Android 코드는 변경하지 않는다.

## 검증·완료 조건

- 실패 재현 테스트가 수정 전 실패하고 수정 후 통과해야 한다. 권한 거부, 최초 허용·예약 성공/실패, 재시작 ON·예약 성공/실패, OFF가 예약되지 않는 경계를 확인한다.
- `xcodebuild test -project Fiilsa.xcodeproj -scheme Fiilsa -destination 'platform=iOS Simulator,id=9B78ECEC-FE02-4E25-982B-B323D537030C' -only-testing:FiilsaTests/SplashFeatureTests -only-testing:FiilsaTests/AlertFeatureTests` 및 관련 회귀 검사를 실행한다.
- 실제 앱에서 권한 허용·토글 ON 후 대기 중인 요청의 ID, `UNCalendarNotificationTrigger` 다음 실행 시각, 권한 상태를 확인한다. 토글 OFF와 권한 거부 시 예약 없음도 확인한다. 가능한 범위에서 실제 오전 9시 전달을 확인한다.
- 다음 오전 9시 실제 기기 수신을 확인하지 못하면 **기능 검증 Blocked**로 보고하며 코드·시뮬레이터 검사만으로 Notion 제보 해결을 선언하지 않는다. 빌드 통과만으로도 완료로 표시하지 않는다.
- UI 변경은 없으므로 Figma 시각 검증은 이 이슈의 수정 범위에 없다. 알림 화면 UI 변경이 필요해지면 해당 Figma 파일 URL·노드 ID를 확보하고 별도 검토한다.

## 위험·복구·판단 사항

- 예약 실패 시 이전처럼 ON으로 보이던 토글이 OFF로 표시된다. 실패를 사용자에게 숨기지 않는 상태지만, 예기치 않은 일시적 OS 실패가 있으면 사용자가 다시 켜야 한다.
- 복구는 이 이슈의 `SplashFeature` 변경만 되돌리되 사용자의 로컬 알림 설정·기기 데이터를 삭제하지 않는다.
- 현재 제품 동작 결정 질문은 없다. 제보 당시 기기·권한·집중 모드와 실제 9시 전달 증거가 없다는 검증 제한이 남는다.
