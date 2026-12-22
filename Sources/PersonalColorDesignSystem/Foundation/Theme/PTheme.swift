import SwiftUI

// MARK: - PThemeColors

/// 테마별 색상 토큰 묶음.
public struct PThemeColors {

    // MARK: Theme-specific tokens
    public let accentPrimary: Color
    public let accentSecondary: Color
    public let backgroundTop: Color
    public let backgroundMid: Color
    public let backgroundBottom: Color
    /// 시트·모달처럼 배경 위로 올라온 면
    public let surface: Color
    /// 액센트로 채운 면(채워진 버튼·칩·체크박스 등) 위의 글자·아이콘 색. 대비 7:1 이상.
    public let onAccent: Color

    // MARK: Fixed tokens (모든 테마 공통 — 어두운 배경 기준, 값은 Color+Tokens.swift)
    public var glassFill: Color     { .pGlassFill }
    public var glassBorder: Color   { .pGlassBorder }
    public var glassSelected: Color { .pGlassSelected }

    public var textPrimary: Color   { .pTextPrimary }
    public var textSecondary: Color { .pTextSecondary }
    public var textTertiary: Color  { .pTextTertiary }

    public var success: Color     { .pSuccess }
    public var warning: Color     { .pWarning }
    public var destructive: Color { .pDestructive }

    public var shadow: Color          { .pShadow }
    public var toastBackground: Color { .pToastBackground }
    public var tabBarBackground: Color{ .pTabBarBackground }
}

// MARK: - PTheme

/// 퍼스널 컬러 시즌 기반 4가지 테마.
public enum PTheme: String, CaseIterable, Identifiable {
    case spring = "봄"
    case summer = "여름"
    case autumn = "가을"
    case winter = "겨울"

    public var id: String { rawValue }
    public var displayName: String { rawValue }

    public var icon: String {
        switch self {
        case .spring: return "leaf"
        case .summer: return "sun.max"
        case .autumn: return "wind"
        case .winter: return "snowflake"
        }
    }

    public var colors: PThemeColors {
        switch self {

        // 봄: 따뜻하고 생기있는 코럴 + 피치 (채도를 낮춘 파스텔)
        case .spring:
            return PThemeColors(
                accentPrimary:    Color(hex: 0xE3A08F),  // soft coral
                accentSecondary:  Color(hex: 0xE9BE9C),  // peach
                backgroundTop:    Color(hex: 0x1C1715),
                backgroundMid:    Color(hex: 0x241D1A),
                backgroundBottom: Color(hex: 0x1E1917),
                surface:          Color(hex: 0x2A2220),
                onAccent:         Color(hex: 0x2A1A15)
            )

        // 여름: 부드럽고 차가운 모브 + 블루 (정적 토큰 Color.pAccentPrimary 등과 같은 값)
        case .summer:
            return PThemeColors(
                accentPrimary:    .pAccentPrimary,       // mauve
                accentSecondary:  .pAccentSecondary,     // dusty blue
                backgroundTop:    .pBackgroundTop,
                backgroundMid:    .pBackgroundMid,
                backgroundBottom: .pBackgroundBottom,
                surface:          .pSurface,
                onAccent:         .pOnAccent
            )

        // 가을: 자연스럽고 깊은 머스터드 + 올리브
        case .autumn:
            return PThemeColors(
                accentPrimary:    Color(hex: 0xD2B470),  // mustard
                accentSecondary:  Color(hex: 0xAEB47F),  // olive
                backgroundTop:    Color(hex: 0x1A1913),
                backgroundMid:    Color(hex: 0x211F17),
                backgroundBottom: Color(hex: 0x1B1A14),
                surface:          Color(hex: 0x29271F),
                onAccent:         Color(hex: 0x2A2210)
            )

        // 겨울: 시원하고 투명한 아이시 블루 + 민트
        case .winter:
            return PThemeColors(
                accentPrimary:    Color(hex: 0x9CBEDB),  // icy blue
                accentSecondary:  Color(hex: 0x9ED3C5),  // mint
                backgroundTop:    Color(hex: 0x141A21),
                backgroundMid:    Color(hex: 0x19222C),
                backgroundBottom: Color(hex: 0x161D25),
                surface:          Color(hex: 0x212A34),
                onAccent:         Color(hex: 0x13212E)
            )
        }
    }
}

// MARK: - Environment

private struct PThemeColorsKey: EnvironmentKey {
    static let defaultValue: PThemeColors = PTheme.winter.colors
}

public extension EnvironmentValues {
    var pThemeColors: PThemeColors {
        get { self[PThemeColorsKey.self] }
        set { self[PThemeColorsKey.self] = newValue }
    }
}

public extension View {
    /// 이 뷰 및 하위 뷰 전체에 테마 적용.
    /// ```swift
    /// ContentView()
    ///     .pTheme(.spring)
    /// ```
    func pTheme(_ theme: PTheme) -> some View {
        environment(\.pThemeColors, theme.colors)
    }
}
