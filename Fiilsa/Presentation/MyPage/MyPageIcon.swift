//
//  MyPageIcon.swift
//  Fiilsa
//
//  Created by Codex on 6/15/26.
//

import SwiftUI

enum MyPageIconKind {
    case book
    case info
    case bell
    case theme
    case profile
}

struct MyPageIcon: View {
    let kind: MyPageIconKind

    var body: some View {
        Image(assetName)
            .resizable()
            .scaledToFit()
            .frame(width: isTheme ? 15 : nil, height: isTheme ? 15 : nil)
    }

    private var isTheme: Bool {
        if case .theme = kind { return true }
        return false
    }

    private var assetName: String {
        switch kind {
        case .book: "my_page_book"
        case .info: "my_page_info"
        case .bell: "my_page_bell"
        case .theme: "my_page_theme"
        case .profile: "my_page_profile"
        }
    }
}
