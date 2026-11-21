import ComposableArchitecture
import Foundation
import Testing
import Alamofire
@testable import Fiilsa

@Suite("Typing save result")
struct TypingFeatureTests {
    private static let today = Date(timeIntervalSince1970: 1_792_886_400) // 2026-10-25 UTC

    private static func day(date: String, seq: Int = 7, completed: Bool?) -> MemberQuoteDay {
        MemberQuoteDay(
            date: date, dayOfWeek: "", state: "done", dailyQuoteSeq: seq,
            korQuote: "원문", engQuote: nil, korAuthor: "작가", engAuthor: nil,
            authorUrl: nil, questionKo: nil, questionEn: nil, answer: nil,
            answeredAt: nil, likeYn: "N", imagePath: nil, completed: completed
        )
    }

    @Test @MainActor
    func saveUsesCurrentCompletionEvenWhenV2FlagsAreFalse() async {
        let today = FillsaCalendarDateSupport.quoteDateString(for: Self.today)
        for (quoteDate, completed, writtenToday, expected) in [
            (today, true, true, TypingSaveResult.streak),
            (today, true, false, .streak),
            ("2026-10-20", true, true, .completed),
            ("2026-10-20", true, false, .encouragement),
            (today, false, false, .incomplete),
            ("2026-10-20", false, true, .incomplete)
        ] {
            let store = TestStore(initialState: TypingFeature.State(
                dailyQuoteSeq: 7, korTyping: "이미 저장한 내용", quoteDate: quoteDate
            )) { TypingFeature() } withDependencies: {
                $0.date.now = Self.today
                $0.typingClient.postTyping = { _, _ in
                    TypingSaveResponse(memberQuoteSeq: 1, completedChanged: false, todayCompletedChanged: false)
                }
                $0.typingClient.getMemberQuoteDay = { requestedDate in
                    #expect(requestedDate == quoteDate)
                    return Self.day(date: quoteDate, completed: completed)
                }
                $0.commonClient.getMemberStreaks = {
                    MemberStreakResponse(currentStreak: writtenToday ? 1 : 0, isTodayWritten: writtenToday)
                }
            }
            await store.send(.saveTapped) { $0.isSaving = true }
            await store.receive(.typingSaved(.success(expected))) {
                $0.isSaving = false
                $0.saveResult = expected
            }
            #expect(store.state.korTyping == "이미 저장한 내용")
        }
    }

    @Test @MainActor
    func incompleteCancelAndRetryShowsPopupAgain() async {
        let store = TestStore(initialState: TypingFeature.State(
            dailyQuoteSeq: 7, korTyping: "중간까지", quoteDate: "2026-10-25", saveResult: .incomplete
        )) { TypingFeature() } withDependencies: {
            $0.date.now = Self.today
            $0.typingClient.postTyping = { _, _ in
                TypingSaveResponse(memberQuoteSeq: 1, completedChanged: false, todayCompletedChanged: false)
            }
            $0.typingClient.getMemberQuoteDay = { _ in
                Self.day(date: "2026-10-25", completed: false)
            }
            $0.commonClient.getMemberStreaks = { MemberStreakResponse(currentStreak: 0, isTodayWritten: false) }
        }
        await store.send(.resultCancelled) { $0.saveResult = nil }
        #expect(store.state.korTyping == "중간까지")
        await store.send(.saveTapped) { $0.isSaving = true }
        await store.receive(.typingSaved(.success(.incomplete))) {
            $0.isSaving = false
            $0.saveResult = .incomplete
        }
        await store.send(.resultConfirmed) { $0.saveResult = nil }
    }

    @Test @MainActor
    func mismatchedDailyRecordDoesNotClaimIncomplete() async {
        for day in [
            Self.day(date: "2026-10-24", seq: 8, completed: true),
            Self.day(date: "2026-10-23", completed: true),
            Self.day(date: "2026-10-24", completed: nil)
        ] {
            let store = TestStore(initialState: TypingFeature.State(
                dailyQuoteSeq: 7, korTyping: "과거 문장", quoteDate: "2026-10-24"
            )) { TypingFeature() } withDependencies: {
                $0.typingClient.postTyping = { _, _ in
                    TypingSaveResponse(memberQuoteSeq: 1, completedChanged: true, todayCompletedChanged: false)
                }
                $0.typingClient.getMemberQuoteDay = { _ in day }
            }
            await store.send(.saveTapped) { $0.isSaving = true }
            await store.receive(.typingSaved(.failure(.defaultError))) { $0.isSaving = false }
            #expect(store.state.saveResult == nil)
        }
    }

    @Test
    func typingRepositoryReadsCompletionForSavedDate() async throws {
        TypingDailyURLProtocol.requests = AsyncStream<URLComponents>.makeStream()
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [TypingDailyURLProtocol.self]
        let repository = DefaultTypingRepository(apiClient: APIClient(session: Session(configuration: configuration)))

        let day = try await repository.getMemberQuoteDay(quoteDate: "2026-10-24")

        var requests = TypingDailyURLProtocol.requests.stream.makeAsyncIterator()
        let request = try #require(await requests.next())
        #expect(request.path == "/api/v2/member-quotes/daily")
        #expect(request.query == "quoteDate=2026-10-24")
        #expect(day.date == "2026-10-24")
        #expect(day.dailyQuoteSeq == 7)
        #expect(day.completed == true)
    }

    @Test @MainActor
    func completionConfirmationReturnsHome() async {
        for result in [TypingSaveResult.completed, .streak, .encouragement] {
            let store = TestStore(initialState: TypingFeature.State(saveResult: result)) { TypingFeature() }
            await store.send(.resultConfirmed) { $0.saveResult = nil }
            await store.receive(.delegate(.back))
        }
    }

    @Test @MainActor
    func statusLookupFailureKeepsInputWithoutSuccessPopup() async {
        let store = TestStore(initialState: TypingFeature.State(
            dailyQuoteSeq: 7, korTyping: "보존할 입력", quoteDate: "2026-10-25"
        )) { TypingFeature() } withDependencies: {
            $0.typingClient.postTyping = { _, _ in
                TypingSaveResponse(memberQuoteSeq: 1, completedChanged: true, todayCompletedChanged: true)
            }
            $0.typingClient.getMemberQuoteDay = { _ in throw ErrorResponse.defaultError }
            $0.commonClient.getMemberStreaks = { MemberStreakResponse(currentStreak: 1, isTodayWritten: true) }
        }
        await store.send(.saveTapped) { $0.isSaving = true }
        await store.receive(.typingSaved(.failure(.defaultError))) { $0.isSaving = false }
        #expect(store.state.korTyping == "보존할 입력")
        #expect(store.state.saveResult == nil)
    }

    @Test @MainActor
    func backSavesWithoutCompletionLookup() async {
        let store = TestStore(initialState: TypingFeature.State(dailyQuoteSeq: 7)) { TypingFeature() } withDependencies: {
            $0.typingClient.postTyping = { _, _ in
                TypingSaveResponse(memberQuoteSeq: 1, completedChanged: false, todayCompletedChanged: false)
            }
            $0.typingClient.getMemberQuoteDay = { _ in
                Issue.record("Back does not need result status")
                throw ErrorResponse.defaultError
            }
        }
        await store.send(.saveAndBack) { $0.isSaving = true }
        await store.receive(.typingSaved(.success(nil))) { $0.isSaving = false }
        await store.receive(.delegate(.back))
    }

    @Test @MainActor
    func staleResponseAfterResetDoesNotNavigate() async {
        let store = TestStore(initialState: TypingFeature.State()) { TypingFeature() }
        await store.send(.typingSaved(.success(.streak)))
        await store.send(.resultConfirmed)
    }

    @Test @MainActor
    func v2ResponseDecodesChangeFlagsWithoutTreatingThemAsCurrentState() throws {
        let data = Data(#"{"memberQuoteSeq":12,"completedChanged":false,"todayCompletedChanged":false}"#.utf8)
        let response = try JSONDecoder().decode(TypingSaveResponse.self, from: data)
        #expect(response.memberQuoteSeq == 12)
        #expect(!response.completedChanged && !response.todayCompletedChanged)
        #expect(APIEndpoint.saveTyping(dailyQuoteSeq: 7) == "/api/v2/member-quotes/7/typing")
        #expect(APIEndpoint.typing(dailyQuoteSeq: 7) == "/api/v1/member-quotes/7/typing")
    }

    @Test @MainActor
    func duplicateSaveDoesNotStartAnotherRequest() async {
        let store = TestStore(initialState: TypingFeature.State(dailyQuoteSeq: 7, isSaving: true)) {
            TypingFeature()
        } withDependencies: {
            $0.typingClient.postTyping = { _, _ in
                Issue.record("A save is already in flight")
                throw ErrorResponse.defaultError
            }
        }
        await store.send(.saveAndBack)
        await store.finish()
    }
}

private final class TypingDailyURLProtocol: URLProtocol {
    static var requests = AsyncStream<URLComponents>.makeStream()

    override class func canInit(with request: URLRequest) -> Bool { true }
    override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }

    override func startLoading() {
        Self.requests.continuation.yield(URLComponents(url: request.url!, resolvingAgainstBaseURL: false)!)
        let response = HTTPURLResponse(url: request.url!, statusCode: 200, httpVersion: nil, headerFields: nil)!
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        client?.urlProtocol(self, didLoad: Data(#"{"date":"2026-10-24","dayOfWeek":"SATURDAY","state":"done","dailyQuoteSeq":7,"completed":true}"#.utf8))
        client?.urlProtocolDidFinishLoading(self)
    }

    override func stopLoading() {}
}
