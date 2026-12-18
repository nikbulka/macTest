import SwiftUI

struct NavigationHeader: View {
    let title: LocalizedStringKey?
    var onBack: (() -> Void)?
    var showsDivider = true
    var hasUnreadNotifications = false
    var isNotificationsSelected = false

    var onNotifications: () -> Void = {}

    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .center, spacing: 8) {
                if let onBack {
                    Button(action: onBack) {
                        Image(.figmaBackChevron)
                            .frame(width: 24, height: 24)
                    }
                    .buttonStyle(.plain)
                    .pointerStyle(.link)
                    .accessibilityLabel("Назад")
                }

                if let title {
                    DesignTokens.Typography.largeTitleEmphasized.apply(to: Text(title))
                        .foregroundStyle(DesignTokens.Colors.iconTextPrimaryDark)
                        .lineLimit(1)
                }

                Spacer()

                Button {
                    onNotifications()
                } label: {
                    NotificationIcon(hasUnreadNotifications: hasUnreadNotifications)
                }
                .buttonStyle(NotificationIconButtonStyle(
                    hasUnreadNotifications: hasUnreadNotifications,
                    isSelected: isNotificationsSelected
                ))
                .pointerStyle(.link)
                .accessibilityLabel("Уведомления")
                .accessibilityValue(hasUnreadNotifications ? Text("Есть новые уведомления") : Text(verbatim: ""))

            }
            .frame(height: 38)
            .padding(.top, 38)
            .padding(.bottom, 7)

            Rectangle()
                .fill(title == nil || isNotificationsSelected || !showsDivider ? Color.clear : DesignTokens.Colors.iconTextTertiaryWhite)
                .frame(height: 1)
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        NavigationHeader(title: "Page name", onBack: {})
        NavigationHeader(title: "Page name")
    }
    .frame(width: 666)
    .background(DesignTokens.Colors.backgroundLightBase)
    .padding(20)
}
