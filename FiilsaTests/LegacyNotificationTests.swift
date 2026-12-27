import UserNotifications
import XCTest
@testable import Fiilsa

@MainActor
final class LegacyNotificationTests: XCTestCase {
    private let legacy = "daily_quote_notification"

    func testRepeatedCleanupWhenAlreadyAbsent() async {
        let center = UNUserNotificationCenter.current()
        let before = Set(await center.pendingNotificationRequests().map(\.identifier))
        XCTAssertFalse(before.contains(legacy))
        for _ in 0..<3 {
            AppDelegate.cancelLegacyDailyQuote(in: center)
            let after = Set(await center.pendingNotificationRequests().map(\.identifier))
            XCTAssertEqual(after, before)
        }
    }

    func testCleanupPreservesUnrelatedRequest() async throws {
        let center = UNUserNotificationCenter.current()
        let status = await center.notificationSettings().authorizationStatus
        try XCTSkipUnless(status.isPushPermissionGranted, "알림 예약 검증에는 시스템 알림 권한이 필요합니다.")
        let other = "test.control.\(UUID().uuidString)"
        defer { center.removePendingNotificationRequests(withIdentifiers: [legacy, other]) }
        for id in [legacy, other] {
            let content = UNMutableNotificationContent()
            content.title = "Test"
            try await center.add(UNNotificationRequest(
                identifier: id, content: content,
                trigger: UNTimeIntervalNotificationTrigger(timeInterval: 86400, repeats: true)
            ))
        }
        let before = Set(await center.pendingNotificationRequests().map(\.identifier))
        XCTAssertTrue(before.isSuperset(of: [legacy, other]))
        for _ in 0..<3 {
            AppDelegate.cancelLegacyDailyQuote(in: center)
            let after = Set(await center.pendingNotificationRequests().map(\.identifier))
            XCTAssertEqual(after, before.subtracting([legacy]))
        }
    }
}
