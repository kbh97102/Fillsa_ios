import FirebaseCore
import FirebaseMessaging
import KakaoSDKCommon
import UIKit
import UserNotifications

final class AppDelegate: NSObject, UIApplicationDelegate {
    static func cancelLegacyDailyQuote(in center: UNUserNotificationCenter) {
        // 이전 버전의 오전 9시 반복 알림이 서버 푸시와 중복되지 않도록 제거한다.
        center.removePendingNotificationRequests(withIdentifiers: ["daily_quote_notification"])
    }

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        FirebaseApp.configure()
        let kakaoNativeAppKey = AuthConfig.current.kakaoNativeAppKey
        if !kakaoNativeAppKey.isEmpty {
            KakaoSDK.initSDK(appKey: kakaoNativeAppKey)
        }

        let center = UNUserNotificationCenter.current()
        center.delegate = self
        Self.cancelLegacyDailyQuote(in: center)
        Messaging.messaging().delegate = self
        application.registerForRemoteNotifications()

        return true
    }

    func application(
        _ application: UIApplication,
        didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data
    ) {
        // SwiftUI 앱에서는 APNs 토큰과 FCM 토큰의 연결을 명시적으로 설정한다.
        Messaging.messaging().apnsToken = deviceToken
    }

    func application(
        _ application: UIApplication,
        didFailToRegisterForRemoteNotificationsWithError error: Error
    ) {
        #if DEBUG
        print("Remote notification registration failed: \(error.localizedDescription)")
        #endif
    }
}

extension AppDelegate: MessagingDelegate {
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        guard let fcmToken, !fcmToken.isEmpty else { return }

        FCMTokenEventCenter.post(token: fcmToken)

        #if DEBUG
        print("[FCM] registration token: \(fcmToken)")
        #endif
    }
}

extension AppDelegate: UNUserNotificationCenterDelegate {
    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification
    ) async -> UNNotificationPresentationOptions {
        [.banner, .list, .sound]
    }
}
