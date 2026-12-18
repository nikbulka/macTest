import SwiftUI

struct AlertBanner: View {
    enum Controls {
        case none
        case dismiss(onDismiss: () -> Void)
        case action(title: LocalizedStringKey, perform: () -> Void, onDismiss: () -> Void)
    }

    let message: LocalizedStringKey
    var controls: Controls = .none

    var body: some View {
        HStack(spacing: 12) {
            DesignTokens.Typography.bodyRegular.apply(to: Text(message))
                .foregroundStyle(DesignTokens.Colors.iconTextWhite)
                .fixedSize(horizontal: false, vertical: true)

            switch controls {
            case .none:
                EmptyView()
            case .dismiss(let onDismiss):
                dismissButton(onDismiss)
            case .action(let title, let perform, let onDismiss):
                Button(action: perform) {
                    DesignTokens.Typography.bodyRegular.apply(to: Text(title))
                        .padding(.horizontal, 7)
                        .padding(.vertical, 3)
                        .overlay {
                            RoundedRectangle(cornerRadius: 5)
                                .strokeBorder(DesignTokens.Colors.iconTextHintWhite)
                        }
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .pointerStyle(.link)
                .foregroundStyle(DesignTokens.Colors.iconTextHintWhite)
                .fixedSize()

                dismissButton(onDismiss)
            }
        }
        .padding(.leading, 10)
        .padding(.trailing, 12)
        .padding(.vertical, 10)
        .background(DesignTokens.Colors.iconTextSecondaryHintDark, in: RoundedRectangle(cornerRadius: 8))
    }

    private func dismissButton(_ onDismiss: @escaping () -> Void) -> some View {
        Button(action: onDismiss) {
            Image(systemName: "xmark")
                .font(DesignTokens.Typography.bodyRegular.font)
                .foregroundStyle(DesignTokens.Colors.iconTextWhite)
                .frame(width: 14, height: 16)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .pointerStyle(.link)
        .accessibilityLabel("Закрыть")
    }
}

#Preview {
    VStack(alignment: .leading, spacing: 20) {
        AlertBanner(
            message: "Проверьте ваше интернет соединение и попробуйте снова",
            controls: .dismiss(onDismiss: {})
        )
        AlertBanner(
            message: "Проверьте ваше интернет соединение и попробуйте снова",
            controls: .action(title: "Повторить", perform: {}, onDismiss: {})
        )
        AlertBanner(message: "Проверьте ваше интернет соединение и попробуйте снова")
    }
    .fixedSize()
    .padding(20)
}
