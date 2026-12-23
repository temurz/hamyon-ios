//
//  TransactionRow.swift
//  DesignSystem
//
//  Created by Temur Zaitov on 03/12/26.
//

import SwiftUI

public extension TransactionRow {
    struct Model: Sendable {
        let iconName: String
        let categoryName: String
        let amount: Decimal
        let currencyCode: String
        let amountStyle: AmountStyle

        public init(
            iconName: String,
            categoryName: String,
            amount: Decimal,
            currencyCode: String,
            amountStyle: AmountStyle
        ) {
            self.iconName = iconName
            self.categoryName = categoryName
            self.amount = amount
            self.currencyCode = currencyCode
            self.amountStyle = amountStyle
        }
    }
}

public struct TransactionRow: View {
    let model: Model

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @ScaledMetric private var iconWidth: CGFloat = 24

    private var layout: AnyLayout {
        isVertical
        ? AnyLayout(VStackLayout(alignment: .leading))
        : AnyLayout(HStackLayout())
    }

    private var isVertical: Bool { dynamicTypeSize >= .xxLarge }

    public init(model: Model) {
        self.model = model
    }

    public var body: some View {
        layout {
            HStack(alignment: .center) {
                Image(systemName: model.iconName)
                    .accessibilityHidden(true)
                    .frame(width: iconWidth)
                Text(model.categoryName)
                    .font(TypographyToken.body.font)
            }
            if !isVertical {
                Spacer()
            }
            AmountText(
                value: model.amount,
                currencyCode: model.currencyCode,
                style: model.amountStyle
            )
            .layoutPriority(1)
        }
        .accessibilityElement(children: .combine)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    let modelOne = TransactionRow.Model(
        iconName: "cart",
        categoryName: "Grocery",
        amount: 1_000_000,
        currencyCode: "UZS",
        amountStyle: .expense
    )
    let modelTwo = TransactionRow.Model(
        iconName: "car",
        categoryName: "Taxi",
        amount: 32_000,
        currencyCode: "UZS",
        amountStyle: .neutral
    )
    let modelThree = TransactionRow.Model(
        iconName: "house",
        categoryName: "Very very long category name with so many letters",
        amount: 32_000_000_000,
        currencyCode: "UZS",
        amountStyle: .income
    )
    VStack(spacing: 8) {
        TransactionRow(
            model: modelOne
        )
        TransactionRow(
            model: modelTwo
        )
        TransactionRow(
            model: modelThree
        )
    }
    .padding()
    .environment(\.locale, Locale(identifier: "uz"))
}
