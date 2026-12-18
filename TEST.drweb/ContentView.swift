import SwiftUI

struct ContentView: View {
    @State private var selection: SidebarDestination
    @State private var protectionSettings = ProtectionComponents.Settings()
    @State private var showsNotifications: Bool
    @State private var hasLicenseNotification: Bool
    @State private var showsHelp = false

    init(selection: SidebarDestination = .protection, showsNotifications: Bool = false, hasLicenseNotification: Bool = true) {
        _selection = State(initialValue: selection)
        _showsNotifications = State(initialValue: showsNotifications)
        _hasLicenseNotification = State(initialValue: hasLicenseNotification)
    }

    var body: some View {
        HStack(spacing: 0) {
            SideMenu(
                selection: Binding(
                    get: { selection },
                    set: {
                        selection = $0
                        showsNotifications = false
                    }
                ),
                showsSelection: !showsNotifications
            )

            VStack(spacing: 0) {
                header
                if showsNotifications {
                    if hasLicenseNotification {
                        notifications
                    } else {
                        emptyNotifications
                    }
                } else if selection == .protection {
                    ProtectionHome(
                        disabledComponents: protectionSettings.disabledComponents,
                        openComponents: { selection = .components },
                        openLicense: { selection = .license }
                    )
                } else if selection == .components {
                    ProtectionComponents(settings: $protectionSettings)
                } else {
                    Spacer()
                }
                helpButton
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 32)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(alignment: .topLeading) {
                if !showsNotifications && selection != .components {
                    Image(.figmaWatermark)
                        .offset(x: -249, y: 36)
                        .allowsHitTesting(false)
                        .accessibilityHidden(true)
                }
            }
            .clipped()
            .background(DesignTokens.Colors.backgroundLightPrimary)
        }
        .frame(minWidth: 560, minHeight: 420)
        .ignoresSafeArea(.container, edges: .top)
    }

    private var header: some View {
        NavigationHeader(
            title: showsNotifications ? "Уведомления" : selection == .protection ? nil : selection.title,
            onBack: showsNotifications ? { showsNotifications = false }
                : selection == .protection || selection == .components ? nil : { selection = .protection },
            showsDivider: selection != .components,
            hasUnreadNotifications: hasLicenseNotification,
            isNotificationsSelected: showsNotifications,
            onNotifications: { showsNotifications = true }
        )
    }

    private var notifications: some View {
        ScrollView {
            if hasLicenseNotification {
                NotificationCard(
                    icon: .warningTriangle,
                    title: "Срок действия лицензии заканчивается",
                    message: "До окончания срока действия лицензии осталось 5 дней. Продлите лицензию, чтобы защитить Mac.",
                    date: Date(timeIntervalSince1970: 1747662360),
                    action: .init(title: "Продлить") {
                        selection = .license
                        showsNotifications = false
                    },
                    onDismiss: { hasLicenseNotification = false }
                )
            }
        }
        .padding(.top, 28)
        .frame(maxHeight: .infinity)
    }

    private var emptyNotifications: some View {
        VStack(spacing: 23) {
            Image(.emptyNotificationsIllustration)
                .rotationEffect(.degrees(15))
                .frame(width: 95, height: 97)
                .accessibilityHidden(true)

            DesignTokens.Typography.title3Regular.apply(to: Text("Уведомлений пока нет"))
                .foregroundStyle(DesignTokens.Colors.iconTextPrimaryDark)
        }
        .padding(.top, 75)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }

    private var helpButton: some View {
        Button {
            showsHelp.toggle()
        } label: {
            Image(systemName: "questionmark")
                .font(DesignTokens.Typography.headlineSemibold.font)
                .foregroundStyle(DesignTokens.Colors.iconTextPrimaryDark)
                .frame(width: 20, height: 20)
                .background {
                    Circle()
                        .fill(DesignTokens.Colors.backgroundLightBase)
                        .shadow(color: .black.opacity(0.3), radius: 1.25, y: 0.5)
                }
        }
        .buttonStyle(.plain)
        .pointerStyle(.link)
        .accessibilityLabel("Справка")
        .popover(isPresented: $showsHelp) {
            Text("Выберите раздел в боковом меню.")
                .padding()
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
    }
}

#Preview {
    ContentView()
        .frame(width: 970, height: 600)
}

#Preview("Уведомления без записей") {
    ContentView(showsNotifications: true, hasLicenseNotification: false)
        .frame(width: 970, height: 600)
}

#Preview("Компоненты защиты") {
    ContentView(selection: .components, hasLicenseNotification: false)
        .frame(width: 970, height: 600)
}
