import SwiftUI

struct ProtectionHome: View {
    let disabledComponents: [LocalizedStringKey]
    var licenseStatus: LicenseStatus = .active
    var remainingLicenseDays = 240
    let openComponents: () -> Void
    let openLicense: () -> Void

    private var isProtected: Bool { disabledComponents.isEmpty }

    var body: some View {
        VStack(spacing: 0) {
            ProtectionIllustration(state: isProtected ? .ok : .warning)
                .padding(.top, 27)

            HStack(alignment: .top, spacing: 8) {
                Image(.drWebWordmark)
                    .frame(width: 168, height: 30)
                    .accessibilityLabel("Dr.Web")
                DesignTokens.Typography.largeTitleBold.apply(
                    to: isProtected ? Text("Ваш Mac защищен") : Text("Ваш Mac под угрозой")
                )
                .foregroundStyle(isProtected ? DesignTokens.Colors.iconTextBrand : DesignTokens.Colors.iconTextError)
            }
            .padding(.top, 32)

            protectionSummary
                .padding(.top, 10)

            Spacer(minLength: 24)

            EqualHeightCardRow(spacing: 12) {
                Button(action: openLicense) {
                    FeatureCard(
                        title: "Лицензия",
                        accessory: .leading(Image(licenseStatus.iconName), artworkSize: 32),
                        formattedSubtitle: licenseSubtitle,
                        minimumHeight: 86
                    )
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .pointerStyle(.link)

                FeatureCard(
                    title: "Обновление",
                    subtitle: "Вирусные базы и компоненты Dr.Web актуальны, их обновление не требуется.",
                    accessory: .leading(Image("UpdateOn"), artworkSize: 32),
                    minimumHeight: 86
                )
            }
            .padding(.bottom, 59)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    @ViewBuilder
    private var protectionSummary: some View {
        let style = DesignTokens.Typography.title3Regular

        switch disabledComponents.count {
        case 0:
            style.apply(to: Text("Все компоненты защиты активны."))
                .foregroundStyle(DesignTokens.Colors.iconTextPrimaryDark)
        case 1:
            if let component = disabledComponents.first {
                style.apply(to: Text("Компонент защиты \(Text(component)) отключён."))
                    .foregroundStyle(DesignTokens.Colors.iconTextPrimaryDark)
            }
        default:
            HStack(spacing: 6) {
                style.apply(to: Text("Несколько компонентов защиты отключены."))
                    .foregroundStyle(DesignTokens.Colors.iconTextPrimaryDark)
                Button(action: openComponents) {
                    style.apply(to: Text("Подробнее"))
                        .underline()
                        .foregroundStyle(DesignTokens.Colors.link)
                }
                .buttonStyle(.plain)
                .pointerStyle(.link)
            }
        }
    }

    private var licenseSubtitle: Text {
        let status = Text(licenseStatus.title).foregroundColor(licenseStatus.color)
        let days = DesignTokens.Typography.bodyEmphasized.apply(to: Text(remainingLicenseDays, format: .number))

        return Text("Состояние: \(status)\nОсталось дней: \(days)")
    }
}

enum LicenseStatus {
    case active
    case expiringSoon
    case expired

    var title: LocalizedStringKey {
        switch self {
        case .active: "Активная"
        case .expiringSoon: "Осталось 7 дней"
        case .expired: "Закончилась"
        }
    }

    var iconName: String {
        switch self {
        case .active: "LicenseOn"
        case .expiringSoon: "LicenseRunningOut"
        case .expired: "LicenseOff"
        }
    }

    var color: Color {
        switch self {
        case .active: DesignTokens.Colors.iconTextBrand
        case .expiringSoon: DesignTokens.Colors.iconTextAlert
        case .expired: DesignTokens.Colors.iconTextError
        }
    }
}

struct EqualHeightCardRow: Layout {
    let spacing: CGFloat

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        guard !subviews.isEmpty else { return .zero }
        let gaps = spacing * CGFloat(subviews.count - 1)
        let intrinsicWidth = subviews.map { $0.sizeThatFits(.unspecified).width }.max() ?? 0
        let width = proposal.width ?? (intrinsicWidth * CGFloat(subviews.count) + gaps)
        let cardWidth = max(0, width - gaps) / CGFloat(subviews.count)
        let height = subviews.map {
            $0.sizeThatFits(ProposedViewSize(width: cardWidth, height: nil)).height
        }.max() ?? 0
        return CGSize(width: width, height: height)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        guard !subviews.isEmpty else { return }
        let gaps = spacing * CGFloat(subviews.count - 1)
        let cardWidth = max(0, bounds.width - gaps) / CGFloat(subviews.count)
        let cardSize = ProposedViewSize(width: cardWidth, height: bounds.height)
        for (index, card) in subviews.enumerated() {
            card.place(
                at: CGPoint(x: bounds.minX + CGFloat(index) * (cardWidth + spacing), y: bounds.minY),
                anchor: .topLeading,
                proposal: cardSize
            )
        }
    }
}

