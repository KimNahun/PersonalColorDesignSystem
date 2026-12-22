import UIKit

// MARK: - UIKit Color Tokens
// prefix `p` to avoid collision with other projects
// 값은 Color+Tokens.swift(SwiftUI)와 같다.

public extension UIColor {

    // MARK: Accent (여름: 모브 + 더스티 블루)
    static let pAccentPrimary   = UIColor(hex: 0xB7A6CC)  // mauve
    static let pAccentSecondary = UIColor(hex: 0xA3B7D4)  // dusty blue
    /// 액센트로 채운 면 위의 글자·아이콘 색
    static let pOnAccent        = UIColor(hex: 0x211B2B)

    // MARK: Background
    static let pBackgroundTop    = UIColor(hex: 0x18171E)
    static let pBackgroundMid    = UIColor(hex: 0x1F1D28)
    static let pBackgroundBottom = UIColor(hex: 0x1A1921)
    /// 시트·모달처럼 배경 위로 올라온 면
    static let pSurface          = UIColor(hex: 0x27252F)

    // MARK: Glass
    static let pGlassFill     = UIColor.white.withAlphaComponent(0.06)
    static let pGlassBorder   = UIColor.white.withAlphaComponent(0.10)
    static let pGlassSelected = UIColor.white.withAlphaComponent(0.11)

    // MARK: Text
    static let pTextPrimary   = UIColor(hex: 0xECEEF1)
    static let pTextSecondary = UIColor(hex: 0xECEEF1, alpha: 0.68)
    static let pTextTertiary  = UIColor(hex: 0xECEEF1, alpha: 0.48)

    // MARK: Semantic
    static let pSuccess     = UIColor(hex: 0x93C4A8)  // sage
    static let pWarning     = UIColor(hex: 0xDDB97E)  // sand
    static let pDestructive = UIColor(hex: 0xDE8F8F)  // dusty rose

    // MARK: Misc
    static let pShadow           = UIColor.black.withAlphaComponent(0.35)
    static let pToastBackground  = UIColor(hex: 0x23262C, alpha: 0.96)
    static let pTabBarBackground = UIColor(hex: 0x14171C)
}

extension UIColor {
    /// 0xRRGGBB 형식. 패키지 안에서만 쓴다.
    convenience init(hex: UInt32, alpha: CGFloat = 1) {
        self.init(
            red:   CGFloat((hex >> 16) & 0xFF) / 255,
            green: CGFloat((hex >> 8) & 0xFF) / 255,
            blue:  CGFloat(hex & 0xFF) / 255,
            alpha: alpha
        )
    }
}
