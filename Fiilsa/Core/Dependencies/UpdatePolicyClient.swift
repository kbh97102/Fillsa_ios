import ComposableArchitecture
import Foundation

enum APIAppVersion {
    nonisolated static let current = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "0.0.0"
}

struct UpdatePolicyClient: DependencyKey, Sendable {
    var isBlocked: @Sendable () -> Bool
    var setBlocked: @Sendable (Bool) -> Void

    static let liveValue: Self = {
        let key = "requiredUpdateVersion"
        return Self(
            isBlocked: { UserDefaults.standard.string(forKey: key) == APIAppVersion.current },
            setBlocked: { UserDefaults.standard.set($0 ? APIAppVersion.current : nil, forKey: key) }
        )
    }()

    static let testValue = Self(isBlocked: { false }, setBlocked: { _ in })
}

extension DependencyValues {
    var updatePolicy: UpdatePolicyClient {
        get { self[UpdatePolicyClient.self] }
        set { self[UpdatePolicyClient.self] = newValue }
    }
}
