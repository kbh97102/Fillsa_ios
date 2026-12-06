//
//  CalendarSelectedQuoteSection.swift
//  Fiilsa
//

import SwiftUI

/// Figma selected and expanded calendar states (2985:22510, 2987:22796).
struct CalendarSelectedDaySection: View {
    let selectedDayRecord: MemberQuotesData?
    let questionPresentation: DailyQuestionPresentation
    let selectedDay: Date
    @Binding var answer: String
    let recordedAnswer: String?
    let isEditingAnswer: Bool
    let recordAnswer: () -> Void
    let editAnswer: () -> Void
    let onClick: () -> Void
    let onCopy: () -> Void
    let onShare: () -> Void
    let onLike: () -> Void
    let onImage: () -> Void

    private var presentation: CalendarSelectedDayPresentation {
        CalendarSelectedDayPresentation.resolve(for: selectedDayRecord)
    }

    @ViewBuilder
    var body: some View {
        if selectedDayRecord == nil && (questionPresentation == .loading || questionPresentation == .failed) {
            Text(questionPresentation.text)
                .font(FillsaTypography.body3)
        } else {
            selectedDayContent
        }
    }

    private var selectedDayContent: some View {
        VStack(spacing: presentation == .incomplete ? -16 : 10) {
            if presentation == .incomplete {
                CalendarNoWritingMessage()
                    .zIndex(1)
                    .allowsHitTesting(false)
            }

            CalendarSelectedQuoteSection(
                selectedDayQuote: selectedDayRecord?.quote ?? "",
                selectedDay: selectedDay,
                isCompleted: presentation == .completed,
                isLike: selectedDayRecord?.likeYn == "Y",
                imagePath: selectedDayRecord?.imagePath,
                onClick: onClick,
                onCopy: onCopy,
                onShare: onShare,
                onLike: onLike,
                onImage: onImage
            )

            if presentation == .completed {
                CalendarQuestionAnswerSection(
                    answer: $answer,
                    question: questionPresentation.text,
                    recordedAnswer: recordedAnswer,
                    isEditing: isEditingAnswer,
                    recordAnswer: recordAnswer,
                    editAnswer: editAnswer
                )
            }
        }
        .padding(.top, presentation == .completed ? 10 : 0)
    }
}

private struct CalendarNoWritingMessage: View {
    var body: some View {
        HStack(spacing: 0) {
            Image("calendar_empty_handwriting")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 100, height: 100)
                .accessibilityIdentifier("calendar.emptyCharacter")

            Text("필사하지 않은 날이에요.\n아래 필사를 선택하여 기록해주세요!")
                .font(FillsaTypography.subtitle2)
                .foregroundStyle(FillsaColor.dynamic(light: FillsaColor.purple01, dark: FillsaColor.yellow02))
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.trailing, 16)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct CalendarSelectedQuoteSection: View {
    let selectedDayQuote: String
    let selectedDay: Date
    let isCompleted: Bool
    let isLike: Bool
    let imagePath: String?
    let onClick: () -> Void
    let onCopy: () -> Void
    let onShare: () -> Void
    let onLike: () -> Void
    let onImage: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    init(
        selectedDayQuote: String,
        selectedDay: Date,
        isCompleted: Bool = false,
        isLike: Bool = false,
        imagePath: String? = nil,
        onClick: @escaping () -> Void = {},
        onCopy: @escaping () -> Void = {},
        onShare: @escaping () -> Void = {},
        onLike: @escaping () -> Void = {},
        onImage: @escaping () -> Void = {}
    ) {
        self.selectedDayQuote = selectedDayQuote
        self.selectedDay = selectedDay
        self.isCompleted = isCompleted
        self.isLike = isLike
        self.imagePath = imagePath
        self.onClick = onClick
        self.onCopy = onCopy
        self.onShare = onShare
        self.onLike = onLike
        self.onImage = onImage
    }

    var body: some View {
        VStack(spacing: 0) {
            Button(action: onClick) {
                quoteContent
                    .padding(.vertical, isCompleted ? 26 : 21)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            if isCompleted {
                CalendarQuoteActionRow(
                    isLike: isLike,
                    imagePath: imagePath,
                    onCopy: onCopy,
                    onShare: onShare,
                    onLike: onLike,
                    onImage: onImage
                )
            }
        }
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(cardFill)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 10)
                .stroke(cardBorder, lineWidth: 1)
        }
        .accessibilityIdentifier(FillsaAccessibilityIdentifier.calendarSelectedQuote)
    }

    private var quoteContent: some View {
        HStack(alignment: .center, spacing: 0) {
            VStack(spacing: 0) {
                Text(FillsaCalendarDateSupport.dayString(for: selectedDay))
                    .font(FillsaTypography.heading4)
                    .foregroundStyle(selectedDateColor)

                Text(FillsaCalendarDateSupport.shortWeekdayString(for: selectedDay))
                    .font(FillsaTypography.body4)
                    .foregroundStyle(selectedDateColor)
            }
            .frame(width: 62)

            Text(selectedDayQuote)
                .font(FillsaTypography.body3)
                .foregroundStyle(FillsaColor.onBackground1)
                .lineLimit(3)
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.trailing, 10)
        }
    }

    private var selectedDateColor: Color {
        colorScheme == .dark ? FillsaColor.white : FillsaColor.purple01
    }

    private var cardFill: Color {
        colorScheme == .dark ? FillsaColor.gray600 : FillsaColor.white
    }

    private var cardBorder: Color {
        if isCompleted { return .clear }
        return colorScheme == .dark ? FillsaColor.yellow02 : FillsaColor.purple01
    }
}

private struct CalendarQuoteActionRow: View {
    let isLike: Bool
    let imagePath: String?
    let onCopy: () -> Void
    let onShare: () -> Void
    let onLike: () -> Void
    let onImage: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            Rectangle()
                .fill(FillsaColor.dynamic(light: Color(hex: 0xE7E2D8), dark: FillsaColor.gray500))
                .frame(height: 1)

            HStack(spacing: 0) {
                action("home_action_copy", "복사", identifier: "calendar.copy", action: onCopy)
                    .frame(maxWidth: .infinity)
                divider
                action("home_action_share", "공유", identifier: "calendar.share", action: onShare)
                    .frame(maxWidth: .infinity)
                divider
                likeAction
                    .frame(maxWidth: .infinity)
                divider
                Button(action: onImage) {
                    QuoteImageActionLabel(imagePath: imagePath)
                        .frame(width: 107, height: 42)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("calendar.image")
            }
        }
        .foregroundStyle(FillsaColor.dynamic(light: HomeFigmaColorToken.lightActionText.color, dark: FillsaColor.gray400))
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier("명언 작업")
    }

    private func action(_ icon: String, _ title: String, identifier: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Image(icon)
                    .resizable()
                    .renderingMode(icon == "home_action_camera" ? .template : .original)
                    .foregroundStyle(icon == "home_action_camera" ? FillsaColor.purple01 : FillsaColor.gray400)
                    .scaledToFit()
                    .frame(width: 16, height: 16)
                Text(title)
                    .font(FillsaTypography.body4)
                    .fixedSize(horizontal: true, vertical: false)
            }
            .padding(.vertical, 12)
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier(identifier)
    }

    private var likeAction: some View {
        Button(action: onLike) {
            HStack(spacing: 4) {
                if isLike {
                    HeartActionIcon(isFilled: true)
                        .frame(width: 16, height: 16)
                } else {
                    Image("home_action_like")
                        .resizable().scaledToFit()
                        .frame(width: 16, height: 16)
                }
                Text("좋아요")
                    .font(FillsaTypography.body4)
            }
            .padding(.vertical, 12)
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("calendar.like")
        .accessibilityValue(isLike ? "선택됨" : "선택 안 됨")
    }

    private var divider: some View {
        Rectangle()
            .fill(FillsaColor.dynamic(light: FillsaColor.gray200, dark: FillsaColor.gray500))
            .frame(width: 1, height: 28)
    }
}

private struct CalendarQuestionAnswerSection: View {
    @Binding var answer: String
    let question: String
    let recordedAnswer: String?
    let isEditing: Bool
    let recordAnswer: () -> Void
    let editAnswer: () -> Void

    var body: some View {
        HomeQuestionAnswerCard(answer: $answer, question: question,
                               recordedAnswer: recordedAnswer, isEditing: isEditing,
                               recordAnswer: recordAnswer, editAnswer: editAnswer)
    }
}

#Preview {
    CalendarSelectedDaySection(
        selectedDayRecord: nil,
        questionPresentation: .loaded(nil),
        selectedDay: Date(),
        answer: .constant(""),
        recordedAnswer: nil,
        isEditingAnswer: true,
        recordAnswer: {},
        editAnswer: {},
        onClick: {},
        onCopy: {},
        onShare: {},
        onLike: {},
        onImage: {}

    )
    .padding(20)
    .background(FillsaColor.background)
}
