import SwiftUI
import UIKit

private struct RequiredUpdateDialog: View {
    @Environment(\.colorScheme) private var scheme
    let update: () -> Void

    var body: some View {
        ZStack {
            FillsaColor.backgroundDim
            VStack(spacing: 12) {
                Image("RequiredUpdateInfo")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .accessibilityHidden(true)
                Text("필사 앱 업데이트 안내")
                    .font(FillsaTypography.heading4)
                    .frame(minHeight: 30)
                Text("최적의 사용 환경을 위해 최신 버전의 앱으로\n업데이트 해주세요.")
                    .font(FillsaTypography.body2)
                    .multilineTextAlignment(.center)
                    .lineSpacing(5)
                    .frame(minHeight: 48)
                Button(action: update) {
                    Text("앱 업데이트")
                        .font(FillsaTypography.subtitle1)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, minHeight: 49)
                        .background(FillsaColor.purple01, in: RoundedRectangle(cornerRadius: 8))
                }
                .buttonStyle(.plain)
                .padding(12)
            }
            .padding(.top, 20)
            .foregroundStyle(FillsaColor.onBackground1)
            .frame(maxWidth: 320)
            .background {
                RoundedRectangle(cornerRadius: 8)
                    .fill(FillsaColor.backgroundContainer)
                    .shadow(color: scheme == .light ? FillsaColor.gray300.opacity(0.25) : .clear, radius: 8)
                    .overlay {
                        if scheme == .dark {
                            RoundedRectangle(cornerRadius: 8).strokeBorder(FillsaColor.gray500)
                        }
                    }
            }
            .padding(.horizontal, 20)
        }
        .ignoresSafeArea()
    }
}

// A separate scene window also covers already-presented SwiftUI sheets.
struct RequiredUpdateWindow: UIViewRepresentable {
    let isBlocked: Bool
    let update: () -> Void

    final class Anchor: UIView {
        var overlay: UIWindow?
        var update: (() -> Void)?
        var style: UIUserInterfaceStyle = .unspecified

        override func didMoveToWindow() {
            super.didMoveToWindow()
            refresh()
        }

        func refresh() {
            guard let scene = window?.windowScene, let update else {
                let restoreKey = overlay?.isKeyWindow == true
                overlay?.isHidden = true
                if restoreKey { window?.makeKey() }
                overlay = nil
                return
            }
            if overlay == nil {
                window?.endEditing(true)
                let dialog = UIWindow(windowScene: scene)
                dialog.windowLevel = .alert + 1
                let host = UIHostingController(rootView: RequiredUpdateDialog(update: update))
                host.view.backgroundColor = .clear
                host.view.accessibilityViewIsModal = true
                dialog.rootViewController = host
                dialog.makeKeyAndVisible()
                overlay = dialog
            }
            overlay?.overrideUserInterfaceStyle = style
        }
    }

    func makeUIView(context: Context) -> Anchor { Anchor() }

    func updateUIView(_ view: Anchor, context: Context) {
        view.style = context.environment.colorScheme == .dark ? .dark : .light
        view.update = isBlocked ? update : nil
        view.refresh()
    }
}
