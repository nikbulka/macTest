import SwiftUI

struct DesignButton: View {
    enum Variant {
        case primary
        case secondary
        case outline
    }

    let title: LocalizedStringKey
    var variant: Variant = .primary
    let action: () -> Void

    @Environment(\.isEnabled) private var isEnabled

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: 5)

        Button(action: action) {
            DesignTokens.Typography.bodyRegular.apply(to: Text(title))
                .foregroundStyle(labelColor)
                .padding(.horizontal, 7)
                .frame(minHeight: 22)
                .background {
                    shape.fill(backgroundColor)
                        .shadow(color: shadowColor, radius: 1.25, y: isEnabled && variant == .primary ? 1 : 0.5)
                }
                .overlay {
                    shape.strokeBorder(borderColor, lineWidth: variant == .outline ? 1 : 0.5)
                        .allowsHitTesting(false)
                }
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .pointerStyle(isEnabled ? .link : nil)
    }

    private var labelColor: Color {
        guard isEnabled else { return DesignTokens.Colors.iconTextDisabledDark }
        return variant == .primary ? DesignTokens.Colors.iconTextWhite : DesignTokens.Colors.iconTextPrimaryDark
    }

    private var backgroundColor: Color {
        guard variant != .outline else { return .clear }
        guard isEnabled else { return DesignTokens.Colors.backgroundLightPrimary }
        return variant == .primary ? DesignTokens.Colors.backgroundBrandActive : DesignTokens.Colors.backgroundLightBase
    }

    private var borderColor: Color {
        guard isEnabled else {
            return variant == .outline ? DesignTokens.Colors.iconTextDisabledDark : .black.opacity(0.03)
        }

        return switch variant {
        case .primary: DesignTokens.Colors.green400.opacity(0.12)
        case .secondary: .black.opacity(0.05)
        case .outline: DesignTokens.Colors.iconTextTertiaryDark
        }
    }

    private var shadowColor: Color {
        guard variant != .outline else { return .clear }
        guard isEnabled else { return .black.opacity(0.15) }
        return variant == .primary ? DesignTokens.Colors.green400.opacity(0.24) : .black.opacity(0.3)
    }
}

#Preview {
    Grid(alignment: .leading, horizontalSpacing: 12, verticalSpacing: 8) {
        GridRow {
            DesignButton(title: "Label") {}
            DesignButton(title: "Label", variant: .secondary) {}
            DesignButton(title: "Label", variant: .outline) {}
        }
        GridRow {
            DesignButton(title: "Label") {}
                .disabled(true)
            DesignButton(title: "Label", variant: .secondary) {}
                .disabled(true)
        }
    }
    .padding(20)
    .background(DesignTokens.Colors.backgroundLightSecondary)
}
