import Foundation
import Alamofire

enum FillsaRequestHeader {
    static let authorizationBehavior = "X-Fillsa-Authorization"
    static let noAuthorization = "none"
}

protocol TokenStore {
    func accessToken() async -> String
    func refreshToken() async -> String
    func update(accessToken: String, refreshToken: String) async throws
    func clear() async throws
}

final class FillsaRequestInterceptor: RequestInterceptor {
    typealias RefreshTokenHandler = @Sendable (_ refreshToken: String) async throws -> TokenInfo?
    typealias SessionExpiredHandler = @Sendable (_ event: SessionExpirationEvent) -> Void

    private let tokenStore: TokenStore
    private let refreshTokenHandler: RefreshTokenHandler
    private let sessionExpiredHandler: SessionExpiredHandler

    init(
        tokenStore: TokenStore,
        refreshTokenHandler: @escaping RefreshTokenHandler,
        sessionExpiredHandler: @escaping SessionExpiredHandler = SessionExpirationEventCenter.emit
    ) {
        self.tokenStore = tokenStore
        self.refreshTokenHandler = refreshTokenHandler
        self.sessionExpiredHandler = sessionExpiredHandler
    }

    func adapt(
        _ urlRequest: URLRequest,
        for session: Session,
        completion: @escaping (Result<URLRequest, Error>) -> Void
    ) {
        Task {
            var request = urlRequest

            if request.value(forHTTPHeaderField: FillsaRequestHeader.authorizationBehavior) == FillsaRequestHeader.noAuthorization {
                request.setValue(nil, forHTTPHeaderField: FillsaRequestHeader.authorizationBehavior)
                completion(.success(request))
                return
            }

            let accessToken = await tokenStore.accessToken()
            if !accessToken.isEmpty {
                request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
            }

            completion(.success(request))
        }
    }

    func retry(
        _ request: Request,
        for session: Session,
        dueTo error: Error,
        completion: @escaping (RetryResult) -> Void
    ) {
        guard let statusCode = request.response?.statusCode, statusCode == 401 || statusCode == 403 else {
            completion(.doNotRetryWithError(error))
            return
        }

        let failedAccessTokenFingerprint = request.request?
            .value(forHTTPHeaderField: "Authorization")
            .flatMap { $0.hasPrefix("Bearer ") ? String($0.dropFirst("Bearer ".count)) : nil }
            .map(SessionExpirationEvent.fingerprint(of:))

        guard request.retryCount == 0 else {
            sessionExpiredHandler(
                SessionExpirationEvent(statusCode: statusCode, reason: .retryRejected,
                                       failedAccessTokenFingerprint: failedAccessTokenFingerprint)
            )
            completion(.doNotRetryWithError(error))
            return
        }

        Task {
            do {
                let refreshToken = await tokenStore.refreshToken()
                guard !refreshToken.isEmpty, let tokenInfo = try await refreshTokenHandler(refreshToken) else {
                    sessionExpiredHandler(
                        SessionExpirationEvent(statusCode: statusCode, reason: .missingRefreshToken,
                                               failedAccessTokenFingerprint: failedAccessTokenFingerprint)
                    )
                    completion(.doNotRetryWithError(error))
                    return
                }

                try await tokenStore.update(
                    accessToken: tokenInfo.accessToken,
                    refreshToken: tokenInfo.refreshToken
                )
                completion(.retry)
            } catch let serverError as ErrorResponse where serverError.errorCode == 1007 {
                completion(.doNotRetryWithError(serverError))
            } catch {
                sessionExpiredHandler(
                    SessionExpirationEvent(statusCode: statusCode, reason: .refreshFailed,
                                           failedAccessTokenFingerprint: failedAccessTokenFingerprint)
                )
                completion(.doNotRetryWithError(error))
            }
        }
    }
}
