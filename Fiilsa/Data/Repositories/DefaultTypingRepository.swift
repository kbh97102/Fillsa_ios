import Foundation

struct DefaultTypingRepository: TypingRepository {
    private let apiClient: APIClientProtocol

    init(apiClient: APIClientProtocol = APIClientFactory.authenticated()) {
        self.apiClient = apiClient
    }

    func getTyping(dailyQuoteSeq: Int) async throws -> MemberTypingQuoteResponse {
        let request = APIRequest<EmptyRequestBody>(
            method: .get,
            path: APIEndpoint.typing(dailyQuoteSeq: dailyQuoteSeq)
        )
        return try await apiClient.send(request, responseType: MemberTypingQuoteResponse.self)
    }

    func getMemberQuoteDay(quoteDate: String) async throws -> MemberQuoteDay {
        let request = APIRequest<EmptyRequestBody>(
            method: .get,
            path: APIEndpoint.dailyQuote,
            queryItems: [.init(name: "quoteDate", value: quoteDate)]
        )
        return try await apiClient.send(request, responseType: MemberQuoteDay.self)
    }

    func postTyping(dailyQuoteSeq: Int, request requestBody: TypingQuoteRequest) async throws -> TypingSaveResponse {
        let request = APIRequest(
            method: .post,
            path: APIEndpoint.saveTyping(dailyQuoteSeq: dailyQuoteSeq),
            body: requestBody
        )
        return try await apiClient.send(request, responseType: TypingSaveResponse.self)
    }
}
