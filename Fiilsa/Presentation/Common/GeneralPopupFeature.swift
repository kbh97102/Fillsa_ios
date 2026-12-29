import ComposableArchitecture
import Foundation

@Reducer
struct GeneralPopupFeature {
    @ObservableState
    struct State: Equatable {
        enum VersionLookup: Equatable {
            case pending
            case checked(PopupResponse?)
        }
        var versionLookup: VersionLookup = .pending
        var hasLoaded = false
        var isLoading = false
        var queue: [PopupResponse] = []
        var currentPopup: PopupResponse?
        var openingPopupSeq: Int?

        var eventDestination: URL? {
            guard let popup = currentPopup, popup.popupType == "EVENT", popup.hasImage else { return nil }
            return popup.externalImageURL
        }
    }

    enum Action: Equatable {
        case loadIfNeeded
        case loaded([PopupResponse])
        case loadCancelled
        case imageTapped(seq: Int)
        case openFinished(seq: Int)
        case hideFinished(seq: Int)
        case dismissCurrent
        case dismissToday
        case nextPopup
    }

    @Dependency(\.openURL) private var openURL
    @Dependency(\.commonClient) private var commonClient
    @Dependency(\.hiddenPopupClient) private var hiddenPopupClient
    @Dependency(\.loadingClient) private var loadingClient

    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .loadIfNeeded:
                guard !state.hasLoaded, !state.isLoading else { return .none }
                state.isLoading = true
                let versionLookup = state.versionLookup

                return .run { send in
                    guard !Task.isCancelled else { return }
                    let token = await loadingClient.begin()
                    if !Task.isCancelled {
                        var wasCancelled = false
                        do {
                            try await hiddenPopupClient.clearAllIfNeeded()
                        } catch is CancellationError {
                            wasCancelled = true
                        } catch {}

                        var popups: [PopupResponse] = []

                        if !wasCancelled, !Task.isCancelled {
                            do {
                                let generalPopup = try await commonClient.getPopupGeneral()
                                let isHidden: Bool
                                do {
                                    isHidden = try await hiddenPopupClient.isHidden(generalPopup.popupSeq)
                                } catch is CancellationError {
                                    throw CancellationError()
                                } catch {
                                    isHidden = false
                                }
                                if !isHidden, !Task.isCancelled {
                                    popups.append(generalPopup)
                                }
                            } catch is CancellationError {
                                wasCancelled = true
                            } catch {}
                        }

                        if !wasCancelled, !Task.isCancelled {
                            do {
                                switch versionLookup {
                                case .pending:
                                    if let popup = try await commonClient.getPopupVersionUpdate(APIAppVersion.current) {
                                        popups.append(popup)
                                    }
                                case let .checked(popup):
                                    if let popup { popups.append(popup) }
                                }
                            } catch is CancellationError {
                                wasCancelled = true
                            } catch {}
                        }

                        if !Task.isCancelled {
                            if wasCancelled {
                                await send(.loadCancelled)
                            } else {
                                await send(.loaded(popups.sortedByPopupPriority()))
                            }
                        }
                    }
                    await loadingClient.end(token)
                }

            case let .loaded(popups):
                state.hasLoaded = true
                state.isLoading = false
                state.queue = popups
                state.openingPopupSeq = nil
                state.currentPopup = state.queue.isEmpty ? nil : state.queue.removeFirst()
                return .none

            case .loadCancelled:
                state.isLoading = false
                return .none

            case let .imageTapped(seq):
                guard state.currentPopup?.popupSeq == seq,
                      state.openingPopupSeq == nil,
                      let url = state.eventDestination
                else { return .none }
                state.openingPopupSeq = seq
                return .run { [openURL] send in
                    await openURL(url)
                    await send(.openFinished(seq: seq))
                }

            case let .openFinished(seq):
                guard state.openingPopupSeq == seq else { return .none }
                state.openingPopupSeq = nil
                return .none

            case let .hideFinished(seq):
                guard state.currentPopup?.popupSeq == seq else { return .none }
                return .send(.nextPopup)

            case .dismissCurrent:
                return .send(.nextPopup)

            case .dismissToday:
                guard let popup = state.currentPopup, popup.canHideToday else { return .none }
                return .run { send in
                    try? await hiddenPopupClient.add(popup.popupSeq)
                    await send(.hideFinished(seq: popup.popupSeq))
                }

            case .nextPopup:
                state.openingPopupSeq = nil
                state.currentPopup = state.queue.isEmpty ? nil : state.queue.removeFirst()
                return .none
            }
        }
    }
}

extension PopupResponse {
    var canHideToday: Bool {
        popupType == "NOTICE" || popupType == "EVENT"
    }

    var hasImage: Bool {
        !(imageUrl ?? "").isEmpty
    }
}

private extension Array where Element == PopupResponse {
    func sortedByPopupPriority() -> [PopupResponse] {
        sorted { lhs, rhs in
            popupPriority(lhs.popupType) < popupPriority(rhs.popupType)
        }
    }

    func popupPriority(_ type: String) -> Int {
        switch type {
        case "VERSION_UPDATE":
            return 1
        case "NOTICE":
            return 2
        case "EVENT":
            return 3
        default:
            return Int.max
        }
    }
}
