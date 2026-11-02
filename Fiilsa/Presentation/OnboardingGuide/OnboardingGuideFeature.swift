import ComposableArchitecture

@Reducer
struct OnboardingGuideFeature {
    @ObservableState
    struct State: Equatable {
        var currentPage = 0
    }

    enum Action: Equatable {
        case pageChanged(Int)
        case backTapped
        case nextTapped
        case skipTapped
        case delegate(Delegate)

        enum Delegate: Equatable {
            case finish
        }
    }

    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case let .pageChanged(page):
                state.currentPage = min(max(page, 0), 2)
                return .none
            case .backTapped:
                guard state.currentPage > 0 else { return .send(.delegate(.finish)) }
                state.currentPage -= 1
                return .none
            case .nextTapped:
                guard state.currentPage < 2 else { return .send(.delegate(.finish)) }
                state.currentPage += 1
                return .none
            case .skipTapped:
                return .send(.delegate(.finish))
            case .delegate:
                return .none
            }
        }
    }
}
