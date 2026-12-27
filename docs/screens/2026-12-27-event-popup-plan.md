# 이미지형 이벤트 팝업 작업 계획

2026-12-27 기준 설계안. 대상은 iOS 공통 팝업이다. 행사 기간은 2026-12-30~2027-01-13이다. 기능 구현과 제한된 시뮬레이터 검증을 진행했다. [QA 기록](../design-qa/2026-12-27-event-popup-qa.md)에 실제 결과와 미검증 범위를 구분한다.

## 사용자 흐름과 결정 사항

[기획안](https://github.com/fillsa-team/fillsa-wiki/blob/main/raw/app/작업/팝업%20내%20이벤트%20참여%20버튼%20추가.md)의 참여 경로는 이벤트 이미지 전체를 탭해 서버가 지정한 구글폼을 여는 방식으로 계획한다. 별도 ‘확인’ 버튼은 제외한다. 고정하는 범위는 팝업 틀이며 이미지, 참여 URL, 행사 노출 기간은 서버가 관리한다고 가정한다.

| 상황 | 계획한 동작 |
|---|---|
| EVENT 이미지 로드 성공, EXTERNAL, 유효한 HTTPS 링크 | 이미지 전체를 한 번 탭하면 시스템에 URL 열기를 요청한다. 하단 버튼은 탭 영역에서 제외한다. |
| 열기 요청 처리 중 | 같은 이미지의 추가 탭을 무시한다. 별도 스피너나 안내 문구는 추가하지 않는다. |
| URL 열기 성공 또는 실패 | 팝업을 유지하고 잠금만 푼다. 실패 시 재시도할 수 있다. 성공은 시스템이 URL을 수락했다는 의미이며 폼 제출 여부는 알 수 없다. |
| 오늘 그만 보기 | 기존 저장소에 현재 popupSeq를 기록하고 다음 팝업으로 이동한다. 다음 날 첫 조회 시 기기 달력 기준으로 초기화한다. |
| 닫기 또는 기존 배경 탭 | 숨김 기록 없이 다음 팝업으로 이동한다. |
| 링크 누락, NONE, DEEPLINK, 미지원 값, 유효하지 않은 주소 | 열기 요청 없이 기존 콘텐츠를 표시한다. |
| 이미지 없음, 로딩 중, 로딩 실패 | 텍스트형 또는 기존 대체 화면을 유지한다. 빈 영역을 탭해도 이동하지 않는다. |
| NOTICE 또는 VERSION_UPDATE | 기존 표시와 우선순위를 유지한다. 이번 범위에서는 링크가 있어도 열지 않는다. |

진행 요청에 따라 폼을 열어도 팝업을 유지하고 EVENT에 한정한다. Swagger의 링크 설명은 공통이며 팝업 종류별 제한은 명시하지 않는다. 기존 앱은 링크를 처리하지 않으므로 행사 푸시 전 업데이트하지 않은 사용자에 대한 참여 경로도 운영팀과 확인한다.

## Figma UI 기준

- [Modal_CaseA/B 섹션 3643:2530](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X/필사?node-id=3643-2530)과 [Modal_CaseB-img 3643:3007](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X/필사?node-id=3643-3007)을 Figma 데스크톱에서 확인했다. 320×350, 모서리 반경 8의 위젯 홍보 예시다. [화면 노출 예시 3643:2878](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X/필사?node-id=3643-2878)는 밝은 홈 360×720, 이미지형 표시 상태다. 행사 최종 이미지는 미수령이다.
- [전체 기준 이미지](../design-qa/2026-12-27-event-popup-figma.jpeg)와 [QA 기록](../design-qa/2026-12-27-event-popup-qa.md). MCP는 재인증이 필요하여 데스크톱에서 확보했다. [UI 절차](../ui-redesign-workflow.md)에 따른 최종 검증은 보류한다.

| 구성 요소 | 기준 및 책임 | 조립 위치 | 검증 |
|---|---|---|---|
| img | 3643:3015, 320×310 이미지. ‘자세히 보기’ 등 참여 안내는 전달받은 이미지에 포함하며 앱에서 중복 렌더링하지 않는다. | 이미지형 상단 | 데스크톱 확인 |
| 하단 동작 | 3643:3008, 경계선 포함 320×41. ‘오늘 그만 보기’와 ‘닫기’를 별도 터치 영역으로 구현한다. | EVENT 이미지형 하단 | 데스크톱 확인 |
| 팝업 컨테이너 | 이미지 경계, 모서리, 하단 배치 및 이미지 비율을 확인한다. | GeneralPopupView | 미검증 |
| 전체 화면 | 배경 음영, 중앙 정렬, 안전 영역, 홈 화면과의 조합을 확인한다. | AppView | 기준 확보 |

## 1. API 응답과 호환성

[일반 팝업](https://api.fillsa.com/fillsa/docs/swagger-ui/index.html?urls.primaryName=v1#/popup-controller/generalPopup)과 [버전 팝업](https://api.fillsa.com/fillsa/docs/swagger-ui/index.html?urls.primaryName=v1#/popup-controller/versionUpdatePopup)은 동일한 PopupResponse를 사용한다. 두 요청 모두 인증 토큰 없이 기존 APIClient가 X-App-Version을 보낸다.

| 2026-12-27 운영 조회, 앱 버전 1.0.14 | 확인한 결과 |
|---|---|
| GET /api/v1/popups/general | 200, popupSeq 30004, NOTICE, 이미지 있음, NONE, linkUrl null |
| GET /api/v1/popups/version-update?currentVersion=1.0.14 | 200, 본문 길이 0 |

실제 EVENT 응답은 확인되지 않았다. 테스트에서는 고정된 예시 JSON을 사용한다. 배포 전 서버에 EVENT, EXTERNAL, 최종 HTTPS 폼 주소, 이미지 주소, 새 popupSeq가 설정됐는지 확인한다. 기존 번호를 재사용하면 당일 숨김에 걸릴 수 있다.

현재 `APIClient.send`는 빈 200을 전송 단계에서 허용한 뒤 JSON 디코딩에서 실패한다. `GeneralPopupFeature.loadIfNeeded`가 일반/버전 조회를 각각 처리하므로 버전 응답이 비어도 먼저 받은 이벤트는 남는다. 이번 작업은 이 경로를 회귀 테스트한다. 모든 API의 빈 응답 정책을 바꾸거나 오류 전체를 정상 응답으로 변환하지 않는다.

### Fiilsa/Domain/Responses/CommonResponses.swift

파일 상단에 `import Foundation`을 추가하고 PopupResponse에 다음 두 필드를 추가한다. 이전 응답의 누락 및 null과 호환하고 알 수 없는 문자열도 읽는다. 기본값이 있는 let 프로퍼티는 자동 디코딩에서 제외될 수 있어 기본값을 두지 않는다. `GeneralPopupView.swift`의 기존 미리보기 생성자에 `linkType: nil, linkUrl: nil`을 명시한다.

```swift
let linkType: String?
let linkUrl: String?
```

동일 파일의 PopupResponse 확장에 URL 검증을 둔다. 서버의 대소문자 키를 유지하고 URL 문자열을 임의로 고치지 않는다. EVENT 한정 정책은 화면 기능에서 적용한다.

```swift
extension PopupResponse {
    var externalImageURL: URL? {
        guard linkType == "EXTERNAL",
              let linkUrl,
              let url = URL(string: linkUrl, encodingInvalidCharacters: false),
              url.scheme?.lowercased() == "https",
              let host = url.host, !host.isEmpty,
              url.user == nil, url.password == nil
        else { return nil }
        return url
    }
}
```

`APIEndpoint`, `DefaultCommonRepository`, `CommonClient`, `HiddenPopupClient`와 `AppView`의 기존 연결을 재사용한다. 행사 전용 API, 날짜 비교, 고정 폼 주소, 새 저장소를 추가하지 않는다.

## 2. Fiilsa/Presentation/Common/GeneralPopupFeature.swift

Android MVI에서 ViewModel이 이벤트를 받아 상태와 외부 작업을 관리하듯 TCA의 Reducer가 현재 팝업을 검사하고 URL 열기를 실행한다. 설치된 swift-dependencies 패키지의 openURL을 주입하면 테스트에서 호출 횟수와 전달 주소를 검증할 수 있다. SwiftUI 화면에서 직접 열어도 되지만 이 경우 중복 탭 검증이 화면 테스트에 의존한다.

State에 아래 값을 추가한다. 권한 판단은 표시와 탭 처리에서 같은 계산 프로퍼티를 사용한다.

```swift
var openingPopupSeq: Int?

var eventDestination: URL? {
    guard let popup = currentPopup, popup.popupType == "EVENT",
          let image = popup.imageUrl, !image.isEmpty
    else { return nil }
    return popup.externalImageURL
}
```

Action과 의존성에 각각 추가한다.

```swift
case imageTapped(seq: Int)
case openFinished(seq: Int)
```

```swift
@Dependency(\.openURL) private var openURL
```

Reduce의 switch에 다음 분기를 추가한다. 화면에서 URL 자체를 넘기지 않으므로 이전 팝업의 탭이 새 팝업의 링크를 열 수 없다.

```swift
case let .imageTapped(seq):
    guard state.currentPopup?.popupSeq == seq,
          state.openingPopupSeq == nil,
          let url = state.eventDestination
    else { return .none }
    state.openingPopupSeq = seq
    return .run { [openURL] send in
        await openURL(url)
        await send(.openFinished(seq: seq))
    }

case let .openFinished(seq):
    guard state.openingPopupSeq == seq else { return .none }
    state.openingPopupSeq = nil
    return .none
```

- `.loaded`와 `.nextPopup`에서 현재 항목을 교체할 때 openingPopupSeq를 nil로 초기화한다. 이전 요청의 완료가 다른 번호의 잠금을 풀지 않게 한다. 기존 로그아웃 시 AppFeature가 전체 팝업 상태를 초기화한다.
- 성공과 실패 모두 유지하는 안이므로 결과값을 저장하지 않는다. 성공 시 닫기로 결정하면 완료 액션에 Bool을 전달하고 현재 번호가 일치하는 성공 건만 다음으로 보낸다. 어느 경우에도 자동으로 오늘 숨김을 저장하지 않는다.
- 중복 방지는 시스템 요청이 처리되는 동안 적용한다. 앱 복귀 뒤 사용자가 다시 눌러 참여할 수 있다. `hasLoaded`는 기존대로 유지하고 복귀 시 팝업 재조회를 추가하지 않는다.
- 기존 `.dismissToday`는 비동기 저장 뒤 무조건 `.nextPopup`을 보낸다. 저장 중 닫기 연타로 다음 항목까지 건너뛰는지 테스트하고 재현되면 완료 액션에 원래 seq를 실어 현재 항목과 일치할 때만 넘긴다.

## 3. Fiilsa/Presentation/Common/GeneralPopupView.swift

1. 이미지형 EVENT는 `eventDialog`로 분리한다. 나머지 유형은 기존 `shouldShowImageOnly`와 `imageOnlyDialog`, `noticeDialog`를 유지한다.
2. `AsyncImage`의 성공 분기에서만 아래처럼 이미지에 동작을 연결한다. 이미지가 로딩되거나 실패한 영역과 하단 버튼에는 링크를 붙이지 않는다. 이미지가 바뀌면 이전 성공 이미지가 잘못 연결되지 않도록 팝업 번호와 실제 이미지 URL로 로딩 상태를 구분한다.

```swift
case let .success(image):
    let content = image.resizable().scaledToFit()
    if viewStore.eventDestination != nil {
        Button {
            viewStore.send(.imageTapped(seq: popup.popupSeq))
        } label: {
            content.frame(maxWidth: .infinity, maxHeight: .infinity).contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("generalPopup.eventImage")
    } else {
        content
    }
```

3. 시각적 ‘확인’ 버튼은 만들지 않는다. SwiftUI Button은 이미지 자체를 누를 수 있도록 하는 컨트롤이다. VoiceOver에서 읽을 접근성 이름은 실제 행사 제목과 이미지의 참여 안내를 기준으로 검증한다.
4. 이벤트 이미지형 하단에만 ‘오늘 그만 보기’를 `.dismissToday`에 연결한다. ‘닫기’는 `.dismissCurrent`를 사용한다. 텍스트형의 기존 ‘오늘 보지 않기’ 문구와 일반 공지 및 버전 팝업은 유지한다. 기존 배경 탭과 이미지 탭이 동시에 발생하지 않는지 확인한다.

## 4. 테스트와 완료 기준

먼저 아래 검사를 작성해 기존 상태에서 실패를 확인하고 모델, Reducer, 화면 순으로 구현한다.

| 테스트 위치 | 입력 및 기대 결과 |
|---|---|
| FiilsaTests/GeneralPopupFeatureTests.swift의 PopupResponseTests | 실제 NOTICE 예시, 누락, null, 미지원 문자열을 디코딩한다. 유효한 EXTERNAL은 쿼리까지 보존하며 http, 상대경로, 빈 호스트, 사용자 정보 포함 URL은 거절한다. |
| FiilsaTests/GeneralPopupFeatureTests.swift 신규 | TestStore에서 `$0.openURL = .init { url in … }`로 대체한다. EVENT 성공과 실패에서 기록한 URL이 기대값과 일치하고 현재 항목, 큐, 숨김 기록은 그대로인지 확인한다. |
| 같은 테스트 | AsyncStream으로 첫 요청 완료를 지연한다. 두 번째 탭이 추가 호출을 만들지 않는지, 다른 번호로 전환 후 늦게 온 완료가 새 상태를 바꾸지 않는지 확인한다. |
| 같은 테스트 | NONE, DEEPLINK, 미지원 값, 잘못된 주소, NOTICE, VERSION_UPDATE, 이미지 없음, 이전 번호의 탭에서는 URL 호출이 0회여야 한다. |
| 같은 테스트 | 업데이트 → 이벤트 순서, 일반 닫기 시 저장 0회, 오늘 숨김 시 해당 번호 저장, 이미 숨긴 이벤트 제외, 다음 날 초기화 후 재노출을 검증한다. |
| FiilsaTests/FeatureLoadingIntegrationTests.swift | 일반 조회는 EVENT를 반환하고 버전 조회는 빈 Data를 PopupResponse로 디코딩해 실패시킨다. 이벤트가 표시되고 전역 로딩 수가 0으로 복구되는지 확인한다. 기존 취소와 오류 테스트도 실행한다. |
| 시뮬레이터와 실기기 | 실제 이미지 비율과 하단 잘림, 로딩 실패, 이미지 가장자리 탭, 배경 닫기, 하단 버튼 분리, VoiceOver, 시스템 브라우저 이동, 복귀 후 상태를 확인한다. 폼 응답은 제출하지 않는다. |

실행 예시. 같은 이름의 시뮬레이터가 여러 개면 `xcrun simctl list devices available`에서 기준 기기의 UDID를 골라 destination에 사용한다.

```sh
xcodebuild test -project Fiilsa.xcodeproj -scheme Fiilsa \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro,OS=latest' \
  -only-testing:FiilsaTests/PopupResponseTests \
  -only-testing:FiilsaTests/GeneralPopupFeatureTests \
  -only-testing:FiilsaTests/FeatureLoadingIntegrationTests \
  -only-testing:FiilsaTests/AppFeatureTests \
  -only-testing:FiilsaUITests/EventPopupUITests
```

검증은 하위 컴포넌트부터 진행한다. 같은 기기 크기와 모드의 Figma 전체 화면과 런타임 전체 캡처를 대조하고 최대 5회까지 차이, 수정, 재검증 결과를 남긴다. 전체 프레임이 없거나 실행 화면을 재현하지 못하면 Blocked로 기록한다.

## 5. 일정

- 12월 27일에 API 호환성, 테스트 응답과 상태 전이를 준비한다.
- 12월 28일에 최종 이미지와 동작 확정 후 화면을 연결한다. 기존 1~2시간 추정은 구현 중심이다. 회귀 테스트와 디자인 검증을 포함한 계획은 3~5시간이며 디자인 전달 대기와 심사 시간은 별도다.
- 12월 29일에 심사 상태와 운영 설정을 확인한다. 30일 이전 승인과 전체 사용자 업데이트는 보장할 수 없다.
