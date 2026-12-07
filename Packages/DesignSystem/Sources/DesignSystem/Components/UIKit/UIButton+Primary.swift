//
//  UIButton+Primary.swift
//  DesignSystem
//
//  Created by Temur Zaitov on 04/12/26.
//

import UIKit

public extension UIButton {
    static func primary(title: String) -> UIButton {
        var config = UIButton.Configuration.filled()
        let button = UIButton()
        config.title = title
        config.cornerStyle = .fixed
        config.background.cornerRadius = Radius.medium
        
        button.configuration = config
        
        button.configurationUpdateHandler = { button in
            var config = button.configuration
            let backgroundColor = button.isEnabled ? ColorTokens.accent : ColorTokens.backgroundSecondary
            let foregroundColor = button.isEnabled ? ColorTokens.textOnAccent : ColorTokens.textSecondary
            
            config?.background.backgroundColor = backgroundColor
            config?.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { attributes in
                var updated = attributes
                updated.font = TypographyToken.button.uiFont
                updated.foregroundColor = foregroundColor
                return updated
            }
            button.configuration = config
        }

        button.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
        return button
    }
}

#Preview {
    let button = UIButton.primary(title: "Save")
    button.isEnabled = false
    return button
}
