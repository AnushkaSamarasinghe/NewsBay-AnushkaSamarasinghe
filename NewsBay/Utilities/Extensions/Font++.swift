//
//  Font++.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-30.
//

import Foundation
import SwiftUI

extension Font {
    enum LexendDecaFont {
        case black
        case bold
        case extraBold
        case extraLight
        case light
        case medium
        case regular
        case semiBold
        case thin
        
        var value: String {
            switch self {
            case .black:
                return "LexendDeca-Black"
            case .bold:
                return "LexendDeca-Bold"
            case .extraBold:
                return "LexendDeca-ExtraBold"
            case .extraLight:
                return "LexendDeca-ExtraLight"
            case .light:
                return "LexendDeca-Light"
            case .medium:
                return "LexendDeca-Medium"
            case .regular:
                return "LexendDeca-Regular"
            case .semiBold:
                return "LexendDeca-SemiBold"
            case .thin:
                return "LexendDeca-Thin"
            }
        }
    }
    static func lexendDeca(_ type: LexendDecaFont, size: CGFloat) -> Font {
        return .custom(type.value, size: size)
    }
}
