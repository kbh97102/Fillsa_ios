import XCTest

final class HomeUITests: XCTestCase {
    @MainActor
    func testInvalidBannerImageKeepsCalendarAtNoBannerPosition() {
        let app = XCUIApplication()
        var calendarY: CGFloat?
        for extraArguments in [[], ["-ui-testing-invalid-banner-image"]] {
            app.launchArguments = ["-ui-testing-home"] + extraArguments
            app.launch()
            let calendar = app.buttons["home.calendarTrigger"]
            XCTAssertTrue(calendar.waitForExistence(timeout: 5))
            XCTAssertFalse(app.descendants(matching: .any)["home.activeBanner"].exists)
            if let calendarY {
                XCTAssertEqual(calendar.frame.minY, calendarY, accuracy: 1)
            } else {
                calendarY = calendar.frame.minY
            }
            app.terminate()
        }
    }

    @MainActor
    func testSelectedDayShowsFlameOnlyWhenTodayCompleted() throws {
        for isCompleted in [false, true] {
            for isDark in [false, true] {
                let app = XCUIApplication()
                app.launchArguments = ["-ui-testing-home"]
                    + (isCompleted ? ["-ui-testing-home-selected-completed"] : [])
                    + (isDark ? ["ui-testing-theme-dark"] : [])
                app.launch()

                XCTAssertTrue(app.buttons["home.quoteCard"].waitForExistence(timeout: 3))
                let attachment = XCTAttachment(screenshot: app.screenshot())
                attachment.name = "home-selected-\(isCompleted ? "completed" : "incomplete")-\(isDark ? "dark" : "light")-full-frame"
                attachment.lifetime = .keepAlways
                add(attachment)
                XCTAssertEqual(app.images["home.weekFlame.2026-08-16"].exists, isCompleted)
                app.terminate()
            }
        }
    }

    @MainActor
    func testLocaleSwitchEdgeHitAreaDoesNotOpenTyping() throws {
        for isDark in [false, true] {
            let app = XCUIApplication()
            app.launchArguments = ["-ui-testing-home"] + (isDark ? ["ui-testing-theme-dark"] : [])
            app.launch()

            let toggle = app.buttons["home.localeSwitch"]
            XCTAssertTrue(toggle.waitForExistence(timeout: 3))
            XCTAssertEqual(toggle.value as? String, "kor")
            let card = app.buttons["home.quoteCard"]
            XCTAssertTrue(card.exists)

            // Visible Figma switch is 60×28pt, right-aligned with the card and 4pt above it.
            let origin = app.coordinate(withNormalizedOffset: .zero)
            let leftEdge = origin.withOffset(CGVector(dx: card.frame.maxX - 66, dy: card.frame.minY - 18))
            leftEdge.tap()
            XCTAssertEqual(toggle.value as? String, "eng")
            XCTAssertTrue(app.buttons["home.quoteCard"].exists)

            let rightEdge = origin.withOffset(CGVector(dx: card.frame.maxX + 6, dy: card.frame.minY - 18))
            rightEdge.tap()
            XCTAssertEqual(toggle.value as? String, "kor")
            XCTAssertTrue(app.buttons["home.quoteCard"].exists)

            // The quote card's accessibility frame begins above its visible card.
            // The visible switch begins 19pt above that frame; tap 6pt above the switch.
            let upperEdge = origin.withOffset(CGVector(dx: card.frame.maxX - 30, dy: card.frame.minY - 25))
            upperEdge.tap()
            XCTAssertEqual(toggle.value as? String, "eng")
            XCTAssertTrue(app.buttons["home.quoteCard"].exists)

            let lowerEdge = origin.withOffset(CGVector(dx: card.frame.maxX - 30, dy: card.frame.minY - 2))
            lowerEdge.tap()
            XCTAssertEqual(toggle.value as? String, "kor")
            XCTAssertTrue(app.buttons["home.quoteCard"].exists)

            let attachment = XCTAttachment(screenshot: app.screenshot())
            attachment.name = "Home locale expanded hit area \(isDark ? "Dark" : "Light") full screen"
            attachment.lifetime = .keepAlways
            add(attachment)

            app.buttons["home.quoteCard"].tap()
            XCTAssertTrue(app.staticTexts["오늘의 문장을 따라 써주세요."].waitForExistence(timeout: 2))
            app.terminate()
        }
    }

    @MainActor
    func testYearMenuDoesNotGroupDigits() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home", "-ui-testing-home-calendar-open"]
        app.launch()
        let year = app.buttons["2026년"]
        XCTAssertTrue(year.waitForExistence(timeout: 3))
        year.tap()
        XCTAssertTrue(app.buttons["2025년"].waitForExistence(timeout: 2))
        XCTAssertFalse(app.buttons["2,025년"].exists)
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = "home-year-menu-full-frame"
        attachment.lifetime = .keepAlways
        add(attachment)
    }

    @MainActor
    func testCopyAndTypingPrompt() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home"]
        app.launch()
        XCTAssertTrue(app.buttons["home.copy"].waitForExistence(timeout: 3))
        app.buttons["home.copy"].tap()
        XCTAssertTrue(app.staticTexts["복사되었습니다."].waitForExistence(timeout: 2))
        let copy = XCTAttachment(screenshot: app.screenshot())
        copy.name = "home-copy-full-frame"
        copy.lifetime = .keepAlways
        add(copy)
        app.buttons["home.quoteCard"].tap()
        XCTAssertTrue(app.staticTexts["오늘의 문장을 따라 써주세요."].waitForExistence(timeout: 2))
        let typing = XCTAttachment(screenshot: app.screenshot())
        typing.name = "typing-prompt-full-frame"
        typing.lifetime = .keepAlways
        add(typing)
    }

    @MainActor
    func testRegisteredImageShowsViewLabel() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home", "-ui-testing-home-image-wide"]
        app.launch()
        let image = app.buttons["home.registerImage"]
        XCTAssertTrue(image.waitForExistence(timeout: 3))
        XCTAssertTrue(image.label.contains("이미지 보기"))
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = "home-image-registered-full-frame"
        attachment.lifetime = .keepAlways
        add(attachment)
    }

    @MainActor
    func testCachedWeeklyDatesChangeQuoteWithoutLoadingOverlay() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home", "-ui-testing-home-weekly-cache"]
        app.launch()

        let card = app.buttons["home.quoteCard"]
        XCTAssertTrue(card.waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["오늘의 명언"].exists)
        NSLog("WEEKLY_VIDEO_READY")
        Thread.sleep(forTimeInterval: 1.5)
        app.buttons["15"].tap()
        XCTAssertTrue(app.staticTexts["15일의 명언"].waitForExistence(timeout: 2))
        XCTAssertFalse(app.images["globalLoading.spinner"].exists)
        Thread.sleep(forTimeInterval: 1.5)
        app.buttons["14"].tap()
        XCTAssertTrue(app.staticTexts["14일의 명언"].waitForExistence(timeout: 2))
        Thread.sleep(forTimeInterval: 1.5)
    }

    @MainActor
    func testOversizedImageFixtureShowsCompletedDialog() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home", "-ui-testing-home-image-size-upload"]
        app.launch()

        let dialog = app.otherElements["home.imageDialog"]
        XCTAssertTrue(dialog.waitForExistence(timeout: 8))
        let changeButton = app.buttons["이미지 변경"]
        XCTAssertGreaterThanOrEqual(changeButton.frame.minX, app.frame.minX)
        XCTAssertLessThanOrEqual(changeButton.frame.maxX, app.frame.maxX)
        XCTAssertTrue(app.buttons["삭제하기"].exists)

    }

    @MainActor
    func testGlobalLoadingDimsScreenAndBlocksHomeTouches() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home", "-ui-testing-global-loading"]
        app.launch()

        let spinner = app.images["globalLoading.spinner"]
        XCTAssertTrue(spinner.waitForExistence(timeout: 2))
        XCTAssertEqual(spinner.frame.midX, app.frame.midX, accuracy: 1)
        XCTAssertEqual(spinner.frame.midY, app.frame.midY, accuracy: 1)
        XCTAssertEqual(
            rgb(at: CGPoint(x: 10, y: 100), in: app.screenshot().image, appFrame: app.frame),
            "204,191,163"
        )

        let quoteCard = app.buttons["home.quoteCard"]
        XCTAssertTrue(quoteCard.exists)
        app.coordinate(withNormalizedOffset: .zero)
            .withOffset(CGVector(dx: quoteCard.frame.midX, dy: quoteCard.frame.midY))
            .tap()
        XCTAssertTrue(quoteCard.exists)
        XCTAssertFalse(app.buttons["저장하기"].exists)
    }

    @MainActor
    func testQuoteActionsUseFigmaProportionsWithinScreenInsets() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home"]
        app.launch()

        let copy = app.buttons["home.copy"]
        let share = app.buttons["home.share"]
        let like = app.buttons["home.like"]
        let image = app.buttons["home.registerImage"]
        XCTAssertTrue(image.waitForExistence(timeout: 2))

        XCTAssertEqual(copy.frame.minX, 20, accuracy: 1)
        XCTAssertEqual(image.frame.maxX, app.frame.maxX - 20, accuracy: 1)
        XCTAssertEqual(copy.frame.width, share.frame.width, accuracy: 1)
        XCTAssertEqual(share.frame.width, like.frame.width, accuracy: 1)
        XCTAssertEqual(copy.frame.width / image.frame.width, 70.0 / 107.0, accuracy: 0.02)
    }

    @MainActor
    func testImageDialogUsesFigmaAspectRatio() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home", "-ui-testing-home-image-modal"]
        app.launch()

        let dialog = app.otherElements["home.imageDialog"]
        XCTAssertTrue(dialog.waitForExistence(timeout: 2))
        XCTAssertEqual(dialog.frame.width / dialog.frame.height, 320.0 / 373.0, accuracy: 0.02)
        XCTAssertLessThan(app.buttons["확인"].frame.maxY, dialog.frame.maxY)
    }

    @MainActor
    func testImageDialogKeepsFrameForWideAndTallImages() throws {
        let app = XCUIApplication()
        var defaultFrame: CGRect?
        var defaultConfirmFrame: CGRect?
        for fixture in [nil, "-ui-testing-home-image-wide", "-ui-testing-home-image-tall"] {
            app.launchArguments = ["-ui-testing-home", "-ui-testing-home-image-modal"] + (fixture.map { [$0] } ?? [])
            app.launch()
            let dialog = app.otherElements["home.imageDialog"]
            XCTAssertTrue(dialog.waitForExistence(timeout: 3))
            let frame = dialog.frame
            let confirmFrame = app.buttons["확인"].frame
            if let defaultFrame, let defaultConfirmFrame {
                XCTAssertEqual(confirmFrame.minX, defaultConfirmFrame.minX, accuracy: 1)
                XCTAssertEqual(confirmFrame.minY, defaultConfirmFrame.minY, accuracy: 1)
                XCTAssertEqual(confirmFrame.width, defaultConfirmFrame.width, accuracy: 1)
                XCTAssertEqual(confirmFrame.height, defaultConfirmFrame.height, accuracy: 1)
                XCTAssertTrue(app.buttons["삭제하기"].exists)
                let screenshot = app.screenshot().image
                XCTAssertEqual(
                    rgb(at: CGPoint(x: defaultFrame.midX, y: defaultFrame.minY + 80), in: screenshot, appFrame: app.frame),
                    "255,0,0"
                )
                XCTAssertNotEqual(
                    rgb(at: CGPoint(x: defaultFrame.minX - 5, y: defaultFrame.midY), in: screenshot, appFrame: app.frame),
                    "255,0,0"
                )
            } else {
                XCTAssertEqual(frame.width, app.frame.width - 40, accuracy: 1)
                XCTAssertEqual(frame.width / frame.height, 320.0 / 373.0, accuracy: 0.02)
                XCTAssertEqual(frame.midX, app.frame.midX, accuracy: 1)
                defaultFrame = frame
                defaultConfirmFrame = confirmFrame
            }
            app.terminate()
        }
    }

    @MainActor
    func testCalendarPopupIsAnchoredToMonthButton() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home", "-ui-testing-home-calendar-open"]
        app.launch()

        let trigger = app.buttons["home.calendarTrigger"]
        let popup = app.otherElements["home.calendarPopup"]
        XCTAssertTrue(popup.waitForExistence(timeout: 2))
        XCTAssertEqual(popup.frame.minX, trigger.frame.minX, accuracy: 1)
        XCTAssertEqual(popup.frame.minY, trigger.frame.maxY + 6, accuracy: 1)
    }

    @MainActor
    func testStreakTooltipArrowIsAnchoredToStatusButton() throws {
        let app = XCUIApplication()
        app.launchArguments = [
            "-ui-testing-home",
            "-ui-testing-home-zero-streak",
            "-ui-testing-home-streak-tooltip"
        ]
        app.launch()

        let trigger = app.buttons["home.streakStatus"]
        let tooltip = app.otherElements["home.streakTooltip"]
        XCTAssertTrue(tooltip.waitForExistence(timeout: 2))
        XCTAssertEqual(tooltip.frame.minY, trigger.frame.maxY + 7, accuracy: 1)
        XCTAssertEqual(tooltip.frame.maxX - 26.5, trigger.frame.midX, accuracy: 1)
    }

    @MainActor
    func testHomeDateAndStreakUseFigmaInsets() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home"]
        app.launch()

        let month = app.buttons["home.calendarTrigger"]
        let streak = app.buttons["home.streakStatus"]
        let selectedDay = app.buttons["16"]
        XCTAssertTrue(month.waitForExistence(timeout: 2))
        XCTAssertTrue(streak.waitForExistence(timeout: 2))
        XCTAssertTrue(selectedDay.waitForExistence(timeout: 2))

        XCTAssertEqual(month.frame.minX, 20, accuracy: 1)
        XCTAssertEqual(selectedDay.frame.maxX, app.frame.maxX - 20, accuracy: 1)
        XCTAssertEqual(streak.frame.maxX, app.frame.maxX - 56, accuracy: 1)
    }

    @MainActor
    func testHomeWeekSwipeShowsOlderDaysWithoutChangingQuote() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home"]
        app.launch()

        let currentDay = app.buttons["16"]
        XCTAssertTrue(currentDay.waitForExistence(timeout: 2))
        let quote = "사랑이라는 선물은 억지로 줄 수 없고 받아들여지기를 기다릴 뿐이다."
        XCTAssertTrue(app.staticTexts[quote].exists)
        let initialScreenshot = XCTAttachment(screenshot: app.screenshot())
        initialScreenshot.name = "Home date strip initial Light"
        initialScreenshot.lifetime = .keepAlways
        add(initialScreenshot)

        currentDay.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5))
            .press(forDuration: 0.05, thenDragTo: app.buttons["10"].coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5)))

        XCTAssertTrue(app.buttons["9"].waitForExistence(timeout: 2))
        XCTAssertFalse(app.buttons["16"].exists)
        XCTAssertTrue(app.staticTexts[quote].exists)
        let olderScreenshot = XCTAttachment(screenshot: app.screenshot())
        olderScreenshot.name = "Home date strip older week Light"
        olderScreenshot.lifetime = .keepAlways
        add(olderScreenshot)

        app.buttons["3"].coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5))
            .press(forDuration: 0.05, thenDragTo: app.buttons["9"].coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5)))
        XCTAssertTrue(app.buttons["16"].waitForExistence(timeout: 2))

        app.terminate()
        app.launchArguments = ["-ui-testing-home", "ui-testing-theme-dark"]
        app.launch()
        XCTAssertTrue(app.buttons["16"].waitForExistence(timeout: 2))
        let darkSettled = expectation(description: "dark Home layout settled")
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { darkSettled.fulfill() }
        wait(for: [darkSettled], timeout: 1)
        let darkScreenshot = XCTAttachment(screenshot: app.screenshot())
        darkScreenshot.name = "Home date strip initial Dark"
        darkScreenshot.lifetime = .keepAlways
        add(darkScreenshot)
    }

    @MainActor
    func testAnswerRecordButtonRemainsVisibleAboveKeyboard() throws {
        XCUIDevice.shared.orientation = .portrait
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home"]
        app.terminate()
        app.launch()

        let answer = app.textViews["home.answer"]
        XCTAssertTrue(answer.waitForExistence(timeout: 2))
        answer.tap()
        answer.typeText("홈에 남기는 답변")

        XCTAssertTrue(app.keyboards.element.waitForExistence(timeout: 2))
        XCTAssertTrue(app.descendants(matching: .any)["bottomNavigation"].waitForNonExistence(timeout: 2))
        let recordAnswer = app.buttons["home.answerRecord"]
        let recordAnswerIsHittable = XCTNSPredicateExpectation(
            predicate: NSPredicate(format: "isHittable == true"),
            object: recordAnswer
        )
        XCTAssertEqual(XCTWaiter.wait(for: [recordAnswerIsHittable], timeout: 2), .completed)

        recordAnswer.tap()
        XCTAssertTrue(app.staticTexts["답변을 기록했어요."].waitForExistence(timeout: 2))
        XCTAssertTrue(app.buttons["home.answerEdit"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.keyboards.element.waitForNonExistence(timeout: 2))
    }

    @MainActor
    func testHomeRendersTheFigmaQuestionAndAnswerState() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home"]
        app.launch()

        XCTAssertTrue(app.buttons["home.quoteCard"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["오늘의 질문"].exists)
        XCTAssertTrue(app.staticTexts["등록된 질문이 없어요."].exists)
        XCTAssertFalse(app.staticTexts["누군가의 호의를 한참 뒤에야 받아들인 적 있나요?"].exists)
        XCTAssertTrue(app.textViews["home.answer"].exists)
        XCTAssertTrue(app.buttons["home.answerRecord"].exists)
        XCTAssertTrue(app.buttons["home.registerImage"].exists)
        XCTAssertFalse(app.staticTexts["광고가 들어가는 영역입니다."].exists)
    }

    @MainActor
    func testHomeFixtureStaysLightAfterTheAppStartupTask() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home"]
        app.launch()

        XCTAssertTrue(app.buttons["home.quoteCard"].waitForExistence(timeout: 2))
        let startupSettled = expectation(description: "startup task settled")
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { startupSettled.fulfill() }
        wait(for: [startupSettled], timeout: 1)

        let image = app.screenshot().image
        XCTAssertEqual(rgb(at: CGPoint(x: 10, y: 100), in: image, appFrame: app.frame), "255,239,204")
    }

    @MainActor
    func testDarkTypingSaveButtonUsesVisibleWhiteFill() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home", "ui-testing-theme-dark"]
        app.launch()

        let quoteCard = app.buttons["home.quoteCard"]
        XCTAssertTrue(quoteCard.waitForExistence(timeout: 2))
        quoteCard.tap()

        let save = app.buttons["저장하기"]
        XCTAssertTrue(save.waitForExistence(timeout: 2))
        let image = app.screenshot().image
        XCTAssertEqual(
            rgb(
                at: CGPoint(x: save.frame.minX + 4, y: save.frame.midY),
                in: image,
                appFrame: app.frame
            ),
            "255,255,255"
        )
    }

    @MainActor
    func testLightTypingSaveButtonUsesDarkBorder() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home"]
        app.launch()

        let quoteCard = app.buttons["home.quoteCard"]
        XCTAssertTrue(quoteCard.waitForExistence(timeout: 2))
        quoteCard.tap()

        let save = app.buttons["저장하기"]
        XCTAssertTrue(save.waitForExistence(timeout: 2))
        let image = app.screenshot().image
        XCTAssertEqual(
            rgb(
                at: CGPoint(x: save.frame.minX + 0.5, y: save.frame.midY),
                in: image,
                appFrame: app.frame
            ),
            "33,33,33"
        )
    }

    @MainActor
    func testHomeCalendarAndQuestionRemainInHome() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui-testing-home"]
        app.launch()

        XCTAssertTrue(app.buttons["home.calendarTrigger"].waitForExistence(timeout: 2))
        app.buttons["home.calendarTrigger"].tap()
        XCTAssertTrue(app.otherElements["home.calendarPopup"].waitForExistence(timeout: 2))

        app.buttons["home.calendarTrigger"].tap()
        XCTAssertFalse(app.otherElements["home.calendarPopup"].exists)

        let answer = app.textViews["home.answer"]
        answer.tap()
        answer.typeText("홈에 남기는 답변")
        app.buttons["home.answerRecord"].tap()
        XCTAssertTrue(app.buttons["home.answerEdit"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["답변을 기록했어요."].exists)
    }

    private func rgb(at point: CGPoint, in image: UIImage, appFrame: CGRect) -> String? {
        guard let cgImage = image.cgImage else { return nil }
        let scale = CGFloat(cgImage.width) / appFrame.width
        let x = Int((point.x * scale).rounded())
        let y = Int((point.y * scale).rounded())
        guard x >= 0, x < cgImage.width, y >= 0, y < cgImage.height,
              let data = cgImage.dataProvider?.data else { return nil }
        let bytes = CFDataGetBytePtr(data)
        let offset = y * cgImage.bytesPerRow + x * 4
        return "\(bytes![offset]),\(bytes![offset + 1]),\(bytes![offset + 2])"
    }
}
