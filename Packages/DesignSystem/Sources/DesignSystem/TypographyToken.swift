//
//  TypographyToken.swift
//  DesignSystem
//
//  Created by Temur Zaitov on 24/11/26.
//

import SwiftUI

private struct Spec {
    let uiFontStyle: UIFont.TextStyle
    let fontStyle: Font.TextStyle
    var isBold: Bool = false
}

public enum TypographyToken: CaseIterable, Sendable {
    case balance
    case sectionHeader
    case body
    case caption
    case button

    private var spec: Spec {
        switch self {
        case .balance:
                .init(uiFontStyle: .largeTitle, fontStyle: .largeTitle, isBold: true)
        case .sectionHeader:
                .init(uiFontStyle: .headline, fontStyle: .headline)
        case .body:
                .init(uiFontStyle: .body, fontStyle: .body)
        case .caption:
                .init(uiFontStyle: .caption1, fontStyle: .caption)
        case .button:
                .init(uiFontStyle: .headline, fontStyle: .headline)
        }
    }

    public var font: Font {
        spec.isBold
        ? Font.system(spec.fontStyle).bold()
        : Font.system(spec.fontStyle)
    }

    public var uiFont: UIFont {
        uiFont(compatibleWith: .current)
    }

    public func uiFont(compatibleWith traits: UITraitCollection) -> UIFont {
        if spec.isBold {
            let defaultTraits = UITraitCollection(preferredContentSizeCategory: .large)
            let baseSize = UIFont.preferredFont(forTextStyle: spec.uiFontStyle, compatibleWith: defaultTraits).pointSize
            let font: UIFont = .systemFont(ofSize: baseSize, weight: .bold)
            return UIFontMetrics(forTextStyle: spec.uiFontStyle).scaledFont(for: font, compatibleWith: traits)
        }
        return UIFont.preferredFont(forTextStyle: spec.uiFontStyle, compatibleWith: traits)
    }
}
