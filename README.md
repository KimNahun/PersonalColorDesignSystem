# PersonalColorDesignSystem

퍼스널 컬러(봄·여름·가을·겨울)에서 출발한 개인 iOS 디자인 시스템 Swift Package.
색상 팔레트와 컴포넌트 30종을 직접 디자인하고 만들었다.

- SwiftUI + UIKit 동시 지원
- 다크 배경 고정, 채도를 낮춘 눈이 편한 파스텔 액센트, 글래스 모피즘 카드
- `.pTheme(.spring)` 한 줄로 앱 전체 색상 교체

<table>
  <tr>
    <td align="center"><img src="Docs/Screenshots/app-theme-picker.png" width="260"><br><sub>샘플 앱: 테마 선택</sub></td>
    <td align="center"><img src="Docs/Screenshots/themes.png" width="400"><br><sub>4계절 테마별 버튼</sub></td>
  </tr>
</table>

> 모든 이미지는 이 레포의 샘플 앱(`Palet`)을 시뮬레이터에서 실제로 실행해 찍은 화면이다. 다시 찍는 법은 [스크린샷 다시 만들기](#스크린샷-다시-만들기).

---

## 목차

- [설치](#설치)
- [테마](#테마)
- [색상 토큰](#색상-토큰)
- [Typography](#typography)
- [Gradients](#gradients)
- [Foundation 토큰](#foundation-토큰)
- [컴포넌트](#컴포넌트)
- [UIKit](#uikit)
- [Haptics](#haptics)
- [구조](#구조)
- [스크린샷 다시 만들기](#스크린샷-다시-만들기)

---

## 설치

Xcode → File → Add Package Dependencies

```
https://github.com/KimNahun/PersonalColorDesignSystem
```

```swift
import PersonalColorDesignSystem
```

iOS 17 이상.

---

## 테마

계절마다 액센트 2색, 액센트 위 글자색(`onAccent`), 시트·모달 면(`surface`), 배경 그라디언트 3색이 바뀐다. 유리·텍스트·상태 색은 모든 테마 공통. 테마별 버튼 모습은 맨 위 이미지 참고.

| 테마 | Accent Primary | Accent Secondary | On Accent | Surface | Background (Top · Mid · Bottom) |
|------|----------------|------------------|-----------|---------|---------------------------------|
| 🌸 봄 `.spring`<br><sub>코럴 · 피치</sub> | <img src="Docs/Swatches/spring-accent-primary.png" width="16"> `#E3A08F` | <img src="Docs/Swatches/spring-accent-secondary.png" width="16"> `#E9BE9C` | <img src="Docs/Swatches/spring-on-accent.png" width="16"> `#2A1A15` | <img src="Docs/Swatches/spring-surface.png" width="16"> `#2A2220` | <img src="Docs/Swatches/spring-bg-top.png" width="16"> <img src="Docs/Swatches/spring-bg-mid.png" width="16"> <img src="Docs/Swatches/spring-bg-bottom.png" width="16"> `#1C1715` `#241D1A` `#1E1917` |
| ☀️ 여름 `.summer`<br><sub>모브 · 더스티 블루</sub> | <img src="Docs/Swatches/summer-accent-primary.png" width="16"> `#B7A6CC` | <img src="Docs/Swatches/summer-accent-secondary.png" width="16"> `#A3B7D4` | <img src="Docs/Swatches/summer-on-accent.png" width="16"> `#211B2B` | <img src="Docs/Swatches/summer-surface.png" width="16"> `#27252F` | <img src="Docs/Swatches/summer-bg-top.png" width="16"> <img src="Docs/Swatches/summer-bg-mid.png" width="16"> <img src="Docs/Swatches/summer-bg-bottom.png" width="16"> `#18171E` `#1F1D28` `#1A1921` |
| 🍂 가을 `.autumn`<br><sub>머스터드 · 올리브</sub> | <img src="Docs/Swatches/autumn-accent-primary.png" width="16"> `#D2B470` | <img src="Docs/Swatches/autumn-accent-secondary.png" width="16"> `#AEB47F` | <img src="Docs/Swatches/autumn-on-accent.png" width="16"> `#2A2210` | <img src="Docs/Swatches/autumn-surface.png" width="16"> `#29271F` | <img src="Docs/Swatches/autumn-bg-top.png" width="16"> <img src="Docs/Swatches/autumn-bg-mid.png" width="16"> <img src="Docs/Swatches/autumn-bg-bottom.png" width="16"> `#1A1913` `#211F17` `#1B1A14` |
| ❄️ 겨울 `.winter` (기본)<br><sub>아이시 블루 · 민트</sub> | <img src="Docs/Swatches/winter-accent-primary.png" width="16"> `#9CBEDB` | <img src="Docs/Swatches/winter-accent-secondary.png" width="16"> `#9ED3C5` | <img src="Docs/Swatches/winter-on-accent.png" width="16"> `#13212E` | <img src="Docs/Swatches/winter-surface.png" width="16"> `#212A34` | <img src="Docs/Swatches/winter-bg-top.png" width="16"> <img src="Docs/Swatches/winter-bg-mid.png" width="16"> <img src="Docs/Swatches/winter-bg-bottom.png" width="16"> `#141A21` `#19222C` `#161D25` |

### 눈이 편하도록 정한 규칙

- 액센트는 채도를 낮춘 파스텔. 형광 느낌의 원색(예전 `#33B8FF`, `#FAB814`)은 쓰지 않는다.
- 채워진 버튼·칩·체크박스 위 글자는 흰색이 아니라 어두운 `onAccent`. 대비가 7.4~8.4:1로, 예전 흰 글자(1.8~2.8:1)보다 훨씬 읽기 쉽다.
- 큰 버튼은 두 색 그라디언트 대신 단색으로 채운다.
- 글자는 순백 대신 오프화이트(`#ECEEF1`), 배경은 채도를 낮춘 짙은 회청색 계열.
- 대비 수치는 `python3 Scripts/swatches.py`가 다시 계산해 출력한다.

```swift
// 앱 전체에 테마 적용 (지정하지 않으면 겨울)
ContentView()
    .pTheme(.spring)

// 내 뷰에서 현재 테마 색 쓰기
@Environment(\.pThemeColors) var theme

Text("Hello")
    .foregroundStyle(theme.accentPrimary)

// 액센트로 채운 면 위에는 onAccent
Text("확인")
    .foregroundStyle(theme.onAccent)
    .background(theme.accentPrimary)
```

컴포넌트는 모두 `pThemeColors` 환경값을 따르므로 테마를 바꾸면 버튼·칩·탭바·시트 색이 같이 바뀐다.

---

## 색상 토큰

정적 토큰은 `p` 접두사로 충돌을 막는다. 액센트·배경·surface·onAccent 정적 토큰(`pAccentPrimary` 등)은 여름 테마 값이고, 테마를 따라 바뀌지 않는다. 테마를 따라야 하면 위의 `theme.accentPrimary`를 쓴다.

| | 토큰 | 값 | 용도 |
|---|------|----|------|
| <img src="Docs/Swatches/summer-accent-primary.png" width="16"> | `pAccentPrimary` | `#B7A6CC` | Mauve |
| <img src="Docs/Swatches/summer-accent-secondary.png" width="16"> | `pAccentSecondary` | `#A3B7D4` | Dusty blue |
| <img src="Docs/Swatches/summer-on-accent.png" width="16"> | `pOnAccent` | `#211B2B` | 액센트로 채운 면 위 글자 |
| <img src="Docs/Swatches/summer-bg-top.png" width="16"> | `pBackgroundTop / Mid / Bottom` | `#18171E` `#1F1D28` `#1A1921` | 배경 그라디언트 |
| <img src="Docs/Swatches/summer-surface.png" width="16"> | `pSurface` | `#27252F` | 시트·모달 면 |
| <img src="Docs/Swatches/glass-fill.png" width="16"> | `pGlassFill` | white 6% | 글래스 카드 채움 |
| <img src="Docs/Swatches/glass-border.png" width="16"> | `pGlassBorder` | white 10% | 글래스 카드 테두리 |
| <img src="Docs/Swatches/glass-selected.png" width="16"> | `pGlassSelected` | white 11% | 선택된 글래스 |
| <img src="Docs/Swatches/text-primary.png" width="16"> | `pTextPrimary` | `#ECEEF1` | 본문 |
| <img src="Docs/Swatches/text-secondary.png" width="16"> | `pTextSecondary` | `#ECEEF1` 68% | 보조 텍스트 |
| <img src="Docs/Swatches/text-tertiary.png" width="16"> | `pTextTertiary` | `#ECEEF1` 48% | 캡션·비활성 |
| <img src="Docs/Swatches/success.png" width="16"> | `pSuccess` | `#93C4A8` | 성공 (sage) |
| <img src="Docs/Swatches/warning.png" width="16"> | `pWarning` | `#DDB97E` | 경고 (sand) |
| <img src="Docs/Swatches/destructive.png" width="16"> | `pDestructive` | `#DE8F8F` | 삭제·오류 (dusty rose) |
| <img src="Docs/Swatches/toast-bg.png" width="16"> | `pToastBackground` | `#23262C` 96% | Toast 배경 |
| <img src="Docs/Swatches/tabbar-bg.png" width="16"> | `pTabBarBackground` | `#14171C` | 탭바 배경 |
| <img src="Docs/Swatches/shadow.png" width="16"> | `pShadow` | black 35% | 카드 그림자 |

```swift
// SwiftUI
Text("Hello")
    .foregroundStyle(Color.pTextPrimary)

Rectangle()
    .fill(Color.pAccentPrimary)

// UIKit
label.textColor = .pTextPrimary
view.backgroundColor = .pAccentPrimary
```

<details>
<summary>시뮬레이터 화면으로 보기</summary>
<br>
<img src="Docs/Screenshots/colors.png" width="400">
</details>

---

## Typography

<img src="Docs/Screenshots/typography.png" width="400">

```swift
Text("12:30").font(.pDisplay(64))
Text("알람").font(.pTitle(20))
Text("강조").font(.pBodyMedium(16))
Text("매일 반복").font(.pBody(14))
Text("캡션").font(.pCaption(12))

// UIKit도 같은 이름
label.font = .pDisplay(64)
label.font = .pBodyMedium(16)
```

---

## Gradients

<table>
  <tr>
    <td><img src="Docs/Screenshots/gradient-bg.png" width="400"></td>
    <td><img src="Docs/Screenshots/gradient-accent-h.png" width="400"></td>
  </tr>
  <tr>
    <td><img src="Docs/Screenshots/gradient-accent-v.png" width="400"></td>
    <td><img src="Docs/Screenshots/gradient-text.png" width="400"></td>
  </tr>
</table>

```swift
// 화면 배경 전체
ContentView()
    .pGradientBackground()

// 배경 뷰 단독
PGradientBackground()

// 액센트 그라디언트 (테마를 따름)
PAccentGradient(direction: .horizontal)
    .frame(height: 2)

// 그라디언트 글자
PAccentGradient()
    .mask(Text("Personal Color").font(.pDisplay(40)))
```

---

## Foundation 토큰

매직 넘버 대신 쓰는 간격·모서리·테두리·그림자·애니메이션 상수.

| 종류 | 토큰 |
|------|------|
| `PSpacing` | `xxs 2` · `xs 4` · `sm 8` · `md 12` · `lg 16` · `xl 20` · `xxl 24` · `xxxl 32` · `huge 48` · `giant 64` |
| `PRadius` | `xs 4` · `sm 8` · `md 12` · `lg 16` · `xl 20` · `xxl 24` · `full 999` |
| `PBorder` | `hairline 0.5` · `thin 1` · `thick 2` |
| 그림자 | `.pShadowLow()` · `.pShadowMid()` · `.pShadowHigh()` |
| `PAnimation` | `spring` · `springFast` · `springSlow` · `easeOut` · `easeOutFast` · `easeOutSlow` |
| `PDuration` | `fast 0.2` · `normal 0.3` · `slow 0.5` · `toastDefault 2.5` |

```swift
Text("카드")
    .padding(PSpacing.lg)
    .background(RoundedRectangle(cornerRadius: PRadius.md).stroke(lineWidth: PBorder.thin))
    .pShadowMid()
    .animation(PAnimation.spring, value: isOn)
```

---

## 컴포넌트

### 버튼

<table>
  <tr>
    <td><img src="Docs/Screenshots/buttons-common.png" width="400"></td>
    <td><img src="Docs/Screenshots/buttons-common-small.png" width="400"></td>
  </tr>
  <tr>
    <td><img src="Docs/Screenshots/buttons-danger.png" width="400"></td>
    <td><img src="Docs/Screenshots/buttons-bottom.png" width="400"></td>
  </tr>
</table>

```swift
CommonButton(title: "Filled", style: .filled) { }        // .filled · .outlined · .ghost
CommonButton(title: "Small", style: .outlined, size: .small) { }
DangerButton(title: "삭제", style: .filled) { }
BottomPlacedButton(title: "다음으로") { }
BottomPlacedButton(title: "취소", isSecondary: true) { }
BottomPlacedButton(title: "저장 중", isLoading: true) { }
```

### 텍스트 입력

<table>
  <tr>
    <td><img src="Docs/Screenshots/textfield.png" width="400"></td>
    <td><img src="Docs/Screenshots/securefield.png" width="400"></td>
  </tr>
  <tr>
    <td colspan="2"><img src="Docs/Screenshots/formfield.png" width="400"></td>
  </tr>
</table>

```swift
PTextField(placeholder: "검색어 입력", text: $text,
           leadingIcon: "magnifyingglass", trailingIcon: "xmark.circle.fill")

PSecureField(placeholder: "비밀번호 입력", text: $password, leadingIcon: "lock")

// 라벨 + 입력 + 오류 메시지 (.normal · .error · .success)
PFormField(label: "이메일", state: .error, message: "올바른 이메일을 입력하세요") {
    PTextField(placeholder: "email@example.com", text: $email)
}
```

### 선택

<table>
  <tr>
    <td><img src="Docs/Screenshots/checkbox.png" width="400"></td>
    <td><img src="Docs/Screenshots/toggle.png" width="400"></td>
  </tr>
  <tr>
    <td><img src="Docs/Screenshots/segmented.png" width="400"></td>
    <td><img src="Docs/Screenshots/dropdown.png" width="400"></td>
  </tr>
  <tr>
    <td colspan="2"><img src="Docs/Screenshots/chip.png" width="400"></td>
  </tr>
</table>

```swift
PCheckbox("약관에 동의합니다", state: $agree)     // .checked · .unchecked · .indeterminate
PToggle("다크 모드", isOn: $isDark, icon: "moon.fill")
PSegmentedControl(options: ["전체", "인기", "최신", "추천"], selected: $index)
PDropdownButton(placeholder: "카테고리 선택",
                options: ["전체", "음악", "스포츠", "기술"],
                selectedOption: $category)

PChip("선택됨", icon: "star.fill", isSelected: $isOn)   // 토글형
PChip("삭제 가능", icon: "tag", onRemove: { })          // 삭제형
PChip("라벨", icon: "info.circle")                      // 표시형
```

### 내비게이션

<table>
  <tr>
    <td><img src="Docs/Screenshots/navbar.png" width="400"></td>
    <td><img src="Docs/Screenshots/tabbar.png" width="400"></td>
  </tr>
  <tr>
    <td colspan="2"><img src="Docs/Screenshots/pageindicator.png" width="400"></td>
  </tr>
</table>

```swift
PNavigationBar(title: "설정", onBack: { }) {
    Image(systemName: "gearshape")
}

PTabBar(items: [
    PTabItem(icon: "house", title: "홈"),
    PTabItem(icon: "magnifyingglass", title: "탐색"),
    PTabItem(icon: "person", title: "프로필")
], selected: $tab)

PPageIndicator(total: 5, current: $page, isInteractive: true)
```

### 레이아웃

<table>
  <tr>
    <td><img src="Docs/Screenshots/glasscard.png" width="400"></td>
    <td><img src="Docs/Screenshots/listrow.png" width="400"></td>
  </tr>
  <tr>
    <td><img src="Docs/Screenshots/sectionheader.png" width="400"></td>
    <td><img src="Docs/Screenshots/divider.png" width="400"></td>
  </tr>
</table>

```swift
// 글래스 카드: 컨테이너 또는 modifier
GlassCard {
    Text("Card Title").padding()
}
VStack { ... }
    .glassCard(cornerRadius: 16)

PSectionHeader("인기 항목", actionTitle: "더보기") { }
PListRow(icon: "bell.fill", iconColor: .pAccentPrimary,
         title: "알림 설정", subtitle: "푸시 알림을 관리합니다", showChevron: true)
PDivider(label: "또는")
```

### 데이터 표시

<table>
  <tr>
    <td><img src="Docs/Screenshots/avatar.png" width="400"></td>
    <td><img src="Docs/Screenshots/badge.png" width="400"></td>
  </tr>
</table>

```swift
PAvatar(content: .initials("NH"), size: .md)                       // .sm · .md · .lg · .xl
PAvatar(content: .icon("person.fill"), size: .lg, showBorder: true)

Image(systemName: "bell.fill").pBadge(count: 5)
Image(systemName: "envelope.fill").pBadgeDot()
PBadge(style: .label("NEW"), color: .pSuccess)
```

### 피드백

<table>
  <tr>
    <td><img src="Docs/Screenshots/banner.png" width="400"></td>
    <td><img src="Docs/Screenshots/toast.png" width="400"></td>
  </tr>
  <tr>
    <td><img src="Docs/Screenshots/progressbar.png" width="400"></td>
    <td><img src="Docs/Screenshots/progressring.png" width="400"></td>
  </tr>
  <tr>
    <td><img src="Docs/Screenshots/skeleton.png" width="400"></td>
    <td><img src="Docs/Screenshots/emptystate.png" width="400"></td>
  </tr>
</table>

```swift
PBanner(type: .warning, title: "주의", message: "저장 공간이 부족합니다")  // .success · .warning · .error · .info

PProgressBar(progress: 0.65, showLabel: true)
PProgressBar(isIndeterminate: true)
PProgressRing(progress: 0.65, size: 64, showLabel: true)

PSkeletonLoader(preset: .listRow)   // .listRow · .card · .text(lines:)

EmptyStateView(icon: "magnifyingglass",
               title: "검색 결과가 없습니다",
               description: "다른 검색어로 시도해 보세요.",
               actionTitle: "다시 검색") { }
```

Toast

```swift
Button("저장") { showToast = true }
    .toast(isPresented: $showToast, message: "저장됐습니다", type: .success)

// 커스텀 아이콘
.toast(isPresented: $show, message: "알람 삭제됨", icon: "trash.fill", type: .error)

// 지속 시간 조정
.toast(isPresented: $show, message: "복사됨", type: .success, duration: 1.5)
```

| type | 아이콘 | 색상 |
|------|--------|------|
| `.success` | checkmark.circle.fill | pSuccess |
| `.warning` | exclamationmark.triangle.fill | pWarning |
| `.error` | xmark.circle.fill | pDestructive |
| `.info` | info.circle.fill | pAccentPrimary |

### 오버레이

<table>
  <tr>
    <td align="center"><img src="Docs/Screenshots/modal.png" width="190"><br><sub>ActionCheckModal</sub></td>
    <td align="center"><img src="Docs/Screenshots/bottomsheet.png" width="190"><br><sub>PBottomSheet</sub></td>
    <td align="center"><img src="Docs/Screenshots/actionsheet.png" width="190"><br><sub>PActionSheet</sub></td>
    <td align="center"><img src="Docs/Screenshots/loadingoverlay.png" width="190"><br><sub>PLoadingOverlay</sub></td>
  </tr>
</table>

```swift
someView
    .actionCheckModal(isPresented: $showModal, title: "정말 삭제하시겠습니까?", onConfirm: { })
    .pBottomSheet(isPresented: $showSheet) {
        Text("내용")
    }
    .pActionSheet(isPresented: $showActions, title: "작업 선택", items: [
        PActionSheetItem(title: "편집", icon: "pencil") { },
        PActionSheetItem(title: "삭제", icon: "trash", role: .destructive) { },
    ])
    .pLoadingOverlay(isLoading: $loading, message: "처리 중...")
```

---

## UIKit

색상·글꼴·그라디언트·글래스 카드는 UIKit에서도 같은 이름으로 쓴다.

```swift
label.textColor = .pTextPrimary
label.font = .pBodyMedium(16)

// 배경 그라디언트 (viewDidLayoutSubviews에서 호출)
view.applyBackgroundGradient()

// 레이어 직접 사용
let layer = UIColor.pBackgroundGradient(frame: view.bounds)
view.layer.insertSublayer(layer, at: 0)

// 글래스 카드
let card = GlassCardView()
card.cornerRadius = 16
anyView.applyGlassEffect(cornerRadius: 20)
```

---

## Haptics

```swift
HapticManager.impact()
HapticManager.impact(.heavy)
HapticManager.notification(.success)
HapticManager.selection()

// SwiftUI modifier
Button("탭") { }
    .hapticOnTap(.light)
```

---

## 구조

```
Sources/PersonalColorDesignSystem/
├── Colors/          색상 토큰 (UIColor · SwiftUI Color)
├── Typography/      글꼴 토큰
├── Gradients/       배경·액센트 그라디언트
├── Foundation/
│   ├── Theme/       PTheme (봄·여름·가을·겨울)
│   └── Tokens/      Spacing · Radius · Border · Shadow · Animation
├── Components/      컴포넌트 30종 + Haptics
├── SampleApp/       데모 화면 (Home · Explore · Profile · Detail)
└── DesignSystemPreview.swift   전체 컴포넌트 미리보기
App/
├── SampleAppMain.swift         샘플 앱 진입점 (Palet)
└── ScreenshotHarness.swift     README 스크린샷용 화면
Docs/
├── Screenshots/     README 이미지
└── Swatches/        색상 견본
Scripts/
├── screenshots.sh   README 이미지 다시 찍기
└── swatches.py      색상 견본 다시 만들기 + 대비 계산
```

---

## 스크린샷 다시 만들기

컴포넌트를 고친 뒤 아래 한 줄이면 `Docs/Screenshots/`가 새로 찍힌다. 시뮬레이터 창은 뜨지 않는다.

```bash
Scripts/screenshots.sh              # 전부
Scripts/screenshots.sh toast chip   # 일부만
```

샘플 앱을 `-SCREENSHOT_TARGET <이름>`으로 실행하면 `App/ScreenshotHarness.swift`의 그 화면 하나만 뜨고, 스크립트가 배경만 찍은 화면과 비교해 컴포넌트 부분만 잘라 낸다. 새 컴포넌트는 `ScreenshotHarness.swift`에 `case`를 하나 추가하면 자동으로 포함된다. (필요: Xcode, Python `Pillow`·`numpy`)

색을 바꿨으면 `Scripts/swatches.py`의 값도 같이 고치고 `python3 Scripts/swatches.py`로 `Docs/Swatches/`를 다시 만든다.

---

## 사용 중인 프로젝트

- [BetterAlarm](https://github.com/KimNahun/Better-Alarm)

---

## 만든 사람

[@KimNahun](https://github.com/KimNahun): 색상 팔레트, 테마, 컴포넌트 디자인과 구현
