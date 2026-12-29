import XCTest

final class RequiredUpdateUITests: XCTestCase {
    @MainActor
    func testUnsupportedStartupStaysOnSplash() {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home", "-ui-testing-popup-startup", "-ui-testing-unsupported-version"]
        app.launch()
        XCTAssertTrue(app.buttons["앱 업데이트"].waitForExistence(timeout: 6))
        let close = app.buttons["닫기"]
        XCTAssertFalse(close.waitForExistence(timeout: 3))
        XCTAssertTrue(app.buttons["앱 업데이트"].isHittable)
        XCTAssertTrue(app.staticTexts["나만의 필사로 채우다,"].exists)
        app.terminate()
    }

    @MainActor
    func testOnlyUpdateIsAvailableEvenAfterBackgroundTap() {
        let app = XCUIApplication()
        for dark in [false, true] {
            app.launchArguments = ["-ui-testing-home", "-ui-testing-required-update"]
                + (dark ? ["ui-testing-theme-dark"] : [])
            app.launch()
            let button = app.buttons["앱 업데이트"]
            guard button.waitForExistence(timeout: 8) else {
                XCTFail("업데이트 버튼이 없습니다")
                return
            }
            XCTAssertTrue(app.staticTexts["필사 앱 업데이트 안내"].exists)
            XCTAssertFalse(app.buttons["닫기"].exists)
            XCTAssertFalse(app.buttons["오늘 그만 보기"].exists)
            XCTAssertEqual(button.frame.width, 296, accuracy: 1)
            XCTAssertEqual(button.frame.height, 49, accuracy: 1)
            XCTAssertEqual(button.frame.midX, app.frame.midX, accuracy: 1)
            XCTAssertEqual(button.frame.midY, app.frame.midY + 79, accuracy: 1)
            app.coordinate(withNormalizedOffset: CGVector(dx: 0.08, dy: 0.15)).tap()
            XCTAssertTrue(button.isHittable)
            let image = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
            image.name = dark ? "required-dark" : "required-light"
            image.lifetime = .keepAlways
            add(image)
            app.terminate()
        }
    }
}
