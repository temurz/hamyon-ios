//
//  UIButton+PrimaryTests.swift
//  DesignSystem
//
//  Created by Temur Zaitov on 07/12/26.
//

import UIKit
import Testing
import DesignSystem
import SnapshotTesting

@MainActor
struct PrimaryUIButtonConfigurationTests {
    @Test(arguments: [
        ButtonStyleCase(testDescription: "light", traits: UITraitCollection(userInterfaceStyle: .light)),
        ButtonStyleCase(testDescription: "dark", traits: UITraitCollection(userInterfaceStyle: .dark)),
        ButtonStyleCase(
            testDescription: "disabledLight",
            traits: UITraitCollection(userInterfaceStyle: .light),
            isEnabled: false
        ),
        ButtonStyleCase(
            testDescription: "disabledDark",
            traits: UITraitCollection(userInterfaceStyle: .dark),
            isEnabled: false
        ),
        ButtonStyleCase(
            testDescription: "extraLarge",
            traits: UITraitCollection(preferredContentSizeCategory: .accessibilityExtraLarge)
        )
    ])
    func appearance(testCase: ButtonStyleCase) {
        let button = UIButton.primary(title: "Save")
        button.isEnabled = testCase.isEnabled

        let container = UIView(frame: CGRect(x: 0, y: 0, width: 320, height: 100))
        container.addSubview(button)
        button.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            button.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            button.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            button.centerYAnchor.constraint(equalTo: container.centerYAnchor)
        ])

        assertSnapshot(
            of: container,
            as: .image(size: .init(width: 320, height: 100), traits: testCase.traits),
            named: testCase.testDescription
        )
    }

    @Test
    func buttonIsDeallocated() {
        var button: UIButton? = UIButton.primary(title: "Save")
        weak let weakButton = button
        button?.layoutIfNeeded()
        button = nil
        #expect(weakButton == nil)
    }
}
