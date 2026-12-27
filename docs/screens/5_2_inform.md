# [알림] `5-2.inform`

## 2026-11-06 · 오전 9시 알림 미수신 QA

- [Notion 40ee639f 이슈별 계획 v1](2026-11-06-alert-nine-am-40ee639f-plan.md) · [HTML](2026-11-06-alert-nine-am-40ee639f-plan.html). 사용자 정정으로 2번 이슈는 이번 범위에서 제외했다. 코드·테스트 변경 없음. 실제 9시 미수신 원인은 미확정이다.

## 오늘의 필사 알림 토글

- 서버가 오전 9시 발송을 담당하며 iOS는 기기별 설정을 UserDefaults에 저장한다.
- iOS에서 토글 ON 시 알림 권한 상태를 확인하고, 미결정이면 시스템 권한 팝업을 요청한다.
- iOS에서 토글 OFF 시 서버에 수신 거부를 동기화한다.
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

- 2026-12-27부터 앱 시작 시 기존 `daily_quote_notification` 반복 예약을 제거하고 새 로컬 알림은 예약하지 않는다.
- 서버는 FCM `notification.title`과 `notification.body` 또는 APNs `aps.alert`에 표시할 내용을 담는다. 데이터 전용 메시지는 표시하지 않는다.
- 앱 사용 중에는 시스템 배너와 알림 목록 표시를 요청하고, 백그라운드와 종료 상태에서는 iOS가 표시한다.
- Firebase Cloud Messaging SDK와 APNs 등록 기반을 사용한다. 로그인 요청에는 가능한 경우 FCM 토큰과 동의 상태를 동봉하고, 이후 상태 변경은 아래 푸시 기기 등록 API로 동기화한다.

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

## 로컬 저장 항목 (UserDefaults)

| 키 | 설명 |
|----|------|
| `ALARM_KEY` | 알림 ON/OFF 설정 |
| `PERMISSION_REQUESTED` | 알림 권한 요청 여부 |
