//
//  CardTests.swift
//  DesignSystem
//
//  Created by Temur Zaitov on 25/11/26.
//

import Testing
import DesignSystem
import SnapshotTesting
import SwiftUI

struct CardCase: CustomTestStringConvertible {
    let testDescription: String
    let traits: UITraitCollection
}

@MainActor
struct CardTests {
    @Test(arguments: [
        CardCase(testDescription: "light", traits: UITraitCollection(userInterfaceStyle: .light)),
        CardCase(testDescription: "dark", traits: UITraitCollection(userInterfaceStyle: .dark)),
        CardCase(
            testDescription: "extraLarge",
            traits: UITraitCollection(preferredContentSizeCategory: .accessibilityExtraExtraExtraLarge)
        )
    ])
    func cardAppearance(testCase: CardCase) {
        let card = Text("Hello, World!").frame(maxWidth: .infinity, alignment: .leading).card()
        assertSnapshot(
            of: card,
            as: .image(layout: .fixed(width: 320, height: 100), traits: testCase.traits),
            named: testCase.testDescription
        )
    }
}
