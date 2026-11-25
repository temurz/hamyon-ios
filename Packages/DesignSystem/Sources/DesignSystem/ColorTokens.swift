//
//  ColorTokens.swift
//  DesignSystem
//
//  Created by Temur Zaitov on 23/11/26.
//

import SwiftUI

public enum ColorTokens {
    public static let textPrimary: UIColor = .label
    public static let textSecondary: UIColor = .secondaryLabel
    public static let backgroundPrimary: UIColor = .systemBackground
    public static let backgroundSecondary: UIColor = .secondarySystemBackground
    public static let separator: UIColor = .separator

    public static let accent: UIColor = dynamicColor(light: 0x0B7A5E, dark: 0x34C79A)
    public static let textOnAccent: UIColor = dynamicColor(light: 0xFFFFFF, dark: 0x0B1F19)
    public static let income: UIColor = dynamicColor(light: 0x1E7F3C, dark: 0x4CD964)
    public static let expense: UIColor = dynamicColor(light: 0xC62828, dark: 0xFF6B6B)
}

extension ColorTokens {
    private static func dynamicColor(light: UInt32, dark: UInt32) -> UIColor {
        UIColor { traits in
            switch traits.userInterfaceStyle {
            case .dark:
                return UIColor(hex: dark)
            default:
                return UIColor(hex: light)
            }
        }
    }
}

extension UIColor {
    convenience init(hex: UInt32) {
        let red = CGFloat((hex >> 16) & 0xFF)/255
        let green = CGFloat((hex >> 8) & 0xFF)/255
        let blue = CGFloat(hex & 0xFF)/255

        self.init(red: red, green: green, blue: blue, alpha: 1)
    }
}

public extension UIColor {
    var swiftUIColor: Color {
        Color(uiColor: self)
    }
}
