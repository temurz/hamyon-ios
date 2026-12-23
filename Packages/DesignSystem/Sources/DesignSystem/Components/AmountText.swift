import SwiftUI

public enum AmountStyle: Sendable {
    case income, expense, neutral
}

public struct AmountText: View {
    let value: Decimal
    let currencyCode: String
    let style: AmountStyle
    let typography: TypographyToken

    public init(
        value: Decimal,
        currencyCode: String,
        style: AmountStyle,
        typography: TypographyToken = .body,
    ) {
        self.value = value
        self.currencyCode = currencyCode
        self.style = style
        self.typography = typography
    }

    private var foregroundColor: Color {
        switch style {
        case .income:
            ColorTokens.income.swiftUIColor
        case .expense:
            ColorTokens.expense.swiftUIColor
        case .neutral:
            ColorTokens.textPrimary.swiftUIColor
        }
    }

    private var displayValue: Decimal {
        return switch style {
        case .income:
            abs(value)
        case .expense:
            -abs(value)
        case .neutral:
            value
        }
    }

    private var format: Decimal.FormatStyle.Currency {
        let base: Decimal.FormatStyle.Currency = .currency(code: currencyCode)
        let format = currencyCode == "UZS" ? base.precision(.fractionLength(0)) : base
        return style == .income
        ? format.sign(strategy: .always())
        : format
    }

    public var body: some View {
        Text(displayValue, format: format)
            .monospacedDigit()
            .lineLimit(1)
            .minimumScaleFactor(0.5)
            .font(typography.font)
            .foregroundStyle(foregroundColor)
    }
}

#Preview {
    VStack {
        AmountText(value: 100000, currencyCode: "UZS", style: .expense)
    }
    .environment(\.locale, Locale(identifier: "uz"))
}
