//
//  TransactionRowTests.swift
//  DesignSystem
//
//  Created by Temur Zaitov on 04/12/26.
//

import SwiftUI
import DesignSystem
import Testing
import SnapshotTesting

struct TransactionRowModelCase: CustomTestStringConvertible {
    let testDescription: String
    let model: TransactionRow.Model
    let traits: UITraitCollection
    let height: CGFloat
}

private extension TransactionRow.Model {
    static let grocery = TransactionRow.Model(
        iconName: "cart",
        categoryName: "Grocery",
        amount: 1_000_000,
        currencyCode: "UZS",
        amountStyle: .expense
    )
    static let taxi = TransactionRow.Model(
        iconName: "car",
        categoryName: "Taxi",
        amount: 32_000,
        currencyCode: "UZS",
        amountStyle: .neutral
    )
    static let longTitle = TransactionRow.Model(
        iconName: "house",
        categoryName: "Very very long category name with so many letters",
        amount: 32_000_000_000,
        currencyCode: "UZS",
        amountStyle: .income
    )
}

@MainActor
struct TransactionRowTests {
    @Test(arguments: [
        TransactionRowModelCase(
            testDescription: "light",
            model: .grocery,
            traits: UITraitCollection(userInterfaceStyle: .light),
            height: 60
        ),
        TransactionRowModelCase(
            testDescription: "dark",
            model: .taxi,
            traits: UITraitCollection(userInterfaceStyle: .dark),
            height: 60
        ),
        TransactionRowModelCase(
            testDescription: "longTitle",
            model: .longTitle,
            traits: UITraitCollection(userInterfaceStyle: .light),
            height: 150
        ),
        TransactionRowModelCase(
            testDescription: "vertical",
            model: .longTitle,
            traits: UITraitCollection(preferredContentSizeCategory: .extraExtraLarge),
            height: 200
        ),
        TransactionRowModelCase(
            testDescription: "justBelowThreshold",
            model: .longTitle,
            traits: UITraitCollection(preferredContentSizeCategory: .extraLarge),
            height: 200
        )
    ])
    func appearance(testCase: TransactionRowModelCase) {
        let transactionRow = TransactionRow(model: testCase.model)
            .environment(\.locale, Locale(identifier: "uz_UZ"))

        assertSnapshot(
            of: transactionRow,
            as: .image(layout: .fixed(width: 320, height: testCase.height), traits: testCase.traits),
            named: testCase.testDescription
        )
    }
}
