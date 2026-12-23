//
//  TypographyTokensTests.swift
//  DesignSystem
//
//  Created by Temur Zaitov on 24/11/26.
//

import Testing
import UIKit
import DesignSystem

struct TypographyTokensTests {

    @Test(arguments: TypographyToken.allCases)
    func fontGrowsWithLargerTextSize(token: TypographyToken) {
        let normalTraits = UITraitCollection(preferredContentSizeCategory: .large)
        let largeTraits = UITraitCollection(preferredContentSizeCategory: .accessibilityExtraExtraLarge)

        let normalFont = token.uiFont(compatibleWith: normalTraits)
        let largeFont = token.uiFont(compatibleWith: largeTraits)

        #expect(largeFont.pointSize > normalFont.pointSize)
    }
}
