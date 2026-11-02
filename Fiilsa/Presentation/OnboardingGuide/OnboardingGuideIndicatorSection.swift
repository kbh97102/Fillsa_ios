//
//  OnboardingGuideIndicatorSection.swift
//  Fiilsa
//
//  Created by Codex on 6/15/26.
//

import SwiftUI

struct OnboardingGuideIndicatorSection: View {
    let currentPage: Int

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 4) {
                ForEach(0..<3, id: \.self) { index in
                    Capsule()
                        .fill(index <= currentPage ? FillsaColor.purple01 : FillsaColor.gray200)
                        .frame(height: 5)
                }
            }

            Text(title)
                .font(FillsaTypography.heading4)
                .foregroundStyle(FillsaColor.onBackground1)
                .multilineTextAlignment(.center)
                .padding(.top, 30)

            Text(description)
                .font(FillsaTypography.body3)
                .foregroundStyle(FillsaColor.dynamic(light: FillsaColor.gray500, dark: FillsaColor.white))
                .multilineTextAlignment(.center)
                .padding(.top, 4)
        }
    }

    private var title: String {
        switch currentPage {
        case 0: "매일 나를 위한 문장을 만나요."
        case 1: "한 글자씩 내 속도로 필사해요."
        default: "꾸준히 필사하여 기록을 쌓아요."
        }
    }

    private var description: String {
        switch currentPage {
        case 0: "잠시 멈추고 오늘의 질문에 답변하는 시간을 가져요."
        case 1: "한글과 영어 문장을 바꿔가며 필사할 수 있어요."
        default: "달력에서 필사, 좋아요, 연속기록을 확인할 수 있어요."
        }
    }
}

#Preview {
    OnboardingGuideIndicatorSection(currentPage: 1)
        .padding()
        .background(FillsaColor.background)
}
