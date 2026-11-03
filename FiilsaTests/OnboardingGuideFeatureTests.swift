import ComposableArchitecture
import XCTest
@testable import Fiilsa

@MainActor
final class OnboardingGuideFeatureTests: XCTestCase {
    func testNextAndBackMoveOnePageAtATime() async {
        let store = TestStore(initialState: OnboardingGuideFeature.State()) {
            OnboardingGuideFeature()
        }
        await store.send(.nextTapped) { $0.currentPage = 1 }
        await store.send(.nextTapped) { $0.currentPage = 2 }
        await store.send(.backTapped) { $0.currentPage = 1 }
        await store.send(.backTapped) { $0.currentPage = 0 }
    }

    func testBackOnFirstPageAndSkipFinishTheGuide() async {
        let store = TestStore(initialState: OnboardingGuideFeature.State()) {
            OnboardingGuideFeature()
        }
        await store.send(.backTapped)
        await store.receive(.delegate(.finish))
        await store.send(.skipTapped)
        await store.receive(.delegate(.finish))
    }

    func testLastPageButtonFinishesTheGuide() async {
        var state = OnboardingGuideFeature.State()
        state.currentPage = 2
        let store = TestStore(initialState: state) { OnboardingGuideFeature() }
        await store.send(.nextTapped)
        await store.receive(.delegate(.finish))
    }
}
