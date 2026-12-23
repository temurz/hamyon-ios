//
//  Card.swift
//  DesignSystem
//
//  Created by Temur Zaitov on 25/11/26.
//

import SwiftUI

struct CardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(Spacing.large)
            .background(ColorTokens.backgroundSecondary.swiftUIColor)
            .clipShape(RoundedRectangle(cornerRadius: Radius.large))
    }
}

public extension View {
    func card() -> some View {
        modifier(CardModifier())
    }
}

#Preview {
    VStack {
        Text("Hello, World!")
            .padding()
            .card()
    }
}
