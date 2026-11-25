//
//  PrimaryButtonStyle.swift
//  DesignSystem
//
//  Created by Temur Zaitov on 25/11/26.
//

import SwiftUI

public struct PrimaryButtonStyle: ButtonStyle {

    @Environment(\.isEnabled) private var isEnabled

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(TypographyToken.button.font)
            .foregroundStyle(
                isEnabled
                ? ColorTokens.textOnAccent.swiftUIColor
                : ColorTokens.textSecondary.swiftUIColor
            )
            .frame(maxWidth: .infinity, minHeight: 44)
            .padding(.horizontal, Spacing.large)
            .background(
                isEnabled
                ? ColorTokens.accent.swiftUIColor
                : ColorTokens.backgroundSecondary.swiftUIColor
            )
            .clipShape(RoundedRectangle(cornerRadius: Radius.medium))
            .opacity(configuration.isPressed ? 0.8 : 1)
    }
}

public extension ButtonStyle where Self == PrimaryButtonStyle {
    static var primary: PrimaryButtonStyle { PrimaryButtonStyle() }
}

#Preview {
    VStack {
        Button("Save") {}.buttonStyle(.primary)
        Button("Next") {}.buttonStyle(.primary).disabled(true)
        Button("Next") {}.buttonStyle(.plain)
     }
    .padding()
}
