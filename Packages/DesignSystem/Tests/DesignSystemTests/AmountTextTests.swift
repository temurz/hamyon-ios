//
//  AmountTextTests.swift
//  DesignSystem
//
//  Created by Temur Zaitov on 26/11/26.
//

import SwiftUI
import Testing
import DesignSystem
import SnapshotTesting

struct AmountTextCase: CustomTestStringConvertible, Sendable {
    let testDescription: String

    let amount: Decimal
    let currencyCode: String
    let style: AmountStyle
    let typography: TypographyToken
    let traits: UITraitCollection
}

@MainActor
struct AmountTextTests {
    @Test(arguments: [
        AmountTextCase(
            testDescription: "income-uzs-light",
            amount: 999999,
            currencyCode: "UZS",
            style: .income,
            typography: .balance,
            traits: UITraitCollection(userInterfaceStyle: .light)
        ),
        AmountTextCase(
            testDescription: "expense-usd-dark",
            amount: -12345,
            currencyCode: "USD",
            style: .expense,
            typography: .body,
            traits: UITraitCollection(userInterfaceStyle: .dark)
        ),
        AmountTextCase(
            testDescription: "neutral-uzs-extralarge",
            amount: 1234567890,
            currencyCode: "UZS",
            style: .neutral,
            typography: .body,
            traits: UITraitCollection(preferredContentSizeCategory: .accessibilityExtraLarge)
        )
    ])
    func appearance(testCase: AmountTextCase) {
        let amountText = AmountText(
            value: testCase.amount,
            currencyCode: testCase.currencyCode,
            style: testCase.style,
            typography: testCase.typography
        )
            .environment(\.locale, Locale(identifier: "uz_UZ"))

        assertSnapshot(
            of: amountText,
            as: .image(layout: .fixed(width: 320, height: 44), traits: testCase.traits),
            named: testCase.testDescription
        )
    }
}
