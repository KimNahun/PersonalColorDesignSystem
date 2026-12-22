import SwiftUI
import PersonalColorDesignSystem

@main
struct PaletSampleApp: App {
    var body: some Scene {
        WindowGroup {
            if let target = UserDefaults.standard.string(forKey: "SCREENSHOT_TARGET") {
                ScreenshotHarness(target: target)
            } else {
                SampleAppView()
            }
        }
    }
}
