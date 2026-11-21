protocol TypingRepository {
    func getTyping(dailyQuoteSeq: Int) async throws -> MemberTypingQuoteResponse
    func getMemberQuoteDay(quoteDate: String) async throws -> MemberQuoteDay
    func postTyping(dailyQuoteSeq: Int, request: TypingQuoteRequest) async throws -> TypingSaveResponse
}
