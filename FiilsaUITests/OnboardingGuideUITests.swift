import XCTest

final class OnboardingGuideUITests: XCTestCase {
    @MainActor
    func testGuestGuideSkipReturnsToLogin() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-onboarding-guide"]
        app.launch()

        app.buttons["건너뛰기"].tap()

        XCTAssertTrue(app.buttons["login.kakao"].waitForExistence(timeout: 3))
        XCTAssertTrue(app.buttons["login.apple"].exists)
    }

    @MainActor
    func testDarkModeLaunchShowsDarkGuideSurfaceAndEveryDarkGuideAsset() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-onboarding-guide", "-ui-testing-onboarding-guide-dark"]
        app.launch()

        XCTAssertTrue(app.otherElements["onboardingGuide.root.dark"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.images["onboardingGuide.image.0.dark"].exists)
        XCTAssertTrue(app.staticTexts["매일 나를 위한 문장을 만나요."].exists)
        XCTAssertFalse(app.staticTexts["매일, 나를 위한 문장을 만나요."].exists)
        attachScreenshot(app, named: "onboarding-guide-dark-page-1-runtime")

        app.buttons["다음"].tap()
        XCTAssertTrue(app.images["onboardingGuide.image.1.dark"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["한 글자씩 내 속도로 필사해요."].exists)
        attachScreenshot(app, named: "onboarding-guide-dark-page-2-runtime")

        app.buttons["다음"].tap()
        XCTAssertTrue(app.images["onboardingGuide.image.2.dark"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["꾸준히 필사하여 기록을 쌓아요."].exists)
        attachScreenshot(app, named: "onboarding-guide-dark-page-3-runtime")
    }

    @MainActor
    func testTestLaunchConfigurationShowsTheFirstOnboardingGuidePage() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-onboarding-guide"]
        app.launch()

        XCTAssertTrue(app.buttons["건너뛰기"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.buttons["다음"].exists)
        XCTAssertTrue(app.staticTexts["매일 나를 위한 문장을 만나요."].exists)
        XCTAssertTrue(app.staticTexts["잠시 멈추고 오늘의 질문에 답변하는 시간을 가져요."].exists)
        attachScreenshot(app, named: "onboarding-guide-page-1-runtime")

        app.buttons["다음"].tap()
        XCTAssertTrue(app.buttons["다음"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["한 글자씩 내 속도로 필사해요."].exists)
        XCTAssertTrue(app.staticTexts["한글과 영어 문장을 바꿔가며 필사할 수 있어요."].exists)
        attachScreenshot(app, named: "onboarding-guide-page-2-runtime")

        app.buttons["다음"].tap()
        XCTAssertTrue(app.buttons["필사 시작하기"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["꾸준히 필사하여 기록을 쌓아요."].exists)
        XCTAssertTrue(app.staticTexts["달력에서 필사, 좋아요, 연속기록을 확인할 수 있어요."].exists)
        attachScreenshot(app, named: "onboarding-guide-page-3-runtime")
    }

    @MainActor
    func testBackMovesToPreviousGuidePageAndFirstPageExitsToLogin() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-onboarding-guide"]
        app.launch()

        app.buttons["다음"].tap()
        app.buttons["다음"].tap()
        XCTAssertTrue(app.staticTexts["꾸준히 필사하여 기록을 쌓아요."].exists)
        app.buttons["onboardingGuide.back"].tap()
        XCTAssertTrue(app.staticTexts["한 글자씩 내 속도로 필사해요."].exists)
        app.buttons["onboardingGuide.back"].tap()
        XCTAssertTrue(app.staticTexts["매일 나를 위한 문장을 만나요."].exists)
        app.buttons["onboardingGuide.back"].tap()
        XCTAssertTrue(app.buttons["login.kakao"].waitForExistence(timeout: 3))
    }

    @MainActor
    private func attachScreenshot(_ app: XCUIApplication, named name: String) {
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
