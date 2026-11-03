# 9번 · Calendar 완료 날짜 복사·공유·좋아요·이미지 독립 QA

## Reference·원문

- Notion [캘린더 > 복사, 공유, 이미지 등록](https://app.notion.com/p/3f4e639fc7a480de8625cff94440d08d), ID `3f4e639f-c7a4-80de-8625-cff94440d08d`, 상태 In progress, iOS/기능/높음, 마지막 수정 2026-10-31 07:21 UTC. 페이지 본문은 비어 있다. 2026-11-03 12:29 UTC 페이지·빈 블록 목록·댓글 2건 재조회. Notion 변경 없음.
- SooJi 2026-10-09 06:26 UTC 댓글 “QA확인링크”는 [Figma `3493:1347`](https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X?node-id=3493-1347)에 연결된다. SooJi 2026-10-28 10:59 UTC 댓글은 완료 날짜에서 “좋아요, 이미지 등록, 이미지 보기” 탭 후 Home 이동 제보와 Calendar 내 동작 요청을 적고, 끝에 “(iOS는 정상작동 중!!)”이라고 명시한다. 같은 댓글의 Android 내용은 원문 보존만 했으며 iOS UI 기준으로 사용하지 않았다.
- 시작 `stage` HEAD `be3d680`, 1~8번 미커밋 작업 보존. 이번 [계획 Markdown](../screens/2026-11-03-calendar-actions-3f4e639f-plan.md)·[HTML](../screens/2026-11-03-calendar-actions-3f4e639f-plan.html). 과거 [2026-10-07 구현 QA](2026-10-07-calendar-actions-qa.md)는 현재 stage의 선행 이력이다.

## Figma·실행 기준

- Figma 파일 https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X. 완료 Light 전체 `2987:22796` [PNG](assets/2026-11-03-calendar-actions-3f4e639f/figma-light-2987-22796.png), Dark 전체 `3051:899` [PNG](assets/2026-11-03-calendar-actions-3f4e639f/figma-dark-3051-899.png), 각 360×1101pt. 42pt 액션 행 Light 복사 `2987:22957`/공유 `2987:22962`/좋아요 `2987:22967`/이미지 등록 `2987:22972`, Dark `3051:1056`/`3051:1061`/`3051:1066`/`3051:1071`.
- iPhone 17e iOS 26.4.1 Simulator, 390×844pt, 완료된 2025-03-21 UI fixture. 현재 stage Light [복사 후 전체](assets/2026-11-03-calendar-actions-3f4e639f/runtime-light-copy-final.png), Dark [이미지 등록 대화상자](assets/2026-11-03-calendar-actions-3f4e639f/runtime-dark-image-dialog-current.png), Light [등록 이미지 보기 대화상자](assets/2026-11-03-calendar-actions-3f4e639f/runtime-light-saved-image-dialog-final.png). 마지막 이미지의 빨간 바탕은 로컬 테스트 자산이며 Figma 이미지 상태의 시각 기준이 아니다. 실행 캡처는 1170×2532px 전체 화면.
- [Calendar 화면 계획](../screens/3_calendar.md)에 Figma·대상 상태·조립 관계·QA 링크를 기록했다. 명언 본문 탭의 Home 이동과 완료 카드 네 버튼은 별도 SwiftUI `Button`/TCA action 경로다. `Button`은 Compose 클릭 핸들러, TCA action은 Android MVI 이벤트와 비슷하다.

## AS-IS → TO-BE·행동 조사

| 상태·작업 | AS-IS 원문/현재 stage | TO-BE 요구와 이번 재확인 | 한계 |
|---|---|---|---|
| 복사 | Notion 본문에 별도 재현 서술 없음. 현재 stage가 선택 명언·저자를 pasteboard에 쓴다 | Light에서 안내 “복사되었습니다.”와 `simctl pbpaste` 실제 문자열 `영광은 먼지와 땀과 피로 얼굴이 얼룩진 채 경기장에 서 있는 사람의 것이다. - ` 확인. Calendar 유지 | 실서버 문장/저자 데이터 미시험 |
| 공유 | 현재 stage의 액션이 기존 Share 화면을 연다 | Light 버튼 탭 후 “배경을 선택해주세요.”와 선택 명언 표시 확인 | OS 공유 시트의 외부 전송은 미시험 |
| 좋아요 | 댓글은 iOS 정상이라 기록. 현재 stage의 `likeTapped`는 선택 `dailyQuoteSeq`를 Home use case에 전달 | Light 탭 후 Calendar 유지 UI 통과. 모의 reducer 테스트는 비동기 완료 후 원래 선택 기록과 월 좋아요 수 갱신 확인 | 실제 회원 좋아요 API 성공·실패 및 UI 선택 변화는 실서버 미시험 |
| 이미지 등록 | 댓글은 iOS 정상이라 기록 | Dark 탭 후 기존 `HomeImageDialog`가 Calendar 위에 열림 확인 | 실제 사진 선택·업로드 API 미시험 |
| 이미지 보기/변경 | 현재 stage의 이미지 경로 있는 카드 버튼은 “이미지 보기” | 로컬 저장 이미지 fixture에서 Light “이미지 보기” → Calendar 위 대화상자, “이미지 변경”·“삭제하기” 버튼 확인 | 사진 선택·변경·삭제 API 미시험. 빨간 로컬 이미지는 기능 fixture |

## Validation rounds·결과

1. 1차 `xcodebuild` `/tmp/Fiilsa-QA9.xcresult`: `CalendarFeatureTests` 15건과 완료 날짜 UI 6건, **21 통과·0 실패**. 네 버튼 존재·복사 안내·공유 이동·좋아요 후 Calendar 유지·Dark 이미지 등록 대화상자·Light/Dark 액션 문구 색을 검사했다. [요약 JSON](assets/2026-11-03-calendar-actions-3f4e639f/initial-summary.json)·[초기 캡처 manifest](assets/2026-11-03-calendar-actions-3f4e639f/xctest-initial/manifest.json).
2. 2차에서 클립보드를 XCTest runner에서 직접 읽는 시도는 iOS 앱 간 붙여넣기 권한 처리 때문에 지연되어 중단했다. 이 시도는 통과로 기록하지 않는다. 해당 assertion을 제거했다.
3. 3차 `-parallel-testing-enabled NO`, `/tmp/Fiilsa-QA9-retry.xcresult`: 복사·등록 이미지 보기 UI **2 통과·0 실패**. 실행 중인 동일 Simulator에서 `xcrun simctl pbpaste`로 위 문자열을 직접 확인했다. [요약 JSON](assets/2026-11-03-calendar-actions-3f4e639f/final-summary.json)·[최종 캡처 manifest](assets/2026-11-03-calendar-actions-3f4e639f/xctest-final/manifest.json). 테스트용 등록 이미지 상태와 좋아요 후 화면 유지 assertion만 추가했다. 앱의 production Calendar 동작은 변경하지 않았다.

네 액션의 fixture 기능은 부분 통과. 현재 iOS에서 제보된 Home 오이동은 재현되지 않았고 Notion 댓글도 iOS 정상이라고 적는다. Figma 360×1101 긴 프레임과 Simulator 390×844 viewport·달력 날짜 그리드·데이터·하단 콘텐츠 차이 때문에 **조립 화면 전체 Figma 수용은 Blocked**. 실회원 서버 좋아요/이미지 요청 및 사진 선택 흐름도 미검증이다. `git diff --check` 통과. Notion 상태·본문·댓글 변경 없음.

## 2026-11-03 후속 재검증

- 5번 카드 터치 영역 보정 이후 현재 `stage`에서 완료 날짜 액션 UI 8건과 `CalendarFeatureTests` 15건, **23/23 통과**(`/tmp/Fiilsa-Reverify-09.xcresult`, [요약](assets/2026-11-03-nine-reverification/issue-09/summary.json)). 복사 안내·공유 화면, 좋아요 후 Calendar 유지, Dark 이미지 등록 대화상자, 저장 이미지 보기/변경/삭제 버튼, 비회원 이미지 요청의 로그인 이동과 Light/Dark 작업 글자색을 다시 확인했다.
- 복사 테스트 전 Simulator 클립보드를 `reverify-nine-sentinel`로 초기화했다. 뒤의 CLI `simctl pbpaste`는 선택 문장과 ` - `를 반환했다. [복사 전체](assets/2026-11-03-nine-reverification/issue-09/xctest/A56D8A6C-9DFB-40D4-BA8E-28E1963A5D3A.png)·[Dark 이미지 대화상자](assets/2026-11-03-nine-reverification/issue-09/xctest/7E198325-EFC4-4FB3-8D5D-08A66E5353D3.png)·[Light 저장 이미지 대화상자](assets/2026-11-03-nine-reverification/issue-09/xctest/45FF7407-3565-44AB-BAC8-C1F67DAAA8D2.png)를 보존했다. 빨간 저장 이미지는 기능 fixture이며 디자인 근거가 아니다.
- TCA 테스트는 가짜 응답으로 좋아요와 이미지 업로드가 **탭 당시의 선택 명언 ID**에 반영되는지, 날짜를 이동한 뒤에도 다른 기록을 덮어쓰지 않는지, 이미지 준비 실패 시 업로드가 시작되지 않는지 확인한다. 실제 계정의 좋아요/사진 업로드·삭제 API 왕복과 OS 사진 선택은 이번에도 미검증이다. production 코드는 9번에서 변경하지 않았다.
