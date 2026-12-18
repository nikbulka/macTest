import SwiftUI

struct ProtectionComponents: View {
    private static let guardTitle: LocalizedStringKey = "SpIDer Guard"
    private static let gateTitle: LocalizedStringKey = "SpIDer Gate"
    private static let firewallTitle: LocalizedStringKey = "Брандмауэр"

    struct Settings {
        var guardEnabled = true
        var gateEnabled = true
        var firewallEnabled = true

        var disabledComponents: [LocalizedStringKey] {
            var names: [LocalizedStringKey] = []
            if !guardEnabled { names.append(ProtectionComponents.guardTitle) }
            if !gateEnabled { names.append(ProtectionComponents.gateTitle) }
            if !firewallEnabled { names.append(ProtectionComponents.firewallTitle) }
            return names
        }
    }

    @Binding var settings: Settings

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                EqualHeightCardRow(spacing: 12) {
                    FeatureCard(
                        title: Self.guardTitle,
                        subtitle: "Проверка файловой системы в режиме реального времени.",
                        accessory: .leading(
                            Image(settings.guardEnabled ? "FileMonitorOn" : "FileMonitorOff"),
                            toggle: $settings.guardEnabled,
                            artworkSize: 32
                        ),
                        minimumHeight: 86
                    )
                    FeatureCard(
                        title: Self.gateTitle,
                        subtitle: "Мониторинг веб-трафика, блокировка URL, сайтов и программ.",
                        accessory: .leading(
                            Image(settings.gateEnabled ? "NetworkMonitorOn" : "NetworkMonitorOff"),
                            toggle: $settings.gateEnabled,
                            artworkSize: 32
                        ),
                        minimumHeight: 86
                    )
                }

                EqualHeightCardRow(spacing: 12) {
                    FeatureCard(
                        title: Self.firewallTitle,
                        subtitle: "Контроль доступа приложений к сетевым ресурсам.",
                        accessory: .leading(
                            Image(settings.firewallEnabled ? "FirewallOn" : "FirewallOff"),
                            toggle: $settings.firewallEnabled,
                            artworkSize: 32
                        ),
                        minimumHeight: 86
                    )
                    Color.clear
                        .accessibilityHidden(true)
                }
            }
            .padding(.top, 32)
            .padding(.bottom, 8)
        }
        .scrollClipDisabled()
    }
}
