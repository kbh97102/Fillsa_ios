# 11번 필사 결과 팝업 · 수정 계획 v2

**승인 기록:** 사용자가 8번·11번 계획을 함께 본 후 “진행”이라고 답했다. 11번은 아래 Android 저장 결과 분기·네 번째 팝업 범위를 승인한 것으로 기록한다. 실제 회원 계정 경로는 사용자가 제외했다. 8번과 구현·QA·보고는 독립적으로 관리한다.

**원인:** Android `TypingViewModel.kt:213-252`는 저장한 문장의 날짜를 보지 않고, 화면 진입 때 읽은 `currentStreak > 0`으로 팝업을 고른다. 그래서 과거 날짜에 ‘연속 필사 완료!’가 나오고 오늘 날짜에 ‘오늘도 이어서…’가 나올 수 있다. `TypingResultKind`에는 ‘필사 완료!’ 종류도 없다.

**수정:** 저장 성공 뒤 **서버가 확정한 해당 날짜의 `completed`**와 **오늘 작성 여부 `isTodayWritten`**를 새로 읽어 네 팝업 중 하나를 고른다. `currentStreak`는 팝업 분기에 쓰지 않는다.

## 어떤 API 응답을 볼까

1. `POST /api/v2/member-quotes/{dailyQuoteSeq}/typing`에 입력 `typingKorQuote`·`typingEngQuote`를 보낸다. 성공 응답 `TypingSaveResponse(memberQuoteSeq, completedChanged, todayCompletedChanged)`는 저장 성공 확인에 사용한다. `*Changed`는 **상태가 바뀌었는지**라서 재저장 때 `false`일 수 있다. 완료 상태 자체로 해석하지 않는다.
2. POST 성공 후 `GET /api/v2/member-quotes/daily?quoteDate=YYYY-MM-DD`를 호출한다. 응답 `MemberQuoteDay.dailyQuoteSeq`가 저장한 문장과 같은지 확인하고 **`completed`**를 읽는다. `completed=false`면 ‘필사가 완료되지 않았어요.’다.
3. 화면의 `DailyQuoteDto.quoteDate`를 기기 로컬 오늘 날짜(`LocalDate.now()`)와 비교한다. `completed=true`이고 `quoteDate`가 오늘이면 ‘연속 필사 완료!’다. 과거 날짜면 `GET /api/v1/member-streaks`의 **`isTodayWritten`**를 새로 읽는다. `true`는 ‘필사 완료!’, `false`는 ‘오늘도 이어서 필사를 해주세요!’다.
4. POST 또는 후속 GET이 실패하거나 문장 ID가 다르면 **성공 팝업을 띄우지 않고** 현재 공통 오류 처리로 보낸다. 결과 확인 전에 `currentStreak` 캐시로 추정하지 않는다.

```kotlin
getResponse(postTypingUseCase(seq, request)) ?: return@launch // 저장 성공 확인
val day = getResponse(getMemberQuoteDayUseCase(quoteDate)) ?: return@launch
if (day.dailyQuoteSeq != seq) { emitError(CommonError.DefaultError); return@launch }
val todayWritten = if (day.completed && quoteDate != today) {
    getMemberStreakResponse()?.isTodayWritten
        ?: run { emitError(CommonError.DefaultError); return@launch }
} else false
val result = when {
    !day.completed -> Incomplete
    quoteDate == today -> Streak
    todayWritten -> Completed
    else -> Continue
}
emitEffect(ShowDialog(result))
```

**비회원:** POST API가 없으므로 기존 로컬 저장과 입력 문장 일치 여부를 쓴다. 오늘 문장을 완성했을 때만 로컬 `setTodayTypingComplete()`를 호출한다. 과거 문장 완료에는 오늘 기록을 새로 만들지 않고, 저장 후 로컬 오늘 작성 상태를 다시 읽고 오늘 기록이 없으면 `false`로 보아 같은 네 분기로 결정한다.

## 바꿀 코드와 검증

- `TypingViewModel.kt`: `GetMemberQuoteDayUseCase` 주입, POST→GET daily→필요 시 GET streaks 순서, 날짜 기반 분기, 비회원 과거 날짜의 오늘 streak 오기록 수정. `GetMemberStreaksUseCase`는 현재 화면 진입 시 읽은 캐시가 아니라 저장 후 새 응답을 사용한다.
- `DialogData.kt`·`TypingResultDialog.kt`·debug Preview: `Completed` 결과, ‘필사 완료!’ 제목과 Figma 인사 캐릭터 추가. Light [Figma `3566:2674`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3566-2674), Dark [Figma `3566:2808`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3566-2808). 기존 세 팝업은 유지한다.
- `TypingSaveOutcomeTest.kt`: 오늘 완료, 과거 완료+오늘 작성, 과거 완료+오늘 미작성, 미완료, 재저장(`*Changed=false`), POST/GET 실패, 중복 탭, 비회원 과거 날짜를 고정 날짜로 검증한다. Android CLI Preview Light/Dark를 Figma와 비교하고 Galaxy 실기기 미완료 경로를 재검증한다. iOS 시뮬레이터 네 결과 UI XCTest는 현재 통과했다.
- [Notion 원문·댓글](https://app.notion.com/p/3ffe639fc7a48056b876d1ab3e28f520) · [이번 테스트와 화면 증거](../design-qa/2026-11-08-typing-result-cross-platform-report.html). iOS 기존 `TypingFeature.swift:157-165`도 POST 저장 후 서버의 해당 날짜 `completed`를 확인하고 과거 날짜에 오늘 작성 상태를 조회한다.

**상태:** 계획 v2 승인 범위의 Android 수정·단위 11/11·Galaxy 비회원 미완료/오늘 완료·일반 완료 Light/Dark Preview 검증 완료. 실제 회원 계정 저장은 사용자 요청으로 제외했고, 일반 완료 조립 런타임 및 전체 Figma 화면 수용은 Blocked. [사후 보고서](../design-qa/2026-11-08-typing-result-cross-platform-report.html)에 실제 증거와 한계를 기록했다. API 계약은 기존 `FillsaApi.kt:95-106`, `TypingSaveResponse.kt:7-11`, `MemberQuoteDay.kt:8-45`, `MemberStreakResponse.kt:6-9`로 확인했다. Notion은 `In progress`다.
