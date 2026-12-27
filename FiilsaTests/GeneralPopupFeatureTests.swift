import ComposableArchitecture
import Foundation
import Testing
@testable import Fiilsa

private let form = "https://docs.google.com/forms/example?usp=dialog"

private func popup(
    _ seq: Int = 1, type: String = "EVENT", link: String? = "EXTERNAL",
    url: String? = form, image: String? = "https://example.com/event.png"
) -> PopupResponse {
    PopupResponse(popupSeq: seq, popupType: type, title: "이벤트", content: "",
                  imageUrl: image, linkType: link, linkUrl: url)
}

@MainActor
struct PopupResponseTests {
    @Test func decodeLinksAndLegacyResponses() throws {
        for fields in ["", #","linkType":"NONE","linkUrl":null"#, #","linkType":"FUTURE""#,
                       #","linkType":"EXTERNAL","linkUrl":"https://docs.google.com/forms/example?usp=dialog""#] {
            let json = #"{"popupSeq":1,"popupType":"EVENT","imageUrl":"https://example.com/event.png"\#(fields)}"#
            let decoded = try JSONDecoder().decode(PopupResponse.self, from: Data(json.utf8))
            #expect(decoded.externalImageURL?.absoluteString == (fields.contains("EXTERNAL") ? form : nil))
        }
    }

    @Test func rejectInvalidDestinations() {
        for address in ["", "/relative", "http://example.org", "https:///path",
                        "https://a b.com", "https://user@example.com", "custom://action"] {
            #expect(popup(url: address).externalImageURL == nil)
        }
    }
}

@MainActor
struct GeneralPopupFeatureTests {
    @Test(arguments: [true, false])
    func opensOnceAndKeepsPopup(accepted: Bool) async {
        let urls = LockIsolated<[URL]>([])
        let gate = AsyncStream<Void>.makeStream()
        let store = TestStore(initialState: GeneralPopupFeature.State(currentPopup: popup())) {
            GeneralPopupFeature()
        } withDependencies: {
            $0.openURL = .init { url in
                urls.withValue { $0.append(url) }
                for await _ in gate.stream {}
                return accepted
            }
        }
        await store.send(.imageTapped(seq: 1)) { $0.openingPopupSeq = 1 }
        await store.send(.imageTapped(seq: 1))
        gate.continuation.finish()
        await store.receive(.openFinished(seq: 1)) { $0.openingPopupSeq = nil }
        #expect(urls.value.map(\.absoluteString) == [form])
        #expect(store.state.currentPopup == popup())
    }

    @Test func unrelatedTapsDoNothing() async {
        for value in [popup(2), popup(type: "NOTICE"), popup(type: "VERSION_UPDATE"),
                      popup(link: nil), popup(link: "NONE"), popup(link: "DEEPLINK"),
                      popup(link: "UNKNOWN"), popup(url: nil), popup(image: nil), popup(image: "")] {
            let store = TestStore(initialState: GeneralPopupFeature.State(currentPopup: value)) {
                GeneralPopupFeature()
            }
            await store.send(.imageTapped(seq: 1))
            await store.finish()
        }
    }

    @Test(arguments: [true, false])
    func versionPrecedesVisibleEvent(hidden: Bool) async {
        let event = popup()
        let version = popup(2, type: "VERSION_UPDATE")
        let store = TestStore(initialState: GeneralPopupFeature.State()) {
            GeneralPopupFeature()
        } withDependencies: {
            $0.loadingClient = loadingTestClient(LoadingRegistry())
            $0.commonClient.getPopupGeneral = { event }
            $0.commonClient.getPopupVersionUpdate = { _ in version }
            $0.hiddenPopupClient.clearAllIfNeeded = {}
            $0.hiddenPopupClient.isHidden = { seq in seq == 1 && hidden }
        }
        await store.send(.loadIfNeeded) { $0.isLoading = true }
        await store.receive(.loaded(hidden ? [version] : [version, event])) {
            $0.isLoading = false
            $0.hasLoaded = true
            $0.currentPopup = version
            $0.queue = hidden ? [] : [event]
        }
        await store.send(.dismissCurrent)
        await store.receive(.nextPopup) {
            $0.currentPopup = hidden ? nil : event
            $0.queue = []
        }
    }

    @Test func versionCannotBeHiddenForToday() async {
        let version = popup(type: "VERSION_UPDATE")
        let store = TestStore(initialState: GeneralPopupFeature.State(currentPopup: version)) {
            GeneralPopupFeature()
        } withDependencies: {
            $0.hiddenPopupClient.add = { _ in Issue.record("버전 팝업은 숨김 저장 대상이 아님") }
        }
        await store.send(.dismissToday)
        await store.finish()
    }

    @Test func hideImageNoticeSavesOnlyItsSequence() async {
        let saved = LockIsolated<[Int]>([])
        let notice = popup(30004, type: "NOTICE", link: "NONE", url: nil)
        let store = TestStore(initialState: GeneralPopupFeature.State(currentPopup: notice)) {
            GeneralPopupFeature()
        } withDependencies: {
            $0.hiddenPopupClient.add = { seq in saved.withValue { $0.append(seq) } }
        }
        await store.send(.dismissToday)
        await store.receive(.hideFinished(seq: 30004))
        await store.receive(.nextPopup) { $0.currentPopup = nil }
        #expect(saved.value == [30004])
    }

    @Test func lateCompletionDoesNotUnlockNextPopup() async {
        let state = GeneralPopupFeature.State(currentPopup: popup(2), openingPopupSeq: 2)
        let store = TestStore(initialState: state) { GeneralPopupFeature() }
        await store.send(.openFinished(seq: 1))
    }

    @Test func hideTodayCannotDismissNextPopupAfterClose() async {
        let saved = LockIsolated<[Int]>([])
        let gate = AsyncStream<Void>.makeStream()
        let state = GeneralPopupFeature.State(queue: [popup(2)], currentPopup: popup())
        let store = TestStore(initialState: state) { GeneralPopupFeature() } withDependencies: {
            $0.hiddenPopupClient.add = { seq in
                saved.withValue { $0.append(seq) }
                for await _ in gate.stream {}
            }
        }
        await store.send(.dismissToday)
        await store.send(.dismissCurrent)
        await store.receive(.nextPopup) {
            $0.queue = []
            $0.currentPopup = popup(2)
        }
        gate.continuation.finish()
        await store.receive(.hideFinished(seq: 1))
        #expect(saved.value == [1])
    }
}
