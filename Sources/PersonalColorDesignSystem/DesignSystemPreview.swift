import SwiftUI

// MARK: - Color Palette Preview

#Preview("Colors") {
    ScrollView {
        VStack(alignment: .leading, spacing: 24) {

            PreviewSectionHeader("Accent")
            HStack(spacing: 12) {
                ColorSwatch(color: .pAccentPrimary,   label: "pAccentPrimary\nsoft lavender")
                ColorSwatch(color: .pAccentSecondary, label: "pAccentSecondary\nsoft pink")
            }

            PreviewSectionHeader("Background")
            HStack(spacing: 12) {
                ColorSwatch(color: .pBackgroundTop,    label: "pBackgroundTop\ndeep navy")
                ColorSwatch(color: .pBackgroundMid,    label: "pBackgroundMid\ndark purple")
                ColorSwatch(color: .pBackgroundBottom, label: "pBackgroundBottom\ndeep blue-purple")
            }

            PreviewSectionHeader("Glass")
            HStack(spacing: 12) {
                ColorSwatch(color: .pGlassFill,     label: "pGlassFill\nwhite 8%",  dark: true)
                ColorSwatch(color: .pGlassBorder,   label: "pGlassBorder\nwhite 15%", dark: true)
                ColorSwatch(color: .pGlassSelected, label: "pGlassSelected\nwhite 12%", dark: true)
            }

            PreviewSectionHeader("Text")
            VStack(spacing: 8) {
                HStack(spacing: 12) {
                    ColorSwatch(color: .pTextPrimary,   label: "pTextPrimary",   dark: true)
                    ColorSwatch(color: .pTextSecondary, label: "pTextSecondary", dark: true)
                    ColorSwatch(color: .pTextTertiary,  label: "pTextTertiary",  dark: true)
                }
            }

            PreviewSectionHeader("Semantic")
            HStack(spacing: 12) {
                ColorSwatch(color: .pSuccess,     label: "pSuccess\nsoft green")
                ColorSwatch(color: .pWarning,     label: "pWarning\nwarm orange")
                ColorSwatch(color: .pDestructive, label: "pDestructive\nsoft red-pink")
            }

            PreviewSectionHeader("Misc")
            HStack(spacing: 12) {
                ColorSwatch(color: .pShadow,           label: "pShadow\nblack 40%",   dark: true)
                ColorSwatch(color: .pToastBackground,  label: "pToastBackground",     dark: true)
                ColorSwatch(color: .pTabBarBackground, label: "pTabBarBackground",    dark: true)
            }
        }
        .padding()
    }
    .background(Color(white: 0.15))
}

// MARK: - Typography Preview

#Preview("Typography") {
    ZStack {
        Color.pBackgroundTop.ignoresSafeArea()

        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                PreviewSectionHeader("Font Scale")
                    .foregroundStyle(Color.pTextSecondary)

                Group {
                    TypographySample(label: "pDisplay(34)", text: "Display", font: .pDisplay(34))
                    TypographySample(label: "pDisplay(28)", text: "Display", font: .pDisplay(28))
                    TypographySample(label: "pTitle(22)",   text: "Section Title", font: .pTitle(22))
                    TypographySample(label: "pTitle(17)",   text: "Section Title", font: .pTitle(17))
                    TypographySample(label: "pBodyMedium(16)", text: "Emphasized Body", font: .pBodyMedium(16))
                    TypographySample(label: "pBody(16)",    text: "Regular Body Text", font: .pBody(16))
                    TypographySample(label: "pBody(14)",    text: "Regular Body Text", font: .pBody(14))
                    TypographySample(label: "pCaption(12)", text: "Caption Label", font: .pCaption(12))
                }
            }
            .padding()
        }
    }
}

// MARK: - Gradient Preview

#Preview("Gradients") {
    ScrollView {
        VStack(spacing: 20) {
            PreviewSectionHeader("Background Gradient")
                .padding(.horizontal)

            ZStack {
                PGradientBackground()
                Text("PGradientBackground")
                    .font(.pTitle(17))
                    .foregroundStyle(Color.pTextPrimary)
            }
            .frame(height: 180)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .padding(.horizontal)

            PreviewSectionHeader("Accent Gradient — Horizontal")
                .padding(.horizontal)

            PAccentGradient(direction: .horizontal)
                .frame(height: 60)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .padding(.horizontal)

            PreviewSectionHeader("Accent Gradient — Vertical")
                .padding(.horizontal)

            PAccentGradient(direction: .vertical)
                .frame(height: 120)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .padding(.horizontal)

            PreviewSectionHeader("Accent Gradient — Text")
                .padding(.horizontal)

            PAccentGradient()
                .mask(
                    Text("Personal Color")
                        .font(.pDisplay(40))
                        .frame(maxWidth: .infinity)
                )
                .frame(height: 60)
                .padding(.horizontal)
        }
        .padding(.vertical)
    }
    .background(Color(white: 0.12))
}

// MARK: - Components Preview

#Preview("GlassCard") {
    ZStack {
        PGradientBackground()

        ScrollView {
            VStack(spacing: 24) {
                PreviewSectionHeader("Default (cornerRadius: 20)")
                    .foregroundStyle(Color.pTextSecondary)

                GlassCard {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Card Title")
                            .font(.pTitle(17))
                            .foregroundStyle(Color.pTextPrimary)
                        Text("보조 텍스트가 여기에 들어갑니다.")
                            .font(.pBody(14))
                            .foregroundStyle(Color.pTextSecondary)
                    }
                    .padding()
                }

                PreviewSectionHeader("Small (cornerRadius: 12)")
                    .foregroundStyle(Color.pTextSecondary)

                GlassCard(cornerRadius: 12) {
                    HStack(spacing: 12) {
                        Image(systemName: "star.fill")
                            .foregroundStyle(Color.pAccentPrimary)
                        Text("작은 카드")
                            .font(.pBodyMedium(15))
                            .foregroundStyle(Color.pTextPrimary)
                        Spacer()
                        Text("→")
                            .foregroundStyle(Color.pTextTertiary)
                    }
                    .padding()
                }

                PreviewSectionHeader("glassCard() Modifier")
                    .foregroundStyle(Color.pTextSecondary)

                Text("View Modifier 방식")
                    .font(.pBody(15))
                    .foregroundStyle(Color.pTextPrimary)
                    .padding()
                    .glassCard()
            }
            .padding()
        }
    }
}

#Preview("Toast") {
    ToastPreviewWrapper()
}

// MARK: - Preview Helpers

private struct ToastPreviewWrapper: View {
    @State private var showSuccess = false
    @State private var showWarning = false
    @State private var showError   = false
    @State private var showInfo    = false

    var body: some View {
        ZStack {
            PGradientBackground()

            VStack(spacing: 16) {
                PreviewSectionHeader("Toast Types")
                    .foregroundStyle(Color.pTextSecondary)

                Button("Success Toast") { showSuccess = true }
                    .buttonStyle(PreviewButtonStyle(color: .pSuccess))

                Button("Warning Toast") { showWarning = true }
                    .buttonStyle(PreviewButtonStyle(color: .pWarning))

                Button("Error Toast") { showError = true }
                    .buttonStyle(PreviewButtonStyle(color: .pDestructive))

                Button("Info Toast") { showInfo = true }
                    .buttonStyle(PreviewButtonStyle(color: .pAccentPrimary))
            }
            .padding()
        }
        .toast(isPresented: $showSuccess, message: "저장됐습니다!", type: .success)
        .toast(isPresented: $showWarning, message: "주의가 필요합니다", type: .warning)
        .toast(isPresented: $showError,   message: "오류가 발생했습니다", type: .error)
        .toast(isPresented: $showInfo,    message: "알림 메시지입니다", type: .info)
    }
}

// MARK: - Theme Switcher Preview

#Preview("Themes") {
    ThemeSwitcherPreview()
}

private struct ThemeSwitcherPreview: View {
    @State private var selectedTheme: PTheme = .winter
    @State private var selectedOption: String? = nil
    @State private var searchText = ""

    var body: some View {
        ZStack {
            PGradientBackground()

            VStack(spacing: 0) {
                // 테마 피커
                HStack(spacing: 8) {
                    ForEach(PTheme.allCases) { theme in
                        Button {
                            withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                                selectedTheme = theme
                            }
                        } label: {
                            VStack(spacing: 4) {
                                Image(systemName: theme.icon)
                                    .font(.system(size: 18))
                                Text(theme.displayName)
                                    .font(.pCaption(11))
                            }
                            .foregroundStyle(selectedTheme == theme ? Color.white : Color.pTextTertiary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(selectedTheme == theme ? Color.white.opacity(0.15) : Color.clear)
                            )
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 20)
                .padding(.bottom, 24)

                ScrollView {
                    VStack(spacing: 20) {
                        // 액센트 그라디언트
                        PAccentGradient()
                            .frame(height: 56)
                            .clipShape(RoundedRectangle(cornerRadius: 14))

                        // 텍스트 필드
                        PTextField(placeholder: "검색어 입력", text: $searchText, leadingIcon: "magnifyingglass", trailingIcon: "xmark.circle.fill")

                        // 드롭다운
                        PDropdownButton(placeholder: "카테고리 선택", options: ["전체", "음악", "스포츠", "기술"], selectedOption: $selectedOption)

                        // 버튼들
                        HStack(spacing: 10) {
                            CommonButton(title: "Filled", style: .filled, action: {})
                            CommonButton(title: "Outlined", style: .outlined, action: {})
                            CommonButton(title: "Ghost", style: .ghost, action: {})
                        }

                        // GlassCard
                        GlassCard {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Card Title")
                                    .font(.pTitle(17)).foregroundStyle(Color.pTextPrimary)
                                Text("테마에 따라 액센트 색상이 바뀝니다.")
                                    .font(.pBody(14)).foregroundStyle(Color.pTextSecondary)
                            }
                            .padding()
                        }

                        // Bottom 버튼
                        BottomPlacedButton(title: "다음으로") {}
                        BottomPlacedButton(title: "취소", isSecondary: true) {}
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 32)
                }
            }
        }
        .pTheme(selectedTheme)
    }
}

// MARK: - All Components Overview

#Preview("All Components") {
    AllComponentsPreviewWrapper()
}

private struct AllComponentsPreviewWrapper: View {
    // Text input
    @State private var searchText = ""
    @State private var passwordText = ""
    @State private var formText = ""

    // Selection
    @State private var selectedOption: String? = nil
    @State private var checkboxState: PCheckboxState = .unchecked
    @State private var toggleOn = false
    @State private var segmentIndex = 0
    @State private var chipSelected = false
    @State private var currentPage = 1

    // Modals & overlays
    @State private var showModal = false
    @State private var showBottomSheet = false
    @State private var showActionSheet = false
    @State private var showLoading = false

    // Progress
    @State private var progress: CGFloat = 0.65

    var body: some View {
        ZStack {
            PGradientBackground()

            ScrollView {
                VStack(alignment: .leading, spacing: 28) {

                    // ── Buttons ──────────────────────────────
                    PreviewSectionHeader("CommonButton")
                    VStack(spacing: 10) {
                        HStack(spacing: 8) {
                            CommonButton(title: "Filled", style: .filled, action: {})
                            CommonButton(title: "Outlined", style: .outlined, action: {})
                            CommonButton(title: "Ghost", style: .ghost, action: {})
                        }
                        HStack(spacing: 8) {
                            CommonButton(title: "Small", style: .filled, size: .small, action: {})
                            CommonButton(title: "Small", style: .outlined, size: .small, action: {})
                        }
                    }

                    PreviewSectionHeader("DangerButton")
                    HStack(spacing: 10) {
                        DangerButton(title: "회원 탈퇴", style: .outlined, action: {})
                        DangerButton(title: "삭제", style: .filled, action: {})
                    }

                    PreviewSectionHeader("BottomPlacedButton")
                    VStack(spacing: 8) {
                        BottomPlacedButton(title: "다음으로") {}
                        BottomPlacedButton(title: "취소", isSecondary: true) {}
                        BottomPlacedButton(title: "로딩 중...", isLoading: true) {}
                    }

                    PDivider()

                    // ── Text Input ──────────────────────────
                    PreviewSectionHeader("PTextField")
                    PTextField(placeholder: "검색어 입력", text: $searchText,
                               leadingIcon: "magnifyingglass", trailingIcon: "xmark.circle.fill")

                    PreviewSectionHeader("PSecureField")
                    PSecureField(placeholder: "비밀번호 입력", text: $passwordText,
                                 leadingIcon: "lock")

                    PreviewSectionHeader("PFormField")
                    PFormField(label: "이메일", state: .error, message: "올바른 이메일을 입력하세요") {
                        PTextField(placeholder: "email@example.com", text: $formText)
                    }

                    PDivider()

                    // ── Selection Controls ───────────────────
                    PreviewSectionHeader("PCheckbox")
                    PCheckbox("약관에 동의합니다", state: $checkboxState)

                    PreviewSectionHeader("PToggle")
                    PToggle("다크 모드", isOn: $toggleOn, icon: "moon.fill")

                    PreviewSectionHeader("PSegmentedControl")
                    PSegmentedControl(options: ["전체", "인기", "최신", "추천"], selected: $segmentIndex)

                    PreviewSectionHeader("PDropdownButton")
                    PDropdownButton(
                        placeholder: "카테고리 선택",
                        options: ["전체", "음악", "스포츠", "기술"],
                        selectedOption: $selectedOption
                    )

                    PreviewSectionHeader("PChip")
                    HStack(spacing: 8) {
                        PChip("토글", icon: "star", isSelected: $chipSelected)
                        PChip("삭제 가능", icon: "tag", onRemove: {})
                        PChip("라벨", icon: "info.circle")
                    }

                    PDivider()

                    // ── Navigation ──────────────────────────
                    PreviewSectionHeader("PNavigationBar")
                    PNavigationBar(title: "설정", onBack: {}) {
                        Image(systemName: "gearshape")
                            .foregroundStyle(Color.pTextSecondary)
                    }

                    PreviewSectionHeader("PTabBar")
                    PTabBar(
                        items: [
                            PTabItem(icon: "house", title: "홈"),
                            PTabItem(icon: "magnifyingglass", title: "탐색"),
                            PTabItem(icon: "person", title: "프로필")
                        ],
                        selected: $segmentIndex
                    )

                    PreviewSectionHeader("PPageIndicator")
                    PPageIndicator(total: 5, current: $currentPage, isInteractive: true)

                    PDivider()

                    // ── Layout ──────────────────────────────
                    PreviewSectionHeader("GlassCard")
                    GlassCard {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Card Title")
                                .font(.pTitle(17)).foregroundStyle(Color.pTextPrimary)
                            Text("글래스 모피즘 카드 컴포넌트입니다.")
                                .font(.pBody(14)).foregroundStyle(Color.pTextSecondary)
                        }
                        .padding()
                    }

                    PreviewSectionHeader("PSectionHeader")
                    PSectionHeader("인기 항목", actionTitle: "더보기", action: {})

                    PreviewSectionHeader("PListRow")
                    VStack(spacing: 0) {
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

                    PreviewSectionHeader("PDivider (with label)")
                    PDivider(label: "또는")

                    PDivider()

                    // ── Data Display ────────────────────────
                    PreviewSectionHeader("PAvatar")
                    HStack(spacing: 12) {
                        PAvatar(content: .initials("NH"), size: .sm)
                        PAvatar(content: .initials("AB", background: .pAccentPrimary), size: .md)
                        PAvatar(content: .icon("person.fill"), size: .lg, showBorder: true)
                        PAvatar(content: .initials("XL"), size: .xl)
                    }

                    PreviewSectionHeader("PBadge")
                    HStack(spacing: 16) {
                        Image(systemName: "bell.fill")
                            .font(.title2)
                            .foregroundStyle(Color.pTextPrimary)
                            .pBadge(count: 5)
                        Image(systemName: "envelope.fill")
                            .font(.title2)
                            .foregroundStyle(Color.pTextPrimary)
                            .pBadgeDot()
                        PBadge(style: .label("NEW"), color: .pSuccess)
                        PBadge(style: .count(99))
                    }

                    PDivider()

                    // ── Feedback ─────────────────────────────
                    PreviewSectionHeader("PBanner")
                    VStack(spacing: 8) {
                        PBanner(type: .success, message: "저장 완료!", isDismissible: false)
                        PBanner(type: .warning, title: "주의", message: "저장 공간이 부족합니다")
                        PBanner(type: .error, message: "네트워크 오류가 발생했습니다")
                        PBanner(type: .info, message: "새 버전이 있습니다")
                    }

                    PreviewSectionHeader("PProgressBar")
                    VStack(spacing: 12) {
                        PProgressBar(progress: progress, showLabel: true)
                        PProgressBar(isIndeterminate: true)
                    }

                    PreviewSectionHeader("PProgressRing")
                    HStack(spacing: 20) {
                        PProgressRing(progress: progress, size: 50, showLabel: true)
                        PProgressRing(progress: 0.3, size: 50, showLabel: true, labelText: "30%")
                        PProgressRing(progress: 1.0, size: 50, showLabel: true)
                    }

                    PreviewSectionHeader("PSkeletonLoader")
                    VStack(spacing: 12) {
                        PSkeletonLoader(preset: .listRow)
                        PSkeletonLoader(preset: .card)
                    }

                    PDivider()

                    // ── Empty State ──────────────────────────
                    PreviewSectionHeader("EmptyStateView")
                    EmptyStateView(
                        icon: "magnifyingglass",
                        title: "검색 결과가 없습니다",
                        description: "다른 검색어로 시도해 보세요.",
                        actionTitle: "다시 검색",
                        action: {}
                    )

                    PDivider()

                    // ── Modals & Overlays ────────────────────
                    PreviewSectionHeader("Modals & Overlays")
                    VStack(spacing: 10) {
                        Button("ActionCheckModal 열기") { showModal = true }
                            .buttonStyle(PreviewButtonStyle(color: .pAccentPrimary))
                        Button("BottomSheet 열기") { showBottomSheet = true }
                            .buttonStyle(PreviewButtonStyle(color: .pAccentSecondary))
                        Button("ActionSheet 열기") { showActionSheet = true }
                            .buttonStyle(PreviewButtonStyle(color: .pWarning))
                        Button("Loading Overlay 토글") { showLoading = true
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2) { showLoading = false }
                        }
                            .buttonStyle(PreviewButtonStyle(color: .pSuccess))
                    }

                    Spacer().frame(height: 60)
                }
                .padding()
            }
        }
        .actionCheckModal(isPresented: $showModal, title: "정말 삭제하시겠습니까?", onConfirm: {})
        .pBottomSheet(isPresented: $showBottomSheet) {
            VStack(alignment: .leading, spacing: 16) {
                Text("Bottom Sheet")
                    .font(.pTitle(20)).foregroundStyle(Color.pTextPrimary)
                Text("여기에 콘텐츠가 들어갑니다.\n스와이프로 닫을 수 있습니다.")
                    .font(.pBody(15)).foregroundStyle(Color.pTextSecondary)
                CommonButton(title: "확인", style: .filled) { showBottomSheet = false }
            }
            .padding()
        }
        .pActionSheet(isPresented: $showActionSheet, title: "작업 선택", items: [
            PActionSheetItem(title: "편집", icon: "pencil") {},
            PActionSheetItem(title: "공유", icon: "square.and.arrow.up") {},
            PActionSheetItem(title: "삭제", icon: "trash", role: .destructive) {},
        ])
        .pLoadingOverlay(isLoading: $showLoading, message: "처리 중...")
    }
}

// MARK: - Private Helpers

private struct ColorSwatch: View {
    let color: Color
    let label: String
    var dark: Bool = false

    var body: some View {
        VStack(spacing: 6) {
            RoundedRectangle(cornerRadius: 10)
                .fill(dark ? Color(white: 0.2) : Color(white: 0.9))
                .overlay(RoundedRectangle(cornerRadius: 10).fill(color))
                .frame(height: 60)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .strokeBorder(Color.white.opacity(0.2), lineWidth: 0.5)
                )
            Text(label)
                .font(.system(size: 10))
                .foregroundStyle(Color(white: 0.8))
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity)
    }
}

private struct TypographySample: View {
    let label: String
    let text: String
    let font: Font

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label)
                .font(.system(size: 10))
                .foregroundStyle(Color.pTextTertiary)
            Text(text)
                .font(font)
                .foregroundStyle(Color.pTextPrimary)
            Divider().background(Color.pGlassBorder)
        }
    }
}

private struct PreviewSectionHeader: View {
    let title: String
    init(_ title: String) { self.title = title }

    var body: some View {
        Text(title)
            .font(.pCaption(12))
            .foregroundStyle(Color.pTextTertiary)
            .textCase(.uppercase)
    }
}

private struct PreviewButtonStyle: ButtonStyle {
    let color: Color

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.pBodyMedium(15))
            .foregroundStyle(Color.pTextPrimary)
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
            .background(
                Capsule().fill(color.opacity(configuration.isPressed ? 0.5 : 0.25))
                    .overlay(Capsule().strokeBorder(color.opacity(0.5), lineWidth: 0.5))
            )
    }
}
