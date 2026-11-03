# My Page 탈퇴 팝업 Figma UI QA · 1번

## Reference
- Figma URL: https://www.figma.com/design/VdFocqyqTgevMVCQxwAQ2X
- Target frames/nodes: Light `2936:20033` (딤 `2936:20117`, 카드 `2936:20119`), Dark `2936:20153` (딤 `2936:20249`, 카드 `2936:20251`)
- Full-frame reference image: [Light](assets/2026-11-03-mypage-resign-40ce639f/figma-light-2936-20033.png), [Dark](assets/2026-11-03-mypage-resign-40ce639f/figma-dark-2936-20153.png), 각각 360×720, status bar·하단 영역 포함
- Runtime target: iPhone 17e, iOS 26.4, 390×844pt, 회원 전용·3탭, Light/Dark, 탈퇴 팝업 표시
- Runtime full-frame capture: 수정 전 [Light](assets/2026-11-03-mypage-resign-40ce639f/runtime-asis-light-popup-17e-full.png)·[Dark](assets/2026-11-03-mypage-resign-40ce639f/runtime-asis-dark-popup-17e-full.png), 수정 후 1차 [Light](assets/2026-11-03-mypage-resign-40ce639f/runtime-tobe-light-popup-17e-full.png)·[Dark](assets/2026-11-03-mypage-resign-40ce639f/runtime-tobe-dark-popup-17e-full.png), 수정 후 2차 [Light](assets/2026-11-03-mypage-resign-40ce639f/xctest-round2/1748AD40-BE6D-4887-87BB-18EE8D438443.png)·[Dark](assets/2026-11-03-mypage-resign-40ce639f/xctest-round2/B80F25FA-0A61-4116-A651-D987973656DB.png), 각 1170×2532px. 팝업 전 [Light](assets/2026-11-03-mypage-resign-40ce639f/runtime-asis-light-before-popup-17e-full.png)·[Dark](assets/2026-11-03-mypage-resign-40ce639f/runtime-asis-dark-before-popup-17e-full.png).
- Crop boundaries: Figma 전체 360×720; 실행 전체 390×844pt. 확대 크롭 없음.
- Comparison method: Figma 전체 프레임과 실행 전체 프레임의 나란히 비교([HTML 보고서](2026-11-03-mypage-resign-40ce639f-report.html)) 및 팝업 전후 하단 탭 영역 비교. 각 원본 비율 유지, 크롭 없음. 제보 당시 첨부 [AS-IS](assets/2026-11-03-mypage-resign-40ce639f/notion-as-is.png)·[TO-BE](assets/2026-11-03-mypage-resign-40ce639f/notion-to-be.png)는 이번 실행 증거와 분리.
- 범위 결정: 사용자 확인에 따라 회원 전용·3탭 유지, 팝업과 전체 딤만 Figma에서 적용.
- 계획: [Markdown](../screens/2026-11-03-mypage-resign-40ce639f-plan.md), [HTML](../screens/2026-11-03-mypage-resign-40ce639f-plan.html) · v1 전달 후 사용자 진행 요청

## Component inventory
| Component | Figma node | Target state | Final result |
|---|---|---|---|
| 전체 딤 | Light `2936:20117`, Dark `2936:20249` | 팝업 시 본문·3탭·시스템 영역 덮음 | 본문·3탭 부분 통과. 시스템 status bar 아이콘은 딤되지 않음 |
| 탈퇴 카드 | Light `2936:20119`, Dark `2936:20251` | 중앙 320×189, 문구·버튼 | 2차 부분 통과: Light 그림자 추가, Dark 카드·버튼 확인 |
| 조립된 회원 My Page | `2936:20033`, `2936:20153`에서 승인된 팝업·딤 부분 | Light/Dark 회원·3탭 | Blocked: status bar 및 전체 Figma 배경 상태·크기 상이 |

## Validation rounds
### Round 1 · 루트 팝업과 딤 색 적용
| Scope | Difference | Fix | Result |
|---|---|---|---|
| 딤 Light/Dark | 수정 전 하단 3탭 밝게 남음, Figma `#212121` 80%보다 연함 | 팝업을 `AppView` 루트로 이동, `FillsaColor.gray700.opacity(0.8)` | 본문·3탭 부분 통과. [Light](assets/2026-11-03-mypage-resign-40ce639f/runtime-tobe-light-popup-17e-full.png)·[Dark](assets/2026-11-03-mypage-resign-40ce639f/runtime-tobe-dark-popup-17e-full.png) 390×844pt 전체 |
| 카드 Light | Figma Light 카드 그림자 누락 | 다음 차수에서 카드 그림자 보정 | 수정 필요 |
| 시스템 영역 | 화면 배경은 딤되나 status bar 아이콘은 OS 레이어에 남음 | 이 이슈의 SwiftUI 루트 오버레이로는 미해결 | Blocked |
| 조립 화면 | Figma 360×720 비회원·4탭과 실행 390×844 회원·3탭 | 사용자 승인 범위에 따라 배경 구성 변경 없음 | 전체 Figma 수용 Blocked |

### Round 2 · 카드 그림자 보정
| Scope | Difference | Fix | Result |
|---|---|---|---|
| 카드 Light | Figma `#BDBDBD40`, blur 12.2 그림자 | Light에 `gray300.opacity(0.25)`·radius 12.2 적용 | 카드 부분 통과. [Light 전체](assets/2026-11-03-mypage-resign-40ce639f/xctest-round2/1748AD40-BE6D-4887-87BB-18EE8D438443.png) |
| 카드 Dark | Figma 어두운 카드·테두리·버튼 확인 | 변경 없음 | 부분 통과. [Dark 전체](assets/2026-11-03-mypage-resign-40ce639f/xctest-round2/B80F25FA-0A61-4116-A651-D987973656DB.png) |
| 딤 및 조립 화면 | 하단 3탭까지 딤 유지, status bar 아이콘과 전체 화면 상태·크기 차이 잔존 | 추가 범위 변경 없음 | 팝업·3탭 부분 통과, 전체 Figma 수용 Blocked |

총 2차. 화면 원본은 모두 전체 프레임이며 크롭 없음. 나란히 비교는 [보고서](2026-11-03-mypage-resign-40ce639f-report.html) 참조. 최대 5차에 도달하지 않았지만 남은 차이는 사용자 승인 범위와 시스템 아이콘에 관련되므로 완료로 표시하지 않는다.

## AS-IS investigation
- 기준: `stage` `be3d680ac00d7446c22d5ab348f5ffb3a7dbbf66`, 시작 시 clean.
- `MyPageUITests.test_memberAccountDeletionDialogMatchesFigmaLayoutAndCopy`는 iPhone 17 Pro / iOS 26.4.1에서 성공 (`/tmp/Fiilsa-QA1-asis-escalated.xcresult`). 이 테스트는 딤 범위를 확인하지 않는다.
- 앱 빌드·Simulator 설치 성공. 처음에는 Computer Use 캡처와 CLI 캡처가 실패했으나 이후 접근이 복구됐다. iPhone 17e에서 Light/Dark 팝업을 직접 열어 CLI 전체 화면 캡처 확보. 두 상태에서 하단 3탭이 딤 밖에 남는 것을 재현했다.
- 새 `test_memberAccountDeletionDimsBottomNavigationInBothAppearances`는 프로덕션 수정 전 Light 4264픽셀·Dark 4244픽셀이 딤 후에도 선택 탭 원색으로 남아 실패했다 (`/tmp/Fiilsa-QA1-red.xcresult`). 루트 이동 뒤 두 테마에서 통과했다. 2차 카드 그림자 보정 후 탈퇴 딤·카드 XCTest 2개 통과 (`/tmp/Fiilsa-QA1-round2b.xcresult`).
- 함께 실행한 기존 테마 팝업 테스트는 기대 높이 237pt, 실제 238.33pt로 실패했고 단독 재실행도 동일했다 (`/tmp/Fiilsa-QA1-theme-recheck.xcresult`). 이 이슈의 탈퇴 팝업 검증 결과에 섞지 않는다.

## Final assembled-screen result
- Full-frame reference/capture comparison: [HTML 보고서](2026-11-03-mypage-resign-40ce639f-report.html)의 Light/Dark 원본 비율 나란히 비교. Figma 360×720과 실행 390×844를 동일 크기라고 판정하지 않는다.
- Final runtime capture: 2차 XCTest [Light](assets/2026-11-03-mypage-resign-40ce639f/xctest-round2/1748AD40-BE6D-4887-87BB-18EE8D438443.png)·[Dark](assets/2026-11-03-mypage-resign-40ce639f/xctest-round2/B80F25FA-0A61-4116-A651-D987973656DB.png)
- Result: **팝업·3탭 딤 부분 통과 / 조립 화면 전체 Figma 수용 Blocked**. 이 이슈를 전체 UI 완료로 표시하지 않는다.
- Remaining differences: status bar 아이콘의 딤 미적용, Figma 비회원·4탭/360×720과 실행 회원·3탭/390×844 차이.

## 2026-11-03 후속 재검증

- `stage` 병합본의 `MyPageUITests` 전체 10건 중 9건 통과, 기존 테마 선택 팝업 높이 테스트 1건 실패(`/tmp/Fiilsa-Reverify-01.xcresult`, [요약](assets/2026-11-03-nine-reverification/issue-01/summary.json)). 탈퇴 카드의 크기·문구·색, Light/Dark 3탭 딤 및 로그아웃/회원 화면 이동 테스트는 통과했다. 테마 팝업은 기대 237pt 대 실제 238.33pt이며 이번 탈퇴 수정 전 QA에도 같은 실패가 있다.
- 딤 뒤 Home 탭 좌표를 눌러도 My Page가 유지되고 팝업이 닫힌 뒤 같은 탭을 누르면 Home으로 이동하는 새 테스트가 **1/1 통과**했다(`/tmp/Fiilsa-Reverify-01-extra.xcresult`, [요약](assets/2026-11-03-nine-reverification/issue-01/extra-summary.json)). 딤이 배경 탭을 실제로 막는지 확인한 결과다.
- 새 [Light](assets/2026-11-03-nine-reverification/issue-01/xctest/4954A5B6-1113-4F41-A499-8E8A9592F122.png)·[Dark](assets/2026-11-03-nine-reverification/issue-01/xctest/781B65E5-C77B-4368-ABA4-784D1ABC69BF.png) 전체 캡처에서 본문·3탭 딤을 재확인했다. status bar 아이콘은 여전히 OS 레이어에서 원색으로 보이고 Figma 비회원·4탭 대 현 회원·3탭 차이는 승인 범위 밖이다. 이번 재검증의 production 변경은 없다.
