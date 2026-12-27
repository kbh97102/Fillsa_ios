import XCTest

final class EventPopupUITests: XCTestCase {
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
