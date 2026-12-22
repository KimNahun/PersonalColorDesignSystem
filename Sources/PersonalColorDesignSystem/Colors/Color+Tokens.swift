import SwiftUI

// MARK: - SwiftUI Color Tokens
//
// 눈이 편한 다크 팔레트: 채도를 낮춘 액센트, 순백 대신 오프화이트 글자,
// 채워진 버튼은 어두운 글자(pOnAccent)로 대비 7:1 이상.
// 액센트·배경·surface·onAccent 정적 토큰은 여름 테마 값이다. 테마를 따라야 하면 `pThemeColors`를 쓴다.

public extension Color {

    // MARK: Accent (여름: 모브 + 더스티 블루)
    static let pAccentPrimary   = Color(hex: 0xB7A6CC)  // mauve
    static let pAccentSecondary = Color(hex: 0xA3B7D4)  // dusty blue
    /// 액센트로 채운 면 위의 글자·아이콘 색
    static let pOnAccent        = Color(hex: 0x211B2B)

    // MARK: Background
    static let pBackgroundTop    = Color(hex: 0x18171E)
    static let pBackgroundMid    = Color(hex: 0x1F1D28)
    static let pBackgroundBottom = Color(hex: 0x1A1921)
    /// 시트·모달처럼 배경 위로 올라온 면
    static let pSurface          = Color(hex: 0x27252F)

    // MARK: Glass
    static let pGlassFill     = Color.white.opacity(0.06)
    static let pGlassBorder   = Color.white.opacity(0.10)
    static let pGlassSelected = Color.white.opacity(0.11)

    // MARK: Text (순백 대신 오프화이트로 눈부심을 줄임)
    static let pTextPrimary   = Color(hex: 0xECEEF1)
    static let pTextSecondary = Color(hex: 0xECEEF1).opacity(0.68)
    static let pTextTertiary  = Color(hex: 0xECEEF1).opacity(0.48)

    // MARK: Semantic
    static let pSuccess     = Color(hex: 0x93C4A8)  // sage
    static let pWarning     = Color(hex: 0xDDB97E)  // sand
    static let pDestructive = Color(hex: 0xDE8F8F)  // dusty rose

    // MARK: Misc
    static let pShadow           = Color.black.opacity(0.35)
    static let pToastBackground  = Color(hex: 0x23262C).opacity(0.96)
    static let pTabBarBackground = Color(hex: 0x14171C)
}

extension Color {
    /// 0xRRGGBB 형식. 패키지 안에서만 쓴다.
    init(hex: UInt32, opacity: Double = 1) {
        self.init(
            red:   Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue:  Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }
}
