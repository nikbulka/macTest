import SwiftUI

struct NetworkMonitorIcon: View {
    let isOn: Bool

    var body: some View {
        Image(.networkMonitorOn)
            .renderingMode(.template)
            .resizable()
            .scaledToFit()
            .foregroundStyle(isOn ? DesignTokens.Colors.iconTextBrand : DesignTokens.Colors.iconTextError)
            .frame(width: 32, height: 32)
    }
}

#Preview("Network Monitor SVG") {
    Grid(horizontalSpacing: 20, verticalSpacing: 12) {
        GridRow {
            Text("Original SVG")
            Image(.networkMonitorOn)
            Image(.networkMonitorOff)
        }
        GridRow {
            Text("SwiftUI tint")
            NetworkMonitorIcon(isOn: true)
            NetworkMonitorIcon(isOn: false)
        }
    }
    .padding(20)
}
