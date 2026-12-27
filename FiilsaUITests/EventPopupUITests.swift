import XCTest

final class EventPopupUITests: XCTestCase {
    @MainActor
    func testMemberStartupShowsVersionThenNotice() {
        let app = XCUIApplication()
        for image in [true, false] {
            app.launchArguments = ["-ui-testing-home", "-ui-testing-popup-startup"]
                + (image ? ["-ui-testing-home-image-wide"] : [])
            app.launch()
            let close = app.buttons["닫기"]
            let hide = app.buttons["오늘 그만 보기"]
            guard close.waitForExistence(timeout: 8) else {
                XCTFail("홈 진입 후 버전 팝업이 나타나지 않음")
                return
            }
            XCTAssertFalse(hide.exists)
            close.tap()
            XCTAssertTrue(hide.waitForExistence(timeout: 3))
            XCTAssertTrue(close.exists)
            XCTAssertFalse(app.buttons["generalPopup.eventImage"].exists)
            let capture = XCTAttachment(screenshot: app.screenshot())
            capture.name = image ? "notice-image" : "notice-text"
            capture.lifetime = .keepAlways
            add(capture)
            hide.tap()
            XCTAssertTrue(close.waitForNonExistence(timeout: 3))
            app.terminate()
        }
    }

    @MainActor
    func testImageTapKeepsPopupAndFooterActionsDismiss() {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home", "-ui-testing-home-image-wide", "-ui-testing-event-popup"]
        for action in ["닫기", "오늘 그만 보기"] {
            app.launch()
            let image = app.buttons["generalPopup.eventImage"]
            XCTAssertTrue(image.waitForExistence(timeout: 8))
            XCTAssertTrue(app.buttons["오늘 그만 보기"].exists)
            XCTAssertTrue(app.buttons["닫기"].exists)
            XCTAssertFalse(app.buttons["확인"].exists)
            XCTAssertEqual(image.frame.width, 320, accuracy: 1)
            XCTAssertEqual(image.frame.height, 310, accuracy: 1)
            XCTAssertEqual(image.frame.midX, app.frame.midX, accuracy: 1)
            XCTAssertEqual(image.frame.midY + 20, app.frame.midY, accuracy: 1)
            image.coordinate(withNormalizedOffset: CGVector(dx: 0.1, dy: 0.1)).tap()
            XCTAssertTrue(image.exists)
            let attachment = XCTAttachment(screenshot: app.screenshot())
            attachment.name = "event-popup-\(action)"
            attachment.lifetime = .keepAlways
            add(attachment)
            app.buttons[action].tap()
            XCTAssertTrue(image.waitForNonExistence(timeout: 3))
            app.terminate()
        }
    }
}
