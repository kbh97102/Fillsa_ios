import XCTest

final class ShareUITests: XCTestCase {
    @MainActor
    func testSavingImageToPhotos() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-share"]
        addUIInterruptionMonitor(withDescription: "Photos add permission") { alert in
            let shortAllow = alert.buttons["Allow"]
            if shortAllow.exists { shortAllow.tap(); return true }
            let allow = alert.buttons["Allow Access to Add Photos"]
            if allow.exists { allow.tap(); return true }
            let koreanAllow = alert.buttons["사진 추가 허용"]
            if koreanAllow.exists { koreanAllow.tap(); return true }
            return false
        }
        app.launch()
        XCTAssertTrue(app.buttons["저장"].waitForExistence(timeout: 3))
        app.buttons["저장"].tap()
        app.tap()
        XCTAssertTrue(app.staticTexts["저장 성공"].waitForExistence(timeout: 10))
    }

    @MainActor
    func testShareFullFrameLightAndDark() throws {
        let app = XCUIApplication()
        for (theme, arguments) in [
            ("Light", ["-ui-testing-share"]),
            ("Dark", ["-ui-testing-share", "ui-testing-theme-dark"])
        ] {
            app.launchArguments = arguments
            app.launch()
            XCTAssertTrue(app.staticTexts["배경을 선택해주세요."].waitForExistence(timeout: 3))
            XCTAssertTrue(app.staticTexts["필사한 문장이 이미지로 저장됩니다."].exists)
            XCTAssertTrue(app.staticTexts["위대한 사랑이 있는 곳에는 언제나 기적이 있다."].waitForExistence(timeout: 3))
            XCTAssertTrue(app.buttons["저장"].exists)
            XCTAssertTrue(app.buttons["복사"].exists)
            XCTAssertTrue(app.buttons["카카오톡"].exists)
            let settled = expectation(description: "Share \(theme) layout settled")
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) { settled.fulfill() }
            wait(for: [settled], timeout: 2)
            let attachment = XCTAttachment(screenshot: app.screenshot())
            attachment.name = "Share full frame \(theme)"
            attachment.lifetime = .keepAlways
            add(attachment)
            app.buttons["복사"].tap()
            XCTAssertTrue(app.staticTexts["복사되었습니다."].waitForExistence(timeout: 2))
            app.terminate()
        }
    }

    @MainActor
    func testFirstKakaoSharePresentation() throws {
        let app = XCUIApplication()
        for (theme, arguments) in [
            ("Light", ["-ui-testing-share"]),
            ("Dark", ["-ui-testing-share", "ui-testing-theme-dark"])
        ] {
            app.launchArguments = arguments
            app.launch()
            let kakao = app.buttons["카카오톡"]
            XCTAssertTrue(kakao.waitForExistence(timeout: 3))

            for attempt in 1...2 {
                kakao.tap()
                XCTAssertTrue(app.otherElements["ActivityListView"].waitForExistence(timeout: 10))
                XCTAssertTrue(app.navigationBars["UIActivityContentView"].images.firstMatch.exists)
                XCTAssertTrue(app.staticTexts["Save Image"].exists)

                let attachment = XCTAttachment(screenshot: app.screenshot())
                attachment.name = "Kakao share sheet \(theme) attempt \(attempt)"
                attachment.lifetime = .keepAlways
                add(attachment)

                app.buttons["header.closeButton"].tap()
                XCTAssertTrue(kakao.waitForExistence(timeout: 3))
            }
            app.terminate()
        }
    }

    @MainActor
    func testHomeShareActionOpensFirstShareSheet() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home"]
        app.launch()
        let share = app.buttons["home.share"]
        XCTAssertTrue(share.waitForExistence(timeout: 3))
        share.tap()
        let kakao = app.buttons["카카오톡"]
        XCTAssertTrue(kakao.waitForExistence(timeout: 3))
        let guide = app.staticTexts["좌우로 움직여 이미지를 선택해주세요."]
        if guide.exists { guide.tap() }
        kakao.tap()
        XCTAssertTrue(app.otherElements["ActivityListView"].waitForExistence(timeout: 10))
        XCTAssertTrue(app.staticTexts["Save Image"].exists)
    }
}
