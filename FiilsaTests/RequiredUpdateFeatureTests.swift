import ComposableArchitecture
import Foundation
import Testing
@testable import Fiilsa

@MainActor
struct RequiredUpdateFeatureTests {
    @Test func unsupportedBlocksUntilExplicitSuccess() async {
        let saved = LockIsolated(false)
        let store = TestStore(initialState: RequiredUpdateFeature.State()) {
            RequiredUpdateFeature()
        } withDependencies: {
            $0.updatePolicy.setBlocked = { value in saved.setValue(value) }
            $0.commonClient.getPopupVersionUpdate = { _ in
                throw ErrorResponse(timestamp: "", httpStatus: 500, errorCode: 1007, message: "")
            }
            $0.continuousClock = TestClock()
        }
        await store.send(.check) {
            $0.didStart = true
            $0.requestID = 1
            $0.checking = true
        }
        await store.receive(.received(1, .required)) {
            $0.checking = false
            $0.isBlocked = true
        }
        #expect(saved.value)
        await store.send(.unsupportedVersion)
        await store.send(.received(1, .allowed(nil)))
        store.dependencies.commonClient.getPopupVersionUpdate = { _ in nil }
        await store.send(.check) {
            $0.requestID = 2
            $0.checking = true
        }
        await store.receive(.received(2, .allowed(nil))) {
            $0.isBlocked = false
            $0.checking = false
            $0.didAllowLaunch = true
        }
        await store.receive(.allowLaunch(nil))
        #expect(!saved.value)
    }

    @Test(arguments: [true, false])
    func timeoutPreservesKnownPolicy(blocked: Bool) async {
        let clock = TestClock()
        let store = TestStore(initialState: RequiredUpdateFeature.State()) {
            RequiredUpdateFeature()
        } withDependencies: {
            $0.updatePolicy.isBlocked = { blocked }
            $0.commonClient.getPopupVersionUpdate = { _ in
                try await clock.sleep(for: .seconds(10))
                return nil
            }
            $0.continuousClock = clock
        }
        await store.send(.check) {
            $0.didStart = true
            $0.isBlocked = blocked
            $0.requestID = 1
            $0.checking = true
        }
        await store.send(.check)
        await clock.advance(by: .seconds(3))
        await store.receive(.received(1, .unavailable)) {
            $0.checking = false
            $0.didAllowLaunch = !blocked
        }
        if !blocked { await store.receive(.allowLaunch(nil)) }
    }

    @Test func runtimeRejectionWinsOverInFlightCheck() async {
        let clock = TestClock()
        let store = TestStore(initialState: RequiredUpdateFeature.State()) {
            RequiredUpdateFeature()
        } withDependencies: {
            $0.commonClient.getPopupVersionUpdate = { _ in
                try await clock.sleep(for: .seconds(1))
                return nil
            }
            $0.continuousClock = clock
        }
        await store.send(.check) {
            $0.didStart = true
            $0.checking = true
            $0.requestID = 1
        }
        await store.send(.unsupportedVersion) {
            $0.isBlocked = true
            $0.checking = false
        }
        await clock.advance(by: .seconds(4))
        await store.send(.received(1, .allowed(nil)))
        #expect(store.state.isBlocked)
    }

    @Test func ordinaryServerFailureAllowsFirstLaunch() async {
        let store = TestStore(initialState: RequiredUpdateFeature.State()) {
            RequiredUpdateFeature()
        } withDependencies: {
            $0.commonClient.getPopupVersionUpdate = { _ in
                throw ErrorResponse(timestamp: "", httpStatus: 500, errorCode: 500, message: "")
            }
            $0.continuousClock = TestClock()
        }
        await store.send(.check) {
            $0.didStart = true
            $0.requestID = 1
            $0.checking = true
        }
        await store.receive(.received(1, .unavailable)) {
            $0.checking = false
            $0.didAllowLaunch = true
        }
        await store.receive(.allowLaunch(nil))
    }

    @Test func storeVisitDoesNotUnlock() async {
        let opened = LockIsolated<URL?>(nil)
        let store = TestStore(initialState: RequiredUpdateFeature.State(isBlocked: true)) {
            RequiredUpdateFeature()
        } withDependencies: {
            $0.openURL = .init { url in opened.setValue(url); return true }
        }
        await store.send(.updateTapped).finish()
        #expect(opened.value?.absoluteString == "https://apps.apple.com/app/id6792429569")
        #expect(store.state.isBlocked)
    }
}
