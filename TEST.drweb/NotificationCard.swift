import SwiftUI

struct NotificationCard: View {
    enum Icon: CaseIterable {
        case info, check, warningTriangle, warningMessage, license
        case gate, guardService, update, error, warningCircle, file

        var symbol: String {
            switch self {
            case .info: "info.circle"
            case .check: "checkmark.circle"
            case .warningTriangle: "exclamationmark.triangle.fill"
            case .warningMessage: "exclamationmark.bubble"
            case .license: "key.horizontal"
            case .gate: "globe"
            case .guardService: "server.rack"
            case .update: "arrow.down.to.line.compact"
            case .error: "xmark.circle"
            case .warningCircle: "exclamationmark.circle"
            case .file: "text.page"
            }
        }
    }

    struct Action {
        let title: LocalizedStringKey
        let perform: () -> Void
    }

    let icon: Icon
    let title: LocalizedStringKey
    let message: LocalizedStringKey
    let date: Date
    var action: Action?
    let onDismiss: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            HStack(alignment: .top, spacing: 6) {
                Image(systemName: icon.symbol)
                    .font(DesignTokens.Typography.title3Emphasized.font)
                    .foregroundStyle(
                        icon == .warningTriangle ? DesignTokens.Colors.iconTextAlert : DesignTokens.Colors.iconTextPrimaryDark
                    )
                    .frame(width: 24, height: 24)
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 6) {
                    DesignTokens.Typography.headlineSemibold.apply(to: Text(title))
                        .foregroundStyle(DesignTokens.Colors.iconTextPrimaryDark)
                    DesignTokens.Typography.bodyRegular.apply(to: Text(message))
                        .foregroundStyle(DesignTokens.Colors.iconTextSecondaryHintDark)
                }
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)

                Button(action: onDismiss) {
                    Image(systemName: "xmark")
                        .font(DesignTokens.Typography.bodyRegular.font)
                        .foregroundStyle(DesignTokens.Colors.iconTextSecondaryHintDark)
                        .frame(width: 14, height: 16)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .pointerStyle(.link)
                .accessibilityLabel("Закрыть уведомление")
            }

            HStack(alignment: .bottom, spacing: 8) {
                if let action {
                    DesignButton(title: action.title, variant: .secondary, action: action.perform)
                }

                Spacer()

                DesignTokens.Typography.calloutRegular.apply(
                    to: Text(date, format: .dateTime.day(.twoDigits).month(.twoDigits).year(.twoDigits).hour().minute())
                )
                .foregroundStyle(DesignTokens.Colors.iconTextTertiaryDark)
            }
            .padding(.leading, 32)
        }
        .padding(12)
        .background {
            RoundedRectangle(cornerRadius: 8)
                .fill(DesignTokens.Colors.backgroundLightBase)
        }
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .strokeBorder(DesignTokens.Colors.iconTextTertiaryWhite)
                .allowsHitTesting(false)
        }
    }
}

#Preview {
    VStack(spacing: 18) {
        NotificationCard(
            icon: .info,
            title: "Срок действия лицензии заканчивается",
            message: "До окончания срока действия лицензии осталось 7 дней. Продлите лицензию, чтобы защитить Mac",
            date: .now,
            action: .init(title: "Продлить", perform: {}),
            onDismiss: {}
        )
        NotificationCard(
            icon: .license,
            title: "Срок действия лицензии заканчивается",
            message: "До окончания срока действия лицензии осталось 7 дней. Продлите лицензию, чтобы защитить Mac",
            date: .now,
            onDismiss: {}
        )
    }
    .frame(width: 523)
    .padding(20)
}
