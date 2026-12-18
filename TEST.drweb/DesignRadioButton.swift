import SwiftUI

struct DesignRadioButton: View {
    enum State: CaseIterable {
        case unselected
        case selected
        case mixed
    }

    let title: LocalizedStringKey
    var subtitle: LocalizedStringKey?
    let state: State
    let action: () -> Void

    @Environment(\.isEnabled) private var isEnabled

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                indicator

                VStack(alignment: .leading, spacing: 2) {
                    DesignTokens.Typography.bodyRegular.apply(to: Text(title))
                        .foregroundStyle(
                            isEnabled ? DesignTokens.Colors.iconTextPrimaryDark : DesignTokens.Colors.iconTextDisabledDark
                        )

                    if let subtitle {
                        DesignTokens.Typography.subheadlineRegular.apply(to: Text(subtitle))
                            .foregroundStyle(
                                isEnabled ? DesignTokens.Colors.iconTextSecondaryHintDark : DesignTokens.Colors.iconTextDisabledDark
                            )
                    }
                }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .pointerStyle(isEnabled ? .link : nil)
        .accessibilityAddTraits(state == .selected ? .isSelected : [])
        .accessibilityValue(state == .mixed ? Text("Частично выбрано") : Text(verbatim: ""))
    }

    private var indicator: some View {
        let isMarked = state != .unselected
        let isGreen = isEnabled && isMarked
        let foreground = isEnabled ? DesignTokens.Colors.iconTextWhite : DesignTokens.Colors.iconTextDisabledDark
        let background = isEnabled ? DesignTokens.Colors.backgroundLightBase : DesignTokens.Colors.backgroundLightSecondary

        return Circle()
            .fill(isGreen ? DesignTokens.Colors.iconTextBrand : background)
            .overlay {
                if isGreen {
                    Circle().fill(.linearGradient(colors: [.white.opacity(0.17), .clear], startPoint: .top, endPoint: .bottom))
                } else {
                    Circle().strokeBorder(.black.opacity(isEnabled ? 0.15 : 0.08), lineWidth: 0.5)
                }
            }
            .overlay {
                switch state {
                case .unselected:
                    EmptyView()
                case .selected:
                    Circle().fill(foreground).frame(width: 5, height: 5)
                case .mixed:
                    Capsule().fill(foreground).frame(width: 8, height: 2)
                }
            }
            .frame(width: 14, height: 14)
            .accessibilityHidden(true)
    }
}

#Preview {
    @Previewable @State var selection: DesignRadioButton.State = .selected

    Grid(alignment: .leading, horizontalSpacing: 20, verticalSpacing: 10) {
        GridRow {
            ForEach(DesignRadioButton.State.allCases, id: \.self) { state in
                DesignRadioButton(title: "Label", state: state) {}
            }
        }
        GridRow {
            ForEach(DesignRadioButton.State.allCases, id: \.self) { state in
                DesignRadioButton(title: "Title", subtitle: "Subtitle", state: state) {}
                    .disabled(true)
            }
        }
        GridRow {
            DesignRadioButton(title: "First", state: selection == .selected ? .selected : .unselected) {
                selection = .selected
            }
            DesignRadioButton(title: "Second", state: selection == .unselected ? .selected : .unselected) {
                selection = .unselected
            }
        }
    }
    .padding(20)
}
