import SwiftUI

enum SidebarDestination: String, CaseIterable, Identifiable {
    case protection, statistics, scanner, components, parentalControl
    case exclusions, quarantine, license, settings, about

    var id: Self { self }

    var title: LocalizedStringKey {
        switch self {
        case .protection: "Состояние защиты"
        case .statistics: "Статистика"
        case .scanner: "Сканер"
        case .components: "Компоненты защиты"
        case .parentalControl: "Родительский контроль"
        case .exclusions: "Исключения"
        case .quarantine: "Карантин"
        case .license: "Лицензия"
        case .settings: "Настройки"
        case .about: "О приложении"
        }
    }

    var symbol: String {
        switch self {
        case .protection: "list.dash.header.rectangle"
        case .statistics: "text.page"
        case .scanner: "magnifyingglass"
        case .components: "shield"
        case .parentalControl: "person.2"
        case .exclusions: "checklist"
        case .quarantine: "flask"
        case .license: "key.horizontal"
        case .settings: "gearshape"
        case .about: "info.circle"
        }
    }
}

struct SideMenu: View {
    @Binding var selection: SidebarDestination
    var showsSelection = true

    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 4) {
                ForEach(SidebarDestination.allCases.prefix(8)) { destination in
                    row(destination)
                }
            }

            Spacer(minLength: 16)

            VStack(spacing: 0) {
                row(.settings)
                row(.about)
            }
        }
        .padding(.horizontal, 10)
        .padding(.top, 55)
        .padding(.bottom, 24)
        .frame(width: 240)
        .frame(maxHeight: .infinity)
        .background(DesignTokens.Colors.backgroundDarkDefault)
    }

    private func row(_ destination: SidebarDestination) -> some View {
        SideMenuItem(
            title: destination.title,
            symbol: destination.symbol,
            state: showsSelection && selection == destination ? .selected : .normal
        ) {
            selection = destination
        }
    }
}
