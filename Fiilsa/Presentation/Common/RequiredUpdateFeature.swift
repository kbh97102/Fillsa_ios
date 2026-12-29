import ComposableArchitecture
import Foundation

@Reducer
struct RequiredUpdateFeature {
    @ObservableState
    struct State: Equatable {
        var isBlocked = false
        var didStart = false
        var didAllowLaunch = false
        var requestID = 0
        var checking = false
    }

    enum Result: Equatable {
        case allowed(PopupResponse?)
        case required
        case unavailable
    }

    enum Action: Equatable {
        case check
        case received(Int, Result)
        case unsupportedVersion
        case allowLaunch(PopupResponse?)
        case updateTapped
    }

    @Dependency(\.commonClient) var common
    @Dependency(\.updatePolicy) var policy
    @Dependency(\.continuousClock) var clock
    @Dependency(\.openURL) var openURL
    nonisolated private enum CancelID: Hashable { case check }

    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .check:
                guard !state.checking else { return .none }
                if !state.didStart {
                    state.didStart = true
                    state.isBlocked = state.isBlocked || policy.isBlocked()
                }
                state.checking = true
                state.requestID += 1
                let id = state.requestID
                return .merge(
                    .run { send in
                        let result: Result
                        do {
                            let popup = try await common.getPopupVersionUpdate(APIAppVersion.current)
                            if let popup, popup.popupType != "VERSION_UPDATE" {
                                result = .unavailable
                            } else {
                                result = .allowed(popup)
                            }
                        } catch let error as ErrorResponse where error.errorCode == 1007 {
                            result = .required
                        } catch {
                            result = .unavailable
                        }
                        if !Task.isCancelled { await send(.received(id, result)) }
                    },
                    .run { send in
                        try await clock.sleep(for: .seconds(3))
                        await send(.received(id, .unavailable))
                    }
                ).cancellable(id: CancelID.check)

            case .unsupportedVersion:
                state.checking = false
                state.isBlocked = true
                policy.setBlocked(true)
                return .cancel(id: CancelID.check)

            case let .received(id, result):
                guard state.checking, state.requestID == id else { return .none }
                state.checking = false
                let cancel = Effect<Action>.cancel(id: CancelID.check)
                var advisory: PopupResponse?
                switch result {
                case .required:
                    state.isBlocked = true
                    policy.setBlocked(true)
                case let .allowed(popup):
                    state.isBlocked = false
                    policy.setBlocked(false)
                    advisory = popup
                case .unavailable:
                    break
                }
                guard !state.isBlocked, !state.didAllowLaunch else { return cancel }
                state.didAllowLaunch = true
                return .merge(cancel, .send(.allowLaunch(advisory)))

            case .allowLaunch:
                return .none

            case .updateTapped:
                guard state.isBlocked, let url = URL(string: "https://apps.apple.com/app/id6792429569") else {
                    return .none
                }
                return .run { [openURL] _ in _ = await openURL(url) }
            }
        }
    }
}
