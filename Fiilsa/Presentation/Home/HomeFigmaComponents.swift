import Foundation
import SwiftUI
import UIKit

enum HomeOverlayAnchor: Hashable {
    case calendarTrigger
    case streakStatus
}

struct HomeOverlayAnchorPreferenceKey: PreferenceKey {
    static var defaultValue: [HomeOverlayAnchor: Anchor<CGRect>] = [:]

    static func reduce(
        value: inout [HomeOverlayAnchor: Anchor<CGRect>],
        nextValue: () -> [HomeOverlayAnchor: Anchor<CGRect>]
    ) {
        value.merge(nextValue(), uniquingKeysWith: { _, next in next })
    }
}

enum HomeCompletionDateKey {
    static func make(for date: Date, calendar: Calendar = .current) -> String {
        let components = calendar.dateComponents([.year, .month, .day], from: date)
        guard let year = components.year, let month = components.month, let day = components.day else {
            return ""
        }
        return String(format: "%04d-%02d-%02d", year, month, day)
    }
}

enum HomeWeekStripDayState: Equatable {
    case selected
    case completed
    case `default`

    static func resolve(isSelected: Bool, isCompleted: Bool) -> Self {
        if isSelected {
            return .selected
        }
        if isCompleted {
            return .completed
        }
        return .default
    }
}

enum HomeFigmaColorToken: Equatable {
    case primary
    case yellow01
    case white
    case gray700
    case gray600
    case gray500
    case gray400
    case gray200
    case lightAnswerBorder
    case lightAnswerCount
    case lightActionText
    case lightActionDivider
    case clear

    var color: Color {
        switch self {
        case .primary: FillsaColor.primary
        case .yellow01: FillsaColor.yellow01
        case .white: FillsaColor.white
        case .gray700: FillsaColor.gray700
        case .gray600: FillsaColor.gray600
        case .gray500: FillsaColor.gray500
        case .gray400: FillsaColor.gray400
        case .gray200: FillsaColor.gray200
        case .lightAnswerBorder: Color(hex: 0xDED4BD)
        case .lightAnswerCount: Color(hex: 0x8D877D)
        case .lightActionText: Color(hex: 0x565149)
        case .lightActionDivider: Color(hex: 0x9D8961)
        case .clear: .clear
        }
    }
}

/// Figma `3039:26518` color contract. Keeping the choices pure makes dark-mode
/// reviewable without relying on a screenshot-only assertion.
struct HomeFigmaPalette: Equatable {
    let rootBackground: HomeFigmaColorToken
    let cardBackground: HomeFigmaColorToken
    let cardBorder: HomeFigmaColorToken
    let primaryText: HomeFigmaColorToken
    let actionText: HomeFigmaColorToken
    let weekdayDefault: HomeFigmaColorToken
    let answerFieldBackground: HomeFigmaColorToken
    let answerFieldBorder: HomeFigmaColorToken
    let answerPlaceholder: HomeFigmaColorToken
    let answerCount: HomeFigmaColorToken
    let actionDivider: HomeFigmaColorToken
    let mainDivider: HomeFigmaColorToken
    let mainDividerOpacity: Double
    let answerFieldOpacity: Double

    static func resolve(isDark: Bool) -> Self {
        if isDark {
            return Self(
                rootBackground: .gray700,
                cardBackground: .gray600,
                cardBorder: .gray500,
                primaryText: .white,
                actionText: .gray200,
                weekdayDefault: .gray400,
                answerFieldBackground: .gray600,
                answerFieldBorder: .gray500,
                answerPlaceholder: .gray400,
                answerCount: .gray400,
                actionDivider: .gray500,
                mainDivider: .gray500,
                mainDividerOpacity: 0.55,
                answerFieldOpacity: 1
            )
        }

        return Self(
            rootBackground: .primary,
            cardBackground: .yellow01,
            cardBorder: .clear,
            primaryText: .gray700,
            actionText: .lightActionText,
            weekdayDefault: .gray400,
            answerFieldBackground: .white,
            answerFieldBorder: .lightAnswerBorder,
            answerPlaceholder: .gray400,
            answerCount: .lightAnswerCount,
            actionDivider: .lightActionDivider,
            mainDivider: .gray700,
            mainDividerOpacity: 0.16,
            answerFieldOpacity: 0.5
        )
    }
}

struct HomeHeader: View {
    let myPage: () -> Void
    let streakCount: Int?
    let isStreakStateLoaded: Bool
    let streakStatus: () -> Void
    @Environment(\.colorScheme) private var colorScheme

    init(
        myPage: @escaping () -> Void,
        streakCount: Int? = nil,
        isStreakStateLoaded: Bool = true,
        streakStatus: @escaping () -> Void = {}
    ) {
        self.myPage = myPage
        self.streakCount = streakCount
        self.isStreakStateLoaded = isStreakStateLoaded
        self.streakStatus = streakStatus
    }

    var body: some View {
        HStack(spacing: 12) {
            Image("home_logo")
                .resizable()
                .scaledToFit()
                .frame(width: 60, height: 26.666)

            Spacer()

            if isStreakStateLoaded {
                Button(action: streakStatus) {
                    if let streakCount {
                        HStack(spacing: 2) {
                            Image("home_flame")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 20, height: 20)
                            Text("\(streakCount)일")
                                .font(FillsaTypography.subtitle1)
                                .foregroundStyle(palette.primaryText.color)
                        }
                    } else {
                        Image(systemName: "exclamationmark.triangle")
                            .font(.system(size: 24, weight: .regular))
                            .foregroundStyle(FillsaColor.purple01)
                            .frame(width: 24, height: 24)
                    }
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("home.streakStatus")
                .anchorPreference(
                    key: HomeOverlayAnchorPreferenceKey.self,
                    value: .bounds,
                    transform: { [.streakStatus: $0] }
                )
            }

            Button(action: myPage) {
                Image("home_profile")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24, height: 24)
            }
            .buttonStyle(.plain)
        }
    }

    private var palette: HomeFigmaPalette {
        .resolve(isDark: colorScheme == .dark)
    }
}

struct HomeDateControls: View {
    let date: Date
    let visibleWeekEndDate: Date?
    let completedWritingDates: Set<String>
    let selectCalendar: () -> Void
    let selectDate: (Date) -> Void
    let showOlderWeek: () -> Void
    let showNewerWeek: () -> Void

    init(
        date: Date,
        visibleWeekEndDate: Date? = nil,
        completedWritingDates: Set<String>,
        selectCalendar: @escaping () -> Void = {},
        selectDate: @escaping (Date) -> Void = { _ in },
        showOlderWeek: @escaping () -> Void = {},
        showNewerWeek: @escaping () -> Void = {}
    ) {
        self.date = date
        self.visibleWeekEndDate = visibleWeekEndDate
        self.completedWritingDates = completedWritingDates
        self.selectCalendar = selectCalendar
        self.selectDate = selectDate
        self.showOlderWeek = showOlderWeek
        self.showNewerWeek = showNewerWeek
    }

    var body: some View {
        HStack(spacing: 9) {
            HomeMonthSelector(date: date, select: selectCalendar)
            HomeWeekStrip(
                selectedDate: date,
                visibleWeekEndDate: visibleWeekEndDate ?? date,
                completedWritingDates: completedWritingDates,
                selectDate: selectDate,
                showOlderWeek: showOlderWeek,
                showNewerWeek: showNewerWeek
            )
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct HomeMonthSelector: View {
    let date: Date
    let select: () -> Void

    init(date: Date, select: @escaping () -> Void = {}) {
        self.date = date
        self.select = select
    }

    var body: some View {
        Button(action: select) {
            HStack(spacing: 2) {
                Image("home_calendar_selected")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 12, height: 12)
                Text(Self.monthFormatter.string(from: date))
                    .font(FillsaTypography.body4)
                    .fontWeight(.bold)
                    .foregroundStyle(FillsaColor.gray700)
            }
            .frame(width: 73, height: 30)
            .background(FillsaColor.white)
            .clipShape(RoundedRectangle(cornerRadius: 4))
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("home.calendarTrigger")
        .anchorPreference(
            key: HomeOverlayAnchorPreferenceKey.self,
            value: .bounds,
            transform: { [.calendarTrigger: $0] }
        )
    }

    private static let monthFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ko_KR")
        formatter.dateFormat = "yyyy.MM"
        return formatter
    }()
}

struct HomeWeekStrip: View {
    let selectedDate: Date
    let visibleWeekEndDate: Date
    let completedWritingDates: Set<String>
    let calendar: Calendar
    let selectDate: (Date) -> Void
    let showOlderWeek: () -> Void
    let showNewerWeek: () -> Void
    @Environment(\.colorScheme) private var colorScheme

    init(
        selectedDate: Date,
        visibleWeekEndDate: Date? = nil,
        completedWritingDates: Set<String>,
        calendar: Calendar = .current,
        selectDate: @escaping (Date) -> Void = { _ in },
        showOlderWeek: @escaping () -> Void = {},
        showNewerWeek: @escaping () -> Void = {}
    ) {
        self.selectedDate = selectedDate
        self.visibleWeekEndDate = visibleWeekEndDate ?? selectedDate
        self.completedWritingDates = completedWritingDates
        self.calendar = calendar
        self.selectDate = selectDate
        self.showOlderWeek = showOlderWeek
        self.showNewerWeek = showNewerWeek
    }

    var body: some View {
        HStack(spacing: 0) {
            ForEach(days, id: \.self) { day in
                Button { selectDate(day) } label: {
                    Text(Self.dayFormatter.string(from: day))
                        .font(FillsaTypography.body4)
                        .foregroundStyle(foreground(for: day))
                        .frame(width: 30, height: 30)
                        .background(background(for: day))
                        .clipShape(Circle())
                        .overlay(Circle().stroke(border(for: day), lineWidth: 1))
                        .overlay(alignment: .top) {
                            if isComplete(day) {
                                Image("home_completed_streak")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 18, height: 18)
                                    .offset(y: -10)
                                    .accessibilityIdentifier("home.weekFlame.\(HomeCompletionDateKey.make(for: day, calendar: calendar))")
                            }
                        }
                }
                .buttonStyle(.plain)

                if day != days.last {
                    Spacer(minLength: 4)
                }
            }
        }
        .frame(maxWidth: .infinity)
        .contentShape(Rectangle())
        .highPriorityGesture(
            DragGesture(minimumDistance: 20).onEnded { gesture in
                let horizontal = gesture.translation.width
                guard abs(horizontal) > abs(gesture.translation.height), abs(horizontal) >= 25 else { return }
                if horizontal < 0 { showOlderWeek() } else { showNewerWeek() }
            }
        )
    }

    static func visibleDates(endingAt date: Date, calendar: Calendar = .current) -> [Date] {
        (-6...0).compactMap { calendar.date(byAdding: .day, value: $0, to: date) }
    }

    private var days: [Date] {
        Self.visibleDates(endingAt: visibleWeekEndDate, calendar: calendar)
    }

    private func foreground(for date: Date) -> Color {
        switch dayState(for: date) {
        case .selected:
            FillsaColor.gray700
        case .completed:
            FillsaColor.white
        case .default:
            FillsaColor.gray400
        }
    }

    private func background(for date: Date) -> Color {
        switch dayState(for: date) {
        case .selected:
            FillsaColor.white
        case .completed:
            FillsaColor.purple01
        case .default:
            .clear
        }
    }

    private func border(for date: Date) -> Color {
        switch dayState(for: date) {
        case .selected, .completed:
            FillsaColor.purple01
        case .default:
            FillsaColor.gray400
        }
    }

    private func dayState(for date: Date) -> HomeWeekStripDayState {
        HomeWeekStripDayState.resolve(isSelected: isSelected(date), isCompleted: isComplete(date))
    }

    private func isSelected(_ date: Date) -> Bool {
        calendar.isDate(date, inSameDayAs: selectedDate)
    }

    private func isComplete(_ date: Date) -> Bool {
        completedWritingDates.contains(HomeCompletionDateKey.make(for: date, calendar: calendar))
    }

    private static let dayFormatter: DateFormatter = { let f = DateFormatter(); f.locale = Locale(identifier: "ko_KR"); f.dateFormat = "d"; return f }()

    private var palette: HomeFigmaPalette {
        .resolve(isDark: colorScheme == .dark)
    }
}

enum HomeAnswerInput {
    static let maximumCharacterCount = 200

    static func limit(_ answer: String) -> String {
        String(answer.prefix(maximumCharacterCount))
    }

    static func remaining(for answer: String) -> Int {
        max(0, maximumCharacterCount - limit(answer).count)
    }
}

/// Figma `2929:13630`. The daily prompt comes from the selected quote when available.
enum DailyQuestionPresentation: Equatable {
    case loading
    case failed
    case loaded(String?)

    static func hasQuestion(_ text: String?) -> Bool {
        text?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false
    }

    var text: String {
        switch self {
        case .loading: return "로딩중..."
        case .failed: return "질문을 불러오지 못했어요."
        case let .loaded(question):
            if let question, Self.hasQuestion(question) { return question }
            return "등록된 질문이 없어요."
        }
    }
}

struct HomeQuestionAnswerCard: View {
    @Binding var answer: String
    let question: String
    let recordedAnswer: String?
    let isEditing: Bool
    let recordAnswer: () -> Void
    let editAnswer: () -> Void
    @FocusState private var isAnswerFocused: Bool
    @Environment(\.colorScheme) private var colorScheme

    private let placeholder = "오늘의 질문을 보고 떠오른 생각을 자유롭게 기록해보세요."

    init(
        answer: Binding<String>,
        question: String,
        recordedAnswer: String? = nil,
        isEditing: Bool = true,
        recordAnswer: @escaping () -> Void,
        editAnswer: @escaping () -> Void = {}
    ) {
        _answer = answer
        self.question = question
        self.recordedAnswer = recordedAnswer
        self.isEditing = isEditing
        self.recordAnswer = recordAnswer
        self.editAnswer = editAnswer
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("오늘의 질문")
                .font(FillsaTypography.subtitle2)
                .foregroundStyle(FillsaColor.purple01)

            Text(question)
                .font(FillsaTypography.body3)
                .foregroundStyle(palette.primaryText.color)

            ZStack(alignment: .topLeading) {
                TextEditor(text: limitedAnswer)
                    .font(.custom("Pretendard-Regular", size: 12, relativeTo: .caption))
                    .foregroundStyle(palette.primaryText.color)
                    .scrollContentBackground(.hidden)
                    .background(Color.clear)
                    .padding(8)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .accessibilityIdentifier("home.answer")
                    .accessibilityLabel("오늘의 답변")
                    .accessibilityHint("최대 200자까지 입력할 수 있습니다.")
                    .disabled(!isEditing)
                    .focused($isAnswerFocused)

                if answer.isEmpty {
                    Text(placeholder)
                        .font(.custom("Pretendard-Regular", size: 12, relativeTo: .caption))
                        .foregroundStyle(palette.answerPlaceholder.color)
                        .padding(.horizontal, 12)
                        .padding(.top, 12)
                        .allowsHitTesting(false)
                }
            }
            .frame(maxWidth: .infinity, minHeight: 174)
            .background(palette.answerFieldBackground.color.opacity(palette.answerFieldOpacity))
            .clipShape(RoundedRectangle(cornerRadius: 17))
            .overlay(
                RoundedRectangle(cornerRadius: 17)
                    .stroke(
                        isAnswerFocused && isEditing ? FillsaColor.purple01 : palette.answerFieldBorder.color,
                        lineWidth: 1
                    )
            )

            Text("\(isEditing ? answer.count : 0) / \(HomeAnswerInput.maximumCharacterCount)")
                .font(FillsaTypography.body4)
                .foregroundStyle(palette.answerCount.color)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.top, -1)

            Button {
                if isEditing {
                    isAnswerFocused = false
                    UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                    recordAnswer()
                } else {
                    editAnswer()
                }
            } label: {
                HStack(spacing: 4) {
                    Image("home_answer_record")
                        .resizable()
                        .renderingMode(.template)
                        .scaledToFit()
                        .frame(width: 18, height: 18)
                    Text(isEditing ? "내 답변 기록하기" : "내 답변 수정하기")
                        .font(FillsaTypography.subtitle1)
                }
                .foregroundStyle(isEditing ? FillsaColor.white : FillsaColor.purple01)
                .frame(maxWidth: .infinity)
                .frame(height: 49)
                .background(isEditing ? FillsaColor.purple01 : Color(hex: 0xD3D5FF))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier(isEditing ? "home.answerRecord" : "home.answerEdit")
            .accessibilityLabel(isEditing ? "내 답변 기록하기" : "내 답변 수정하기")
            .accessibilityHint(isEditing ? "입력한 답변을 현재 홈 화면에 기록합니다." : "기록한 답변을 수정합니다.")
        }
        .onChange(of: isEditing) { _, editing in
            if !editing { isAnswerFocused = false }
        }
    }

    private var limitedAnswer: Binding<String> {
        Binding(
            get: { answer },
            set: { answer = HomeAnswerInput.limit($0) }
        )
    }

    private var palette: HomeFigmaPalette {
        .resolve(isDark: colorScheme == .dark)
    }
}

/// Figma `2929:15503` action row. Each callback preserves the Home feature's existing action flow.
struct HomeQuoteActionRow: View {
    let copy: () -> Void
    let share: () -> Void
    let isLike: Bool
    let imagePath: String?
    let setIsLike: (Bool) -> Void
    let registerImage: () -> Void
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        GeometryReader { proxy in
            let buttonWidth = max(0, proxy.size.width - 3)
            let standardWidth = buttonWidth * 70 / 317

            HStack(spacing: 0) {
                action("home_action_copy", "복사", width: standardWidth, handler: copy)
                    .accessibilityIdentifier("home.copy")
                divider
                action("home_action_share", "공유", width: standardWidth, handler: share)
                    .accessibilityIdentifier("home.share")
                divider
                likeAction(width: standardWidth)
                    .accessibilityIdentifier("home.like")
                divider
                Button(action: registerImage) {
                    QuoteImageActionLabel(imagePath: imagePath)
                        .foregroundStyle(palette.actionText.color)
                        .frame(width: buttonWidth - standardWidth * 3, height: 42)
                        .contentShape(Rectangle())
                }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("home.registerImage")
            }
        }
        .frame(height: 42)
    }

    private var divider: some View {
        Rectangle()
            .fill(palette.actionDivider.color.opacity(colorScheme == .dark ? 1 : 0.25))
            .frame(width: 1, height: 28)
    }

    private func likeAction(width: CGFloat) -> some View {
        Button {
            setIsLike(!isLike)
        } label: {
            HStack(spacing: 4) {
                if isLike {
                    HeartActionIcon(isFilled: true)
                        .frame(width: 16, height: 16)
                } else {
                    Image("home_action_like")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 16, height: 16)
                }
                Text("좋아요")
                    .font(FillsaTypography.body4)
            }
            .foregroundStyle(palette.actionText.color)
            .frame(width: width, height: 42)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    private func action(
        _ icon: String,
        _ title: String,
        width: CGFloat,
        handler: @escaping () -> Void
    ) -> some View {
        Button(action: handler) {
            HStack(spacing: 4) {
                Image(icon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 16, height: 16)
                Text(title)
                    .font(FillsaTypography.body4)
            }
            .foregroundStyle(palette.actionText.color)
            .frame(width: width, height: 42)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    private var palette: HomeFigmaPalette {
        .resolve(isDark: colorScheme == .dark)
    }
}
