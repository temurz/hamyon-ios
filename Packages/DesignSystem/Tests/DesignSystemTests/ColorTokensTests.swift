import Testing
@testable import DesignSystem
import UIKit

struct HexCase: Sendable, CustomTestStringConvertible {
    let testDescription: String
    let hex: UInt32
    let expected: RGB
}

struct TraitCase {
    let userInterfaceStyle: UIUserInterfaceStyle
    let hex: UInt32
}

struct RGB {

    let red: CGFloat
    let green: CGFloat
    let blue: CGFloat

    func isApproximatelyEqual(to expected: RGB) -> Bool {
        return abs(red - expected.red) < 0.001 &&
        abs(green - expected.green) < 0.001 &&
        abs(blue - expected.blue) < 0.001
    }
}

struct ColorTokensTests {
    @Test(arguments: [
        HexCase(testDescription: "white", hex: 0xFFFFFF, expected: RGB(red: 1, green: 1, blue: 1)),
        HexCase(testDescription: "black", hex: 0x000000, expected: RGB(red: 0, green: 0, blue: 0)),
        HexCase(testDescription: "green", hex: 0x0B7A5E, expected: RGB(red: 11.0/255, green: 122.0/255, blue: 94.0/255))
    ]
    )
    func hexInitializerProducesExpectedComponents(testCase: HexCase) {
        let color = UIColor(hex: testCase.hex)

        let rgb = rgbComponents(from: color)

        #expect(rgb.isApproximatelyEqual(to: testCase.expected))
    }

    @Test(arguments: [
        TraitCase(userInterfaceStyle: .light, hex: 0x0B7A5E),
        TraitCase(userInterfaceStyle: .dark, hex: 0x34C79A)
    ])
    func colorTokenResolvesForInterfaceStyle(testCase: TraitCase) {
        let traits = UITraitCollection(userInterfaceStyle: testCase.userInterfaceStyle)
        let resolved = ColorTokens.accent.resolvedColor(with: traits)

        let rgb = rgbComponents(from: resolved)

        let expected = rgbComponents(from: UIColor(hex: testCase.hex))

        #expect(rgb.isApproximatelyEqual(to: expected))
    }
}

extension ColorTokensTests {
    private func rgbComponents(from color: UIColor) -> RGB {
        var red: CGFloat = .zero
        var green: CGFloat = .zero
        var blue: CGFloat = .zero
        var alpha: CGFloat = .zero
        color.getRed(&red, green: &green, blue: &blue, alpha: &alpha)
        return RGB(red: red, green: green, blue: blue)
    }
}

extension CGFloat {
    fileprivate func isApproximatelyEqual(to expected: CGFloat) -> Bool {
        return abs(self - expected) < 0.001
    }
}
