import SwiftUI

struct NotificationIcon: View {
    var hasUnreadNotifications = false
    var isPressed = false

    private var symbol: String {
        switch (hasUnreadNotifications, isPressed) {
        case (false, false): "bell"
        case (true, false): "bell.badge"
        case (false, true): "bell.fill"
        case (true, true): "bell.badge.fill"
        }
    }

    var body: some View {
        Image(systemName: symbol)
            .symbolRenderingMode(.monochrome)
            .font(DesignTokens.Typography.title2Regular.font)
            .foregroundStyle(DesignTokens.Colors.iconTextSecondaryHintDark)
            .frame(width: 24, height: 24)
            .accessibilityHidden(true)
    }
}

struct NotificationIconButtonStyle: ButtonStyle {
    let hasUnreadNotifications: Bool
    var isSelected = false

    func makeBody(configuration: Configuration) -> some View {
        NotificationIcon(
            hasUnreadNotifications: hasUnreadNotifications,
            isPressed: configuration.isPressed || isSelected
        )
        .frame(width: 28, height: 28)
        .background(isSelected ? DesignTokens.Colors.neutral80 : Color.clear, in: RoundedRectangle(cornerRadius: 4))
        .contentShape(Rectangle())
    }
}

#Preview {
    VStack(spacing: 8) {
        NotificationIcon()
        NotificationIcon(hasUnreadNotifications: true)
        NotificationIcon(isPressed: true)
        NotificationIcon(hasUnreadNotifications: true, isPressed: true)
    }
    .padding(20)
}
