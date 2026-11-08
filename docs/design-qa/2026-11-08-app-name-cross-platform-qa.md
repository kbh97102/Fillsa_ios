# 1번 앱 표시 이름 · iOS 시뮬레이터/Android 실기기 재검증

- Notion: [앱 이름 Fiilsa → Fillsa 변경](https://app.notion.com/p/Fiilsa-Fillsa-410e639fc7a48069be54f0fd36673026), `410e639f-c7a4-8069-be54-f0fd36673026`, 2026-11-08 재조회. `In progress` / 높음 / iOS·Android. 본문은 빈 문단과 이미지 1건, 댓글은 0건이다.
- 기준: iOS `766a0ace3aa99be0fb158264992bb59c17ee0af5`, Android `8aee2aafc7b76d705ffb1e3c6b5296aa872a1e03` + 기존 미커밋 `app/src/main/res/values/strings.xml`의 `필사`→`Fillsa`. 이번 재검증에서 제품 코드는 수정하지 않았다. iOS의 기존 Xcode UI 상태 파일과 Android의 기존 미커밋 작업은 보존했다.
- Figma 브랜드 표기: [iOS 로고 `2929:3725`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=2929-3725), [Android 표기 규칙 `103:1907`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=103-1907). 두 OS의 런처 전체 프레임은 Figma에 없어 전체 UI 시각 수용은 Blocked다.

## Android · SM-S938N, Android 17, 1080×2340

1. 설치되어 있던 디버그 앱 `com.arakene.fillsa` 1.0.32(26, 마지막 업데이트 2026-10-25)의 시스템 앱 정보 화면에 `필사`가 표시됐다. [수정 전 실기기 캡처](assets/2026-11-08-cross-platform-app-name/android-app-info-before.png).
2. 현재 Android 소스를 `./gradlew :app:assembleDebug --console=plain`로 빌드했다. `BUILD SUCCESSFUL`, APK 1.0.35(29), SHA-256 `4219ffe3c091f2039af67566c44f5d903c4e759c2962ba0b2e329cbef50e5ba7`.
3. `adb install -r -t app/build/outputs/apk/debug/app-debug.apk`로 기존 설치에 업데이트했다. `Success`; `-r`로 앱 데이터를 지우지 않았다.
4. 앱 정보 화면에 `Fillsa`가 표시됐다. [수정 후 실기기 캡처](assets/2026-11-08-cross-platform-app-name/android-app-info-after.png). **표시 이름 기능 검증 Pass**, 런처 전체 Figma 비교는 Blocked.

코드 경로: `app/src/main/AndroidManifest.xml:21`의 `android:label="@string/app_name"` → `app/src/main/res/values/strings.xml:2`의 `<string name="app_name">Fillsa</string>`. 이전 설치 앱은 `필사`였다. Android 저장소의 이 문자열 수정은 이번 작업 전부터 미커밋 상태였다.

## iOS · iPhone 17e 시뮬레이터, iOS 26.5

1. 사용자 요청에 따라 iOS 검증 대상을 실기기에서 시뮬레이터로 바꿨다. 현재 소스를 `CODE_SIGNING_ALLOWED=NO`로 빌드해 iPhone 17e에 설치·실행했고 빌드는 성공했다.
2. 첫 실행의 iOS 알림 권한 창 제목이 `Fillsa`로 표시됐다. [시뮬레이터 실행 캡처](assets/2026-11-08-ios-simulator/launch.png). 코드 근거는 `Fiilsa/Info.plist:7-8`의 `CFBundleDisplayName=Fillsa`다.
3. `xcrun simctl terminate`로 앱 종료 후 `xcrun simctl io ... screenshot`으로 Springboard 전체 화면을 직접 캡처했다. [iOS 시뮬레이터 아이콘 라벨](assets/2026-11-08-ios-simulator/springboard.png)은 `Fillsa`다.
4. 연결된 iPhone 15 Pro의 설치 메타데이터에서도 1.0.6(11)의 표시 이름 `Fillsa`를 확인했다. Xcode의 공식 Devices and Simulators `Take Screenshot` 기능으로 앱 Home 화면도 캡처했으나, 앱 내부 Home 화면은 Springboard 아이콘 라벨을 보여주지 않는다. iPhone 실기기에서 XCUITest runner는 개발 서명 인증서·프로비저닝 프로필 부재로 실행되지 않았다.

## 판정과 다음 행동

- 1번은 **Android 앱 정보 표시 이름 Pass / iOS 시뮬레이터 Springboard 아이콘 라벨 Pass**. 사용자 변경 기준인 iOS 시뮬레이터·Android 실기기에서 표시 이름 요구는 양쪽 통과했다. Notion `In progress`는 변경하지 않았다.
- Figma에는 OS 런처 프레임이 없으므로 Figma 전체 화면 비교는 적용할 수 없다. iPhone 실기기 자체의 Springboard 아이콘 라벨은 이번 최종 테스트 대상이 아니다.
