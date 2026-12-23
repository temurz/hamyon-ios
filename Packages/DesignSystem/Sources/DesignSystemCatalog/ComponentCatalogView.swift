//
//  ComponentCatalogView.swift
//  DesignSystem
//
//  Created by Temur Zaitov on 07/12/26.
//

import DesignSystem
import SwiftUI

struct ComponentCatalogView: View {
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
        }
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

#Preview {
    ComponentCatalogView()
}

private struct ColorSample {
    let name: String
    let color: UIColor
}
