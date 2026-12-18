import SwiftUI

@main
struct TEST_drwebApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .frame(width: 970, height: 600)
                .focusEffectDisabled()
        }
        .windowStyle(.hiddenTitleBar)
        .windowResizability(.contentSize)
    }
}
