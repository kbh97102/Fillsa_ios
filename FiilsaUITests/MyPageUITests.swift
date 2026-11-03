import UIKit
import XCTest

final class MyPageUITests: XCTestCase {
    private let app = XCUIApplication()

    func test_guestFixtureOpensLoginInsteadOfMyPage() {
        launchMyPage(isMember: false, isDark: false)

        XCTAssertTrue(app.buttons["login.kakao"].waitForExistence(timeout: 3))
        XCTAssertTrue(app.buttons["login.apple"].exists)
        XCTAssertFalse(app.buttons[Identifier.guestCard].exists)
        XCTAssertFalse(app.otherElements[Identifier.memberCard].exists)
    }

    func test_memberLightFramePresence() {
        launchMyPage(isMember: true, isDark: false)

        assertSingleScreenInset(app.otherElements[Identifier.memberCard], height: 80)
        XCTAssertFalse(app.buttons[Identifier.guestCard].exists)
    }

    func test_guestDarkFixtureOpensLogin() {
        launchMyPage(isMember: false, isDark: true)

        XCTAssertTrue(app.buttons["login.kakao"].waitForExistence(timeout: 3))
        XCTAssertFalse(app.buttons[Identifier.guestCard].exists)
        XCTAssertFalse(app.otherElements[Identifier.memberCard].exists)
    }

    func test_memberDarkFramePresence() {
        launchMyPage(isMember: true, isDark: true)

        assertSingleScreenInset(app.otherElements[Identifier.memberCard], height: 80)
        XCTAssertFalse(app.buttons[Identifier.guestCard].exists)
    }

    func test_memberLogoutOpensLogin() {
        launchMyPage(isMember: true, isDark: false)

        let logout = app.buttons[Identifier.logout]
        XCTAssertTrue(logout.waitForExistence(timeout: 3))
        logout.tap()

        XCTAssertTrue(app.buttons["login.kakao"].waitForExistence(timeout: 3))
        XCTAssertTrue(app.buttons["login.apple"].exists)
        XCTAssertFalse(app.otherElements[Identifier.screen].exists)

        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = "Login after member logout"
        attachment.lifetime = .keepAlways
        add(attachment)
    }

    func test_memberSeesDirectAccountDeletionAndGuestDoesNot() {
        launchMyPage(isMember: true, isDark: false)

        let resign = app.buttons[Identifier.resign]
        XCTAssertTrue(resign.waitForExistence(timeout: 2))
        XCTAssertEqual(resign.label, "회원탈퇴")

        launchMyPage(isMember: false, isDark: false)

        XCTAssertFalse(app.buttons[Identifier.resign].exists)
    }

    func test_memberAccountDeletionUsesFigmaTextColorInEachAppearance() {
        launchMyPage(isMember: true, isDark: false)
        let resign = app.buttons[Identifier.resign]
        XCTAssertTrue(resign.waitForExistence(timeout: 2))
        XCTAssertGreaterThan(
            matchingPixelCount(
                in: resign.frame,
                image: app.screenshot().image,
                expected: UIColor(red: 97 / 255, green: 97 / 255, blue: 97 / 255, alpha: 1)
            ),
            5
        )

        launchMyPage(isMember: true, isDark: true)
        XCTAssertGreaterThan(
            matchingPixelCount(
                in: app.buttons[Identifier.resign].frame,
                image: app.screenshot().image,
                expected: UIColor(red: 158 / 255, green: 158 / 255, blue: 158 / 255, alpha: 1)
            ),
            5
        )
    }

    func test_memberAccountDeletionDialogMatchesFigmaLayoutAndCopy() {
        launchMyPage(isMember: true, isDark: false)
        app.buttons[Identifier.resign].tap()

        let dialog = app.otherElements[Identifier.resignDialog]
        assertFrame(dialog, width: 320, height: 189)
        XCTAssertTrue(app.staticTexts["탈퇴하시겠습니까?"].exists)
        XCTAssertTrue(app.staticTexts["탈퇴 후에는 작성하신 필사 정보를 되돌릴 수 없습니다. 😢"].exists)

        let confirm = app.buttons[Identifier.resignConfirm]
        let cancel = app.buttons[Identifier.resignCancel]
        assertFrame(confirm, width: 142, height: 49)
        assertFrame(cancel, width: 142, height: 49)
        XCTAssertEqual(cancel.frame.minX - confirm.frame.maxX, 12, accuracy: 1)

        launchMyPage(isMember: true, isDark: true)
        app.buttons[Identifier.resign].tap()
        assertFrame(app.otherElements[Identifier.resignDialog], width: 320, height: 189)
    }

    func test_memberAccountDeletionDimsBottomNavigationInBothAppearances() {
        for isDark in [false, true] {
            launchMyPage(isMember: true, isDark: isDark)
            let appearance = isDark ? "Dark" : "Light"
            let selectedTab = app.buttons.matching(
                NSPredicate(format: "identifier == %@ AND label == %@", "bottomNavigation", "My page")
            ).firstMatch
            XCTAssertTrue(selectedTab.waitForExistence(timeout: 2))
            let selectedColor = isDark
                ? UIColor.white
                : UIColor(red: 92 / 255, green: 101 / 255, blue: 255 / 255, alpha: 1)
            let before = app.screenshot()
            XCTAssertGreaterThan(matchingPixelCount(in: selectedTab.frame, image: before.image, expected: selectedColor), 20)

            app.buttons[Identifier.resign].tap()
            XCTAssertTrue(app.otherElements[Identifier.resignDialog].waitForExistence(timeout: 2))
            let after = app.screenshot()
            let attachment = XCTAttachment(screenshot: after)
            attachment.name = "Resign dialog \(appearance) full screen"
            attachment.lifetime = .keepAlways
            add(attachment)

            XCTAssertLessThan(matchingPixelCount(in: selectedTab.frame, image: after.image, expected: selectedColor), 5)
            app.buttons[Identifier.resignCancel].tap()
            XCTAssertFalse(app.otherElements[Identifier.resignDialog].exists)
        }
    }

    func test_resignDimConsumesTabTapAndNavigationReturnsAfterDismissal() {
        launchMyPage(isMember: true, isDark: false)
        let homeTab = app.buttons.matching(
            NSPredicate(format: "identifier == %@ AND label == %@", "bottomNavigation", "Home")
        ).firstMatch
        XCTAssertTrue(homeTab.waitForExistence(timeout: 2))

        app.buttons[Identifier.resign].tap()
        XCTAssertTrue(app.otherElements[Identifier.resignDialog].waitForExistence(timeout: 2))
        homeTab.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5)).tap()

        XCTAssertFalse(app.otherElements[Identifier.resignDialog].exists)
        XCTAssertTrue(app.otherElements[Identifier.screen].exists)
        homeTab.tap()
        XCTAssertTrue(app.buttons["home.quoteCard"].waitForExistence(timeout: 3))
    }

    func test_themeDialogShowsSelectsAndConfirms() {
        launchMyPage(isMember: true, isDark: false)

        app.buttons[Identifier.themeMenu].tap()

        let dialog = app.otherElements[Identifier.themeDialog]
        XCTAssertTrue(dialog.waitForExistence(timeout: 2))
        XCTAssertEqual(dialog.frame.width, app.frame.width - 40, accuracy: 1)
        XCTAssertEqual(dialog.frame.minX, 20, accuracy: 1)
        XCTAssertEqual(dialog.frame.height, 237, accuracy: 1)
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = "My Page theme dialog"
        attachment.lifetime = .keepAlways
        add(attachment)

        let darkTheme = app.buttons[Identifier.themeDark]
        XCTAssertEqual(darkTheme.value as? String, "unselected")
        darkTheme.tap()

        app.buttons[Identifier.themeConfirm].tap()
        XCTAssertFalse(dialog.waitForExistence(timeout: 1))
    }

    private func launchMyPage(isMember: Bool, isDark: Bool) {
        app.terminate()
        app.launchArguments = [
            "-ui-testing-my-page",
            isMember ? "-ui-testing-my-page-member" : "-ui-testing-my-page-guest",
            isDark ? "-ui-testing-my-page-dark" : "-ui-testing-my-page-light"
        ]
        app.launch()
        if isMember {
            XCTAssertTrue(app.otherElements[Identifier.screen].waitForExistence(timeout: 3))
        }
    }

    private func assertMenuFrames(
        file: StaticString = #filePath,
        line: UInt = #line
    ) {
        assertSingleScreenInset(app.buttons[Identifier.noticeMenu], height: 60, file: file, line: line)
        assertSingleScreenInset(app.buttons[Identifier.alertMenu], height: 60, file: file, line: line)
        assertSingleScreenInset(app.buttons[Identifier.themeMenu], height: 60, file: file, line: line)
    }

    private func assertSingleScreenInset(
        _ element: XCUIElement,
        height: CGFloat,
        file: StaticString = #filePath,
        line: UInt = #line
    ) {
        let inset: CGFloat = 20
        assertFrame(
            element,
            width: app.frame.width - (inset * 2),
            height: height,
            file: file,
            line: line
        )
        XCTAssertEqual(element.frame.minX, inset, accuracy: 1, file: file, line: line)
    }

    private func assertFrame(
        _ element: XCUIElement,
        width: CGFloat,
        height: CGFloat,
        file: StaticString = #filePath,
        line: UInt = #line
    ) {
        XCTAssertTrue(element.waitForExistence(timeout: 2), file: file, line: line)
        XCTAssertEqual(element.frame.width, width, accuracy: 1, file: file, line: line)
        XCTAssertEqual(element.frame.height, height, accuracy: 1, file: file, line: line)
    }

    private func matchingPixelCount(in area: CGRect, image: UIImage, expected: UIColor) -> Int {
        guard let cgImage = image.cgImage,
              let data = cgImage.dataProvider?.data,
              let pixels = CFDataGetBytePtr(data) else {
            XCTFail("Unable to read My Page screenshot pixels")
            return 0
        }

        var expectedRed: CGFloat = 0
        var expectedGreen: CGFloat = 0
        var expectedBlue: CGFloat = 0
        var expectedAlpha: CGFloat = 0
        guard expected.getRed(&expectedRed, green: &expectedGreen, blue: &expectedBlue, alpha: &expectedAlpha) else {
            XCTFail("Unable to resolve expected text color")
            return 0
        }

        let scale = CGFloat(cgImage.width) / app.frame.width
        let bounds = area.applying(CGAffineTransform(scaleX: scale, y: scale)).integral
        let expectedValues = [expectedRed, expectedGreen, expectedBlue].map { Int(($0 * 255).rounded()) }
        var matches = 0

        for y in max(0, Int(bounds.minY))..<min(cgImage.height, Int(bounds.maxY)) {
            for x in max(0, Int(bounds.minX))..<min(cgImage.width, Int(bounds.maxX)) {
                let offset = y * cgImage.bytesPerRow + x * 4
                let isMatch = zip(expectedValues, [Int(pixels[offset]), Int(pixels[offset + 1]), Int(pixels[offset + 2])])
                    .allSatisfy { abs($0 - $1) <= 2 }
                if isMatch {
                    matches += 1
                }
            }
        }

        return matches
    }
}

private enum Identifier {
    static let screen = "myPage.screen"
    static let memberCard = "myPage.memberCard"
    static let guestCard = "myPage.guestCard"
    static let noticeMenu = "myPage.noticeMenu"
    static let alertMenu = "myPage.alertMenu"
    static let themeMenu = "myPage.themeMenu"
    static let menuArrow = "myPage.menuArrow"
    static let themeDialog = "myPage.themeDialog"
    static let themeLight = "myPage.theme.light"
    static let themeDark = "myPage.theme.dark"
    static let themeConfirm = "myPage.themeConfirm"
    static let logout = "myPage.logout"
    static let resign = "myPage.resign"
    static let resignDialog = "myPage.resignDialog"
    static let resignConfirm = "myPage.resign.confirm"
    static let resignCancel = "myPage.resign.cancel"
}
