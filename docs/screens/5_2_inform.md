# [알림] `5-2.inform`

## 2026-11-06 · 오전 9시 알림 미수신 QA

- [Notion 40ee639f 이슈별 계획 v1](2026-11-06-alert-nine-am-40ee639f-plan.md) · [HTML](2026-11-06-alert-nine-am-40ee639f-plan.html). 사용자 정정으로 2번 이슈는 이번 범위에서 제외했다. 코드·테스트 변경 없음. 실제 9시 미수신 원인은 미확정이다.

## 오늘의 필사 알림 토글

- 오전 9시에 발송
- 설정값은 기기별 로컬에 저장 (SharedPreferences / DataStore)
- iOS는 `UserNotifications`의 반복 로컬 알림으로 예약한다.
- iOS에서 토글 ON 시 알림 권한 상태를 확인하고, 미결정이면 시스템 권한 팝업을 요청한다.
- iOS에서 토글 OFF 시 예약된 오늘의 필사 알림을 취소한다.
- Figma 색상 기준
  - 화면·헤더 배경: 라이트 `#FFEFCC`, 다크 `#212121`
  - 알림 토글 섹션 배경: 라이트 `#FFF7E6`, 다크 `#424242`
  - 제목·설명 텍스트: 라이트 `#212121`, 다크 `#FFFFFF`
  - 켜진 토글: 트랙 `#5C65FF`, thumb `#FFFFFF`

### 푸시 알림 형식

| 항목 | 내용 |
|------|------|
| 타이틀 | 오늘의 필사 문장 |
| 내용 | {오늘 명언} - {저자} |

### iOS 구현 메모

- Android는 `DailyNotificationWorker` 실행 시점에 오늘 명언 API를 호출해 알림 내용을 구성한다.
- iOS의 단순 반복 로컬 알림은 트리거 실행 시점에 네트워크 API를 호출하지 않는다.
- 현재 iOS 구현은 매일 오전 9시에 고정 문구 `"오늘의 필사 문장을 확인해보세요."`를 표시한다.
- 오늘 명언 본문을 Android처럼 매일 동적으로 넣으려면 `BGTaskScheduler` 기반 백그라운드 갱신 또는 푸시 서버 방식이 추가로 필요하다.
- Firebase Cloud Messaging SDK와 APNs 등록 기반을 사용한다. 로그인 요청에는 가능한 경우 FCM 토큰과 동의 상태를 동봉하고, 이후 상태 변경은 아래 푸시 기기 등록 API로 동기화한다.
- 서버 푸시로 전환하기 전까지 알림 토글은 기존 로컬 반복 알림을 예약/취소한다.

### 푸시 기기 등록

```
PUT /api/v1/member-devices/push
```

**Request Body**

```json
{
  "deviceId": "기기별 UUID",
  "pushToken": "FCM registration token",
  "agreed": true
}
```

- Bearer 인증이 필요하다.
- 성공 응답 본문은 없으며 iOS 공통 `EmptyResponse`로 처리한다.
- `agreed`는 시스템 알림 권한이 허용되고, 이 화면의 알림 토글도 ON인 경우에만 `true`다.
- 호출 시점: 최초 권한 허용/거부 직후, 알림 토글 변경 직후, 로그인 성공 직후, FCM 토큰 갱신 시점이다.
- 로그인 전이거나 FCM 토큰이 아직 없으면 동기화를 보류하고, 로그인·앱 시작·토큰 갱신의 다음 기회에 재시도한다.

## 로컬 저장 항목 (DataStore)

| 키 | 설명 |
|----|------|
| `ALARM_KEY` | 알림 ON/OFF 설정 |
| `PERMISSION_REQUESTED` | 알림 권한 요청 여부 |
