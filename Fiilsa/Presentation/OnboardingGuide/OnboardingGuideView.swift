//
//  OnboardingGuideView.swift
//  Fiilsa
//
//  Created by Codex on 6/15/26.
//

import ComposableArchitecture
import SwiftUI

struct OnboardingGuideView: View {
    let store: StoreOf<OnboardingGuideFeature>
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        WithViewStore(store, observe: { $0 }) { viewStore in
            VStack(spacing: 0) {
                topSection(viewStore: viewStore)

                VStack(spacing: 0) {
                    OnboardingGuideIndicatorSection(currentPage: viewStore.currentPage)

                    OnboardingGuideImageSection(currentPage: Binding(
                        get: { viewStore.currentPage },
                        set: { viewStore.send(.pageChanged($0)) }
                    ))
                        .frame(maxHeight: .infinity)

                    okButton(viewStore: viewStore)
                }
                .padding(.horizontal, 20)
            }
            .background(
                FillsaColor.dynamic(light: FillsaColor.white, dark: FillsaColor.gray700)
                    .ignoresSafeArea()
            )
            .accessibilityElement(children: .contain)
            .accessibilityIdentifier("onboardingGuide.root.\(colorScheme == .dark ? "dark" : "light")")
        }
    }

    private func topSection(
        viewStore: ViewStore<OnboardingGuideFeature.State, OnboardingGuideFeature.Action>
    ) -> some View {
        HStack {
            Button { viewStore.send(.backTapped) } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(FillsaColor.onBackground1)
                    .frame(width: 44, height: 44)
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("onboardingGuide.back")
            .padding(.leading, 4)

            Spacer()

            Button { viewStore.send(.skipTapped) } label: {
                Text("건너뛰기")
                    .font(FillsaTypography.body3)
                    .underline()
                    .foregroundStyle(FillsaColor.onBackground1)
                    .padding(.trailing, 20)
                    .frame(height: 44)
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 9)
    }

    private func okButton(
        viewStore: ViewStore<OnboardingGuideFeature.State, OnboardingGuideFeature.Action>
    ) -> some View {
        Button {
            viewStore.send(.nextTapped)
        } label: {
            Text(viewStore.currentPage == 2 ? "필사 시작하기" : "다음")
                .font(FillsaTypography.subtitle1)
                .foregroundStyle(
                    colorScheme == .dark && viewStore.currentPage < 2
                        ? FillsaColor.gray700 : FillsaColor.white
                )
                .frame(maxWidth: .infinity)
                .padding(.vertical, 15)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(
                            FillsaColor.dynamic(
                                light: viewStore.currentPage == 2 ? FillsaColor.purple01 : FillsaColor.gray700,
                                dark: viewStore.currentPage == 2 ? FillsaColor.purple01 : FillsaColor.purple02
                            )
                        )
                )
        }
        .buttonStyle(.plain)
        .padding(.bottom, 30)
    }
}

#Preview {
    OnboardingGuideView(store: Store(initialState: OnboardingGuideFeature.State()) {
        OnboardingGuideFeature()
    })
}
