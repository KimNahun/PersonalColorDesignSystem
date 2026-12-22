import SwiftUI
import PersonalColorDesignSystem

// Reads SCREENSHOT_TARGET launch arg (e.g. -SCREENSHOT_TARGET colors)
// and renders a single component centered against the design-system gradient,
// for capturing one PNG per component into Docs/Screenshots/.

struct ScreenshotHarness: View {
    let target: String

    /// Overlays draw their own full-screen dim layer, so they get no padding.
    private var isOverlay: Bool {
        ["modal", "bottomsheet", "actionsheet", "loadingoverlay"].contains(target)
    }

    var body: some View {
        ZStack {
            PGradientBackground().ignoresSafeArea()
            if isOverlay {
                content.ignoresSafeArea()
            } else {
                content.padding(20)
            }
        }
        .pTheme(.winter)
    }

    @ViewBuilder
    private var content: some View {
        switch target {
        // Foundation
        case "colors":             ColorsCapture()
        case "typography":         TypographyCapture()
        case "gradient-bg":        GradientBgCapture()
        case "gradient-accent-h":  GradientAccentHCapture()
        case "gradient-accent-v":  GradientAccentVCapture()
        case "gradient-text":      GradientTextCapture()
        case "themes":             ThemesCapture()

        // Buttons
        case "buttons-common":         ButtonsCommonCapture()
        case "buttons-common-small":   ButtonsCommonSmallCapture()
        case "buttons-danger":         ButtonsDangerCapture()
        case "buttons-bottom":         ButtonsBottomCapture()

        // Text input
        case "textfield":          TextFieldCapture()
        case "securefield":        SecureFieldCapture()
        case "formfield":          FormFieldCapture()

        // Selection
        case "checkbox":           CheckboxCapture()
        case "toggle":             ToggleCapture()
        case "segmented":          SegmentedCapture()
        case "dropdown":           DropdownCapture()
        case "chip":               ChipCapture()

        // Navigation
        case "navbar":             NavBarCapture()
        case "tabbar":             TabBarCapture()
        case "pageindicator":      PageIndicatorCapture()

        // Layout
        case "glasscard":          GlassCardCapture()
        case "sectionheader":      SectionHeaderCapture()
        case "listrow":            ListRowCapture()
        case "divider":            DividerCapture()

        // Data display
        case "avatar":             AvatarCapture()
        case "badge":              BadgeCapture()

        // Feedback
        case "banner":             BannerCapture()
        case "progressbar":        ProgressBarCapture()
        case "progressring":       ProgressRingCapture()
        case "skeleton":           SkeletonCapture()
        case "emptystate":         EmptyStateCapture()
        case "toast":              ToastCapture()

        // Overlays
        case "modal":              ModalCapture()
        case "bottomsheet":        BottomSheetCapture()
        case "actionsheet":        ActionSheetCapture()
        case "loadingoverlay":     LoadingOverlayCapture()

        // Background only — used as the reference frame for auto-cropping.
        case "blank":              Color.clear

        default:
            VStack(spacing: 8) {
                Text("Unknown target")
                    .font(.pTitle(20))
                    .foregroundStyle(Color.pTextPrimary)
                Text("\(target)")
                    .font(.pBody(14))
                    .foregroundStyle(Color.pTextSecondary)
            }
        }
    }
}

// MARK: - Tiny shared helpers (kept in sync with DesignSystemPreview style)

private struct SectionLabel: View {
    let text: String
    init(_ text: String) { self.text = text }
    var body: some View {
        Text(text)
            .font(.pCaption(12))
            .foregroundStyle(Color.pTextTertiary)
            .textCase(.uppercase)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private struct Swatch: View {
    let color: Color
    let label: String
    var dark: Bool = false
    var body: some View {
        VStack(spacing: 6) {
            RoundedRectangle(cornerRadius: 10)
                .fill(dark ? Color(white: 0.2) : Color(white: 0.9))
                .overlay(RoundedRectangle(cornerRadius: 10).fill(color))
                .frame(height: 46)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .strokeBorder(Color.white.opacity(0.2), lineWidth: 0.5)
                )
            Text(label)
                .font(.system(size: 10))
                .foregroundStyle(Color(white: 0.85))
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Foundation captures

private struct ColorsCapture: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                SectionLabel("Accent")
                HStack(spacing: 12) {
                    Swatch(color: .pAccentPrimary, label: "pAccentPrimary\nmauve")
                    Swatch(color: .pAccentSecondary, label: "pAccentSecondary\ndusty blue")
                }
                SectionLabel("Background")
                HStack(spacing: 12) {
                    Swatch(color: .pBackgroundTop, label: "pBackgroundTop")
                    Swatch(color: .pBackgroundMid, label: "pBackgroundMid")
                    Swatch(color: .pBackgroundBottom, label: "pBackgroundBottom")
                }
                SectionLabel("Glass")
                HStack(spacing: 12) {
                    Swatch(color: .pGlassFill, label: "pGlassFill", dark: true)
                    Swatch(color: .pGlassBorder, label: "pGlassBorder", dark: true)
                    Swatch(color: .pGlassSelected, label: "pGlassSelected", dark: true)
                }
                SectionLabel("Text")
                HStack(spacing: 12) {
                    Swatch(color: .pTextPrimary, label: "pTextPrimary", dark: true)
                    Swatch(color: .pTextSecondary, label: "pTextSecondary", dark: true)
                    Swatch(color: .pTextTertiary, label: "pTextTertiary", dark: true)
                }
                SectionLabel("Semantic")
                HStack(spacing: 12) {
                    Swatch(color: .pSuccess, label: "pSuccess")
                    Swatch(color: .pWarning, label: "pWarning")
                    Swatch(color: .pDestructive, label: "pDestructive")
                }
                SectionLabel("Misc")
                HStack(spacing: 12) {
                    Swatch(color: .pShadow, label: "pShadow", dark: true)
                    Swatch(color: .pToastBackground, label: "pToastBackground", dark: true)
                    Swatch(color: .pTabBarBackground, label: "pTabBarBackground", dark: true)
                }
            }
        }
    }
}

private struct TypographyCapture: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                SectionLabel("Typography")
                Group {
                    sample("pDisplay(34)", text: "Display", font: .pDisplay(34))
                    sample("pDisplay(28)", text: "Display", font: .pDisplay(28))
                    sample("pTitle(22)",   text: "Section Title", font: .pTitle(22))
                    sample("pTitle(17)",   text: "Section Title", font: .pTitle(17))
                    sample("pBodyMedium(16)", text: "Emphasized Body", font: .pBodyMedium(16))
                    sample("pBody(16)",    text: "Regular Body Text", font: .pBody(16))
                    sample("pBody(14)",    text: "Regular Body Text", font: .pBody(14))
                    sample("pCaption(12)", text: "Caption Label", font: .pCaption(12))
                }
            }
        }
    }

    private func sample(_ label: String, text: String, font: Font) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label).font(.system(size: 10)).foregroundStyle(Color.pTextTertiary)
            Text(text).font(font).foregroundStyle(Color.pTextPrimary)
            Divider().background(Color.pGlassBorder)
        }
    }
}

private struct GradientBgCapture: View {
    var body: some View {
        VStack(spacing: 16) {
            SectionLabel("Background Gradient")
            ZStack {
                PGradientBackground()
                Text("PGradientBackground")
                    .font(.pTitle(17))
                    .foregroundStyle(Color.pTextPrimary)
            }
            .frame(height: 240)
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }
}

private struct GradientAccentHCapture: View {
    var body: some View {
        VStack(spacing: 16) {
            SectionLabel("Accent Gradient — Horizontal")
            PAccentGradient(direction: .horizontal)
                .frame(height: 80)
                .clipShape(RoundedRectangle(cornerRadius: 14))
        }
    }
}

private struct GradientAccentVCapture: View {
    var body: some View {
        VStack(spacing: 16) {
            SectionLabel("Accent Gradient — Vertical")
            PAccentGradient(direction: .vertical)
                .frame(width: 200, height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 14))
        }
    }
}

private struct GradientTextCapture: View {
    var body: some View {
        VStack(spacing: 16) {
            SectionLabel("Accent Gradient — Text")
            PAccentGradient()
                .mask(
                    Text("Personal Color")
                        .font(.pDisplay(40))
                        .frame(maxWidth: .infinity)
                )
                .frame(height: 60)
        }
    }
}

private struct ThemesCapture: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionLabel("Themes")
            ForEach(PTheme.allCases) { theme in
                ThemeRow(theme: theme)
                    .pTheme(theme)
            }
        }
    }
}

/// 테마 하나를 그 테마 배경 위에 버튼·칩과 함께 보여 준다.
private struct ThemeRow: View {
    let theme: PTheme
    @Environment(\.pThemeColors) private var colors
    @State private var chipOn = true

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: theme.icon)
                    .foregroundStyle(colors.accentPrimary)
                Text(theme.displayName)
                    .font(.pBodyMedium(16))
                    .foregroundStyle(colors.textPrimary)
                Spacer()
                PAccentGradient()
                    .frame(width: 96, height: 8)
                    .clipShape(Capsule())
            }
            HStack(spacing: 8) {
                CommonButton(title: "확인", style: .filled) { }
                CommonButton(title: "취소", style: .outlined) { }
                PChip("선택됨", icon: "checkmark", isSelected: $chipOn)
                Spacer(minLength: 0)
            }
        }
        .padding(14)
        .background(
            ZStack {
                PGradientBackground()
                RoundedRectangle(cornerRadius: 14).strokeBorder(colors.glassBorder, lineWidth: 0.5)
            }
            .clipShape(RoundedRectangle(cornerRadius: 14))
        )
    }
}

// MARK: - Buttons

private struct ButtonsCommonCapture: View {
    var body: some View {
        VStack(spacing: 14) {
            SectionLabel("CommonButton")
            HStack(spacing: 10) {
                CommonButton(title: "Filled", style: .filled, action: {})
                CommonButton(title: "Outlined", style: .outlined, action: {})
                CommonButton(title: "Ghost", style: .ghost, action: {})
            }
        }
    }
}

private struct ButtonsCommonSmallCapture: View {
    var body: some View {
        VStack(spacing: 14) {
            SectionLabel("CommonButton — Small")
            HStack(spacing: 10) {
                CommonButton(title: "Small", style: .filled, size: .small, action: {})
                CommonButton(title: "Small", style: .outlined, size: .small, action: {})
                CommonButton(title: "Small", style: .ghost, size: .small, action: {})
            }
        }
    }
}

private struct ButtonsDangerCapture: View {
    var body: some View {
        VStack(spacing: 14) {
            SectionLabel("DangerButton")
            HStack(spacing: 10) {
                DangerButton(title: "회원 탈퇴", style: .outlined, action: {})
                DangerButton(title: "삭제", style: .filled, action: {})
            }
        }
    }
}

private struct ButtonsBottomCapture: View {
    var body: some View {
        VStack(spacing: 12) {
            SectionLabel("BottomPlacedButton")
            BottomPlacedButton(title: "다음으로") {}
            BottomPlacedButton(title: "취소", isSecondary: true) {}
            BottomPlacedButton(title: "로딩 중...", isLoading: true) {}
        }
    }
}

// MARK: - Text input

private struct TextFieldCapture: View {
    @State private var text = "검색어 예시"
    var body: some View {
        VStack(spacing: 14) {
            SectionLabel("PTextField")
            PTextField(placeholder: "검색어 입력", text: $text,
                       leadingIcon: "magnifyingglass", trailingIcon: "xmark.circle.fill")
        }
    }
}

private struct SecureFieldCapture: View {
    @State private var text = "password123"
    var body: some View {
        VStack(spacing: 14) {
            SectionLabel("PSecureField")
            PSecureField(placeholder: "비밀번호 입력", text: $text, leadingIcon: "lock")
        }
    }
}

private struct FormFieldCapture: View {
    @State private var text = "wrong-email"
    var body: some View {
        VStack(spacing: 14) {
            SectionLabel("PFormField")
            PFormField(label: "이메일", state: .error, message: "올바른 이메일을 입력하세요") {
                PTextField(placeholder: "email@example.com", text: $text)
            }
        }
    }
}

// MARK: - Selection

private struct CheckboxCapture: View {
    @State private var s1: PCheckboxState = .checked
    @State private var s2: PCheckboxState = .unchecked
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionLabel("PCheckbox")
            PCheckbox("약관에 동의합니다", state: $s1)
            PCheckbox("선택 항목입니다", state: $s2)
        }
    }
}

private struct ToggleCapture: View {
    @State private var on = true
    @State private var off = false
    var body: some View {
        VStack(spacing: 14) {
            SectionLabel("PToggle")
            PToggle("다크 모드", isOn: $on, icon: "moon.fill")
            PToggle("알림", isOn: $off, icon: "bell.fill")
        }
    }
}

private struct SegmentedCapture: View {
    @State private var idx = 1
    var body: some View {
        VStack(spacing: 14) {
            SectionLabel("PSegmentedControl")
            PSegmentedControl(options: ["전체", "인기", "최신", "추천"], selected: $idx)
        }
    }
}

private struct DropdownCapture: View {
    @State private var sel: String? = "음악"
    var body: some View {
        VStack(spacing: 14) {
            SectionLabel("PDropdownButton")
            PDropdownButton(
                placeholder: "카테고리 선택",
                options: ["전체", "음악", "스포츠", "기술"],
                selectedOption: $sel
            )
        }
    }
}

private struct ChipCapture: View {
    @State private var on = true
    @State private var off = false
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionLabel("PChip")
            HStack(spacing: 8) {
                PChip("선택됨", icon: "star.fill", isSelected: $on)
                PChip("미선택", icon: "star", isSelected: $off)
            }
            HStack(spacing: 8) {
                PChip("삭제 가능", icon: "tag", onRemove: {})
                PChip("라벨", icon: "info.circle")
            }
        }
    }
}

// MARK: - Navigation

private struct NavBarCapture: View {
    var body: some View {
        VStack(spacing: 14) {
            SectionLabel("PNavigationBar")
            PNavigationBar(title: "설정", onBack: {}) {
                Image(systemName: "gearshape")
                    .foregroundStyle(Color.pTextSecondary)
            }
        }
    }
}

private struct TabBarCapture: View {
    @State private var sel = 0
    var body: some View {
        VStack(spacing: 14) {
            SectionLabel("PTabBar")
            PTabBar(
                items: [
                    PTabItem(icon: "house", title: "홈"),
                    PTabItem(icon: "magnifyingglass", title: "탐색"),
                    PTabItem(icon: "person", title: "프로필")
                ],
                selected: $sel
            )
        }
    }
}

private struct PageIndicatorCapture: View {
    @State private var cur = 2
    var body: some View {
        VStack(spacing: 14) {
            SectionLabel("PPageIndicator")
            PPageIndicator(total: 5, current: $cur, isInteractive: true)
                .padding(.vertical, 16)
        }
    }
}

// MARK: - Layout

private struct GlassCardCapture: View {
    var body: some View {
        VStack(spacing: 14) {
            SectionLabel("GlassCard")
            GlassCard {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Card Title")
                        .font(.pTitle(17)).foregroundStyle(Color.pTextPrimary)
                    Text("글래스 모피즘 카드 컴포넌트입니다.")
                        .font(.pBody(14)).foregroundStyle(Color.pTextSecondary)
                }
                .padding()
            }
            GlassCard(cornerRadius: 12) {
                HStack(spacing: 12) {
                    Image(systemName: "star.fill")
                        .foregroundStyle(Color.pAccentPrimary)
                    Text("작은 카드")
                        .font(.pBodyMedium(15))
                        .foregroundStyle(Color.pTextPrimary)
                    Spacer()
                    Text("→").foregroundStyle(Color.pTextTertiary)
                }
                .padding()
            }
        }
    }
}

private struct SectionHeaderCapture: View {
    var body: some View {
        VStack(spacing: 14) {
            SectionLabel("PSectionHeader")
            PSectionHeader("인기 항목", actionTitle: "더보기", action: {})
            PSectionHeader("최근 활동")
        }
    }
}

private struct ListRowCapture: View {
    var body: some View {
        VStack(spacing: 0) {
            SectionLabel("PListRow").padding(.bottom, 8)
            PListRow(icon: "bell.fill", iconColor: .pAccentPrimary,
                     title: "알림 설정", subtitle: "푸시 알림을 관리합니다", showChevron: true)
            PListRow(icon: "lock.fill", iconColor: .pSuccess,
                     title: "개인정보", showChevron: true)
            PListRow(icon: "paintbrush.fill", iconColor: .pWarning,
                     title: "테마") {
                Text("Winter")
                    .font(.pCaption(12))
                    .foregroundStyle(Color.pTextTertiary)
            }
        }
    }
}

private struct DividerCapture: View {
    var body: some View {
        VStack(spacing: 20) {
            SectionLabel("PDivider")
            PDivider()
            PDivider(label: "또는")
            PDivider()
        }
    }
}

// MARK: - Data display

private struct AvatarCapture: View {
    var body: some View {
        VStack(spacing: 14) {
            SectionLabel("PAvatar")
            HStack(spacing: 12) {
                PAvatar(content: .initials("NH"), size: .sm)
                PAvatar(content: .initials("AB", background: .pAccentPrimary), size: .md)
                PAvatar(content: .icon("person.fill"), size: .lg, showBorder: true)
                PAvatar(content: .initials("XL"), size: .xl)
            }
        }
    }
}

private struct BadgeCapture: View {
    var body: some View {
        VStack(spacing: 18) {
            SectionLabel("PBadge")
            HStack(spacing: 24) {
                Image(systemName: "bell.fill")
                    .font(.title)
                    .foregroundStyle(Color.pTextPrimary)
                    .pBadge(count: 5)
                Image(systemName: "envelope.fill")
                    .font(.title)
                    .foregroundStyle(Color.pTextPrimary)
                    .pBadgeDot()
                PBadge(style: .label("NEW"), color: .pSuccess)
                PBadge(style: .count(99))
            }
        }
    }
}

// MARK: - Feedback

private struct BannerCapture: View {
    var body: some View {
        VStack(spacing: 10) {
            SectionLabel("PBanner")
            PBanner(type: .success, message: "저장 완료!", isDismissible: false)
            PBanner(type: .warning, title: "주의", message: "저장 공간이 부족합니다")
            PBanner(type: .error, message: "네트워크 오류가 발생했습니다")
            PBanner(type: .info, message: "새 버전이 있습니다")
        }
    }
}

private struct ProgressBarCapture: View {
    var body: some View {
        VStack(spacing: 18) {
            SectionLabel("PProgressBar")
            PProgressBar(progress: 0.65, showLabel: true)
            PProgressBar(progress: 0.3, showLabel: true)
            PProgressBar(isIndeterminate: true)
        }
    }
}

private struct ProgressRingCapture: View {
    var body: some View {
        VStack(spacing: 18) {
            SectionLabel("PProgressRing")
            HStack(spacing: 24) {
                PProgressRing(progress: 0.25, size: 64, showLabel: true)
                PProgressRing(progress: 0.65, size: 64, showLabel: true)
                PProgressRing(progress: 1.0,  size: 64, showLabel: true)
            }
        }
    }
}

private struct SkeletonCapture: View {
    var body: some View {
        VStack(spacing: 14) {
            SectionLabel("PSkeletonLoader")
            PSkeletonLoader(preset: .listRow)
            PSkeletonLoader(preset: .card)
        }
    }
}

private struct EmptyStateCapture: View {
    var body: some View {
        VStack(spacing: 14) {
            SectionLabel("EmptyStateView")
            EmptyStateView(
                icon: "magnifyingglass",
                title: "검색 결과가 없습니다",
                description: "다른 검색어로 시도해 보세요.",
                actionTitle: "다시 검색",
                action: {}
            )
        }
    }
}

private struct ToastCapture: View {
    @State private var showSuccess = true
    @State private var showWarning = true
    @State private var showError   = true
    @State private var showInfo    = true
    var body: some View {
        VStack(spacing: 12) {
            SectionLabel("Toast")
            // Render toasts as a static stack so the screenshot captures all 4 types.
            ToastChip(type: .success, message: "저장됐습니다!")
            ToastChip(type: .warning, message: "주의가 필요합니다")
            ToastChip(type: .error,   message: "오류가 발생했습니다")
            ToastChip(type: .info,    message: "알림 메시지입니다")
        }
    }
}

private struct ToastChip: View {
    let type: ToastType
    let message: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: type.iconName)
                .foregroundStyle(type.tintColor)
            Text(message)
                .font(.pBodyMedium(14))
                .foregroundStyle(Color.pTextPrimary)
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.pToastBackground)
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .strokeBorder(Color.pGlassBorder, lineWidth: 0.5)
                )
        )
    }
}

private extension ToastType {
    var iconName: String {
        switch self {
        case .success: return "checkmark.circle.fill"
        case .warning: return "exclamationmark.triangle.fill"
        case .error:   return "xmark.circle.fill"
        case .info:    return "info.circle.fill"
        }
    }
    var tintColor: Color {
        switch self {
        case .success: return .pSuccess
        case .warning: return .pWarning
        case .error:   return .pDestructive
        case .info:    return .pAccentPrimary
        }
    }
}

// MARK: - Overlays (rendered open)

private struct ModalCapture: View {
    @State private var show = true
    var body: some View {
        Color.clear
            .actionCheckModal(
                isPresented: $show,
                title: "정말 삭제하시겠습니까?",
                onConfirm: {}
            )
    }
}

private struct BottomSheetCapture: View {
    @State private var show = true
    var body: some View {
        Color.clear
            .pBottomSheet(isPresented: $show) {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Bottom Sheet")
                        .font(.pTitle(20)).foregroundStyle(Color.pTextPrimary)
                    Text("여기에 콘텐츠가 들어갑니다.\n스와이프로 닫을 수 있습니다.")
                        .font(.pBody(15)).foregroundStyle(Color.pTextSecondary)
                    CommonButton(title: "확인", style: .filled) { }
                }
                .padding()
            }
    }
}

private struct ActionSheetCapture: View {
    @State private var show = true
    var body: some View {
        Color.clear
            .pActionSheet(isPresented: $show, title: "작업 선택", items: [
                PActionSheetItem(title: "편집", icon: "pencil") {},
                PActionSheetItem(title: "공유", icon: "square.and.arrow.up") {},
                PActionSheetItem(title: "삭제", icon: "trash", role: .destructive) {},
            ])
    }
}

private struct LoadingOverlayCapture: View {
    @State private var loading = true
    var body: some View {
        Color.clear
            .pLoadingOverlay(isLoading: $loading, message: "처리 중...")
    }
}
