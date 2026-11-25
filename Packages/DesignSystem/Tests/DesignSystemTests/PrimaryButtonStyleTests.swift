//
//  PrimaryButtonStyleTests.swift
//  DesignSystem
//
//  Created by Temur Zaitov on 25/11/26.
//

import SnapshotTesting
import DesignSystem
import Testing
import SwiftUI

struct ButtonStyleCase: CustomTestStringConvertible {
    let testDescription: String
    let traits: UITraitCollection
    var isEnabled: Bool = true
}

@MainActor
struct PrimaryButtonStyleTests {

    @Test(arguments: [
        ButtonStyleCase(testDescription: "light", traits: UITraitCollection(userInterfaceStyle: .light)),
        ButtonStyleCase(testDescription: "dark", traits: UITraitCollection(userInterfaceStyle: .dark)),
        ButtonStyleCase(
            testDescription: "extraLarge",
            traits: UITraitCollection(preferredContentSizeCategory: .accessibilityExtraLarge)
        ),
        ButtonStyleCase(
            testDescription: "disabled",
            traits: UITraitCollection(userInterfaceStyle: .light),
            isEnabled: false
        )
    ])
    func buttonAppearance(testCase: ButtonStyleCase) {
        let button = Button("Save") {}.buttonStyle(.primary).disabled(!testCase.isEnabled)
        assertSnapshot(
            of: button,
            as: .image(layout: .fixed(width: 320, height: 80), traits: testCase.traits),
            named: testCase.testDescription
        )
    }
}
