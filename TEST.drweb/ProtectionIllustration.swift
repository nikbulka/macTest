import SwiftUI

struct ProtectionIllustration: View {
    enum State {
        case ok
        case warning
    }

    let state: State

    var body: some View {
        Image(state == .ok ? .protectionOK : .protectionWarning)
            .resizable()
            .scaledToFit()
            .frame(width: 287, height: 160)
            .accessibilityHidden(true)
    }
}
