import SwiftUI
import UIKit
import XCTest
@testable import Fiilsa

@MainActor
final class TypingQuoteBodySectionTests: XCTestCase {
    func testMarkedKoreanTextIsAvailableToSaveWhileVisible() throws {
        var savedInput = ""
        let view = TypingQuoteBodySection(
            quote: "가",
            write: Binding(get: { savedInput }, set: { savedInput = $0 }),
            isInputEnabled: false
        )
        let host = UIHostingController(rootView: view)
        let window = UIWindow(frame: CGRect(x: 0, y: 0, width: 360, height: 200))
        window.rootViewController = host
        window.makeKeyAndVisible()
        host.loadViewIfNeeded()
        host.view.frame = CGRect(x: 0, y: 0, width: 360, height: 200)
        host.view.layoutIfNeeded()

        let textView = try XCTUnwrap(findTextView(in: host.view))
        textView.setMarkedText("가", selectedRange: NSRange(location: 1, length: 0))
        XCTAssertNotNil(textView.markedTextRange)
        textView.delegate?.textViewDidChange?(textView)

        XCTAssertEqual(savedInput, "가")
    }

    private func findTextView(in view: UIView) -> UITextView? {
        if let textView = view as? UITextView { return textView }
        return view.subviews.lazy.compactMap(findTextView).first
    }
}
