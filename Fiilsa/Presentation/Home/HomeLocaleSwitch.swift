//
//  HomeLocaleSwitch.swift
//  Fiilsa
//
//  Created by Codex on 6/15/26.
//

import SwiftUI

enum HomeLocaleType {
    case kor
    case eng

    mutating func toggle() {
        self = self == .kor ? .eng : .kor
    }
}

struct HomeLocaleSwitch: View {
    @Binding var selected: HomeLocaleType
    var expandsHomeHitArea = false

    var body: some View {
        Button {
            selected.toggle()
        } label: {
            HStack(spacing: 0) {
                localeItem("한", isSelected: selected == .kor)
                localeItem("A", isSelected: selected == .eng)
            }
            .padding(.horizontal, 3)
            .padding(.vertical, 4)
            .background(Capsule().fill(FillsaColor.yellow02))
            .padding(EdgeInsets(top: expandsHomeHitArea ? 12 : 0,
                                leading: expandsHomeHitArea ? 8 : 0,
                                bottom: expandsHomeHitArea ? 4 : 0,
                                trailing: expandsHomeHitArea ? 8 : 0))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .padding(EdgeInsets(top: expandsHomeHitArea ? -12 : 0,
                            leading: expandsHomeHitArea ? -8 : 0,
                            bottom: expandsHomeHitArea ? -4 : 0,
                            trailing: expandsHomeHitArea ? -8 : 0))
        .accessibilityIdentifier("home.localeSwitch")
        .accessibilityValue(selected == .kor ? "kor" : "eng")
    }

    private func localeItem(_ title: String, isSelected: Bool) -> some View {
        Text(title)
            .font(.custom(title == "A" ? "Poppins-Bold" : "Pretendard-Bold", size: 12))
            .foregroundStyle(FillsaColor.onSecondaryContainer1)
            .padding(.horizontal, 8)
            .padding(.vertical, 2)
            .background {
                if isSelected {
                    Capsule().fill(FillsaColor.white)
                }
            }
    }
}

#Preview {
    @Previewable @State var selected: HomeLocaleType = .kor

    HomeLocaleSwitch(selected: $selected)
        .padding()
        .previewLayout(.sizeThatFits)
}
