import ComposableArchitecture

struct TypingClient {
    var getTyping: @Sendable (_ dailyQuoteSeq: Int) async throws -> MemberTypingQuoteResponse
    var getMemberQuoteDay: @Sendable (_ quoteDate: String) async throws -> MemberQuoteDay
    var postTyping: @Sendable (_ dailyQuoteSeq: Int, _ request: TypingQuoteRequest) async throws -> TypingSaveResponse
}

extension TypingClient: DependencyKey {
    static let liveValue: TypingClient = {
        let repository = LiveRepositories.typing

        return TypingClient(
            getTyping: { dailyQuoteSeq in
                try await repository.getTyping(dailyQuoteSeq: dailyQuoteSeq)
            },
            getMemberQuoteDay: { quoteDate in
                try await repository.getMemberQuoteDay(quoteDate: quoteDate)
            },
            postTyping: { dailyQuoteSeq, request in
                try await repository.postTyping(dailyQuoteSeq: dailyQuoteSeq, request: request)
            }
        )
    }()
}

extension DependencyValues {
    var typingClient: TypingClient {
        get { self[TypingClient.self] }
        set { self[TypingClient.self] = newValue }
    }
}
