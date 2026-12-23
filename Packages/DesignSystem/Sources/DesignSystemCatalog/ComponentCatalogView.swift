//
//  ComponentCatalogView.swift
//  DesignSystem
//
//  Created by Temur Zaitov on 07/12/26.
//

import DesignSystem
import SwiftUI

struct ComponentCatalogView: View {

    @State private var isEnabled = true

    var body: some View {
        List {
            Section("Colors") {
                ForEach(colorSamples, id: \.name ) { token in
                    HStack {
                        token.color.swiftUIColor
                            .frame(width: 24, height: 24)
                            .border(ColorTokens.separator.swiftUIColor)
                        Text(token.name)
                    }
                }
            }
            Section("Typography") {
                ForEach(TypographyToken.allCases, id: \.self) { token in
                    Text(String(describing: token))
                        .font(token.font)
                }
            }
            Section("Buttons") {
                Button("Save") {}
                    .buttonStyle(.primary)
                    .disabled(!isEnabled)
                PrimaryUIKitButton(
                    text: "Save"
                )
                .disabled(!isEnabled)
                .frame(minHeight: 44)
                Toggle("isEnabled", isOn: $isEnabled)
            }
            .listRowSeparator(.hidden)
            Section("Card") {
                Text("Some important text")
                    .card()
            }
            Section("Amounts") {
                AmountText(value: 10_000, currencyCode: "UZS", style: .expense)
                AmountText(value: 1_000, currencyCode: "USD", style: .income)
                AmountText(value: 1_000_000, currencyCode: "UZS", style: .neutral)
            }

            Section("Transactions") {
                TransactionRow(
                    model: .init(
                        iconName: "house",
                        categoryName: "Home",
                        amount: 27_000,
                        currencyCode: "UZS",
                        amountStyle: .expense)
                )
                TransactionRow(
                    model: .init(
                        iconName: "car",
                        categoryName: "Taxi and public transport for the whole family",
                        amount: 35_000,
                        currencyCode: "UZS",
                        amountStyle: .expense)
                )
                TransactionRow(
                    model: .init(
                        iconName: "building",
                        categoryName: "Income",
                        amount: 1_000_000,
                        currencyCode: "UZS",
                        amountStyle: .income)
                )
            }
        }
        .listStyle(.plain)
    }

    private var colorSamples: [ColorSample] {
        [
            ColorSample(name: "textPrimary", color: ColorTokens.textPrimary),
            ColorSample(name: "textSecondary", color: ColorTokens.textSecondary),
            ColorSample(name: "backgroundPrimary", color: ColorTokens.backgroundPrimary),
            ColorSample(name: "backgroundSecondary", color: ColorTokens.backgroundSecondary),
            ColorSample(name: "separator", color: ColorTokens.separator),
            ColorSample(name: "accent", color: ColorTokens.accent),
            ColorSample(name: "textOnAccent", color: ColorTokens.textOnAccent),
            ColorSample(name: "income", color: ColorTokens.income),
            ColorSample(name: "expense", color: ColorTokens.expense)
        ]
    }
}

#Preview("Light", traits: .fixedLayout(width: 402, height: 1850)) {
    ComponentCatalogView()
        .environment(\.locale, Locale(identifier: "uz_UZ"))
}

#Preview("Dark", traits: .fixedLayout(width: 402, height: 1850)) {
    ComponentCatalogView()
        .environment(\.locale, Locale(identifier: "uz_UZ"))
        .preferredColorScheme(.dark)
}

private struct ColorSample {
    let name: String
    let color: UIColor
}

private struct PrimaryUIKitButton: UIViewRepresentable {
    let text: String

    func makeUIView(context: Context) -> UIButton {
        return UIButton.primary(title: text)
    }

    func updateUIView(_ button: UIButton, context: Context) {
        button.configuration?.title = text
    }
}
