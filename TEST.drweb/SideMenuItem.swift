import SwiftUI

struct SideMenuItem: View {
    enum State {
        case normal
        case selected
        case hovered

        var background: Color {
            switch self {
            case .normal: .clear
            case .selected: DesignTokens.Colors.backgroundBrandActive
            case .hovered: DesignTokens.Colors.backgroundDarkSecondary
            }
        }
    }

    @State private var isHovered = false

    let title: LocalizedStringKey
    let symbol: String
    let state: State
    var showsIndicator = false
    let action: () -> Void

    var body: some View {
        let isSelected = state == .selected
        let appearance: State = state == .normal && isHovered ? .hovered : state
        let textStyle = isSelected
            ? DesignTokens.Typography.bodyEmphasized
            : DesignTokens.Typography.bodyRegular

        Button(action: action) {
            HStack(spacing: 2) {
                Image(systemName: symbol)
                    .font(DesignTokens.Typography.bodyRegular.font)
                    .foregroundStyle(
                        appearance != .normal ? DesignTokens.Colors.iconTextWhite : DesignTokens.Colors.iconTextDisabledDark
                    )
                    .frame(width: 20)
                    .accessibilityHidden(true)

                textStyle.apply(to: Text(title))
                    .foregroundStyle(
                        appearance == .normal ? DesignTokens.Colors.iconTextTertiaryWhite : DesignTokens.Colors.iconTextWhite
                    )
                    .lineLimit(1)
                    .frame(maxWidth: .infinity, alignment: .leading)

                if showsIndicator {
                    Circle()
                        .fill(DesignTokens.Colors.iconTextError)
                        .frame(width: 8, height: 8)
                        .accessibilityHidden(true)
                }
            }
            .padding(.horizontal, 8)
            .frame(width: 220, height: 32)
            .background {
                RoundedRectangle(cornerRadius: 8)
                    .fill(appearance.background)
            }
            .contentShape(.interaction, Rectangle())
            .onHover { isHovered = $0 }
        }
        .buttonStyle(.plain)
        .pointerStyle(.link)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
        .accessibilityValue(showsIndicator ? Text("Есть уведомление") : Text(verbatim: ""))
    }
}

#Preview {
    VStack(spacing: 4) {
        SideMenuItem(title: "Label", symbol: "square.dashed", state: .normal, showsIndicator: true) {}
        SideMenuItem(title: "Label", symbol: "square.dashed", state: .hovered, showsIndicator: true) {}
        SideMenuItem(title: "Label", symbol: "square.dashed", state: .selected, showsIndicator: true) {}
    }
    .padding(8)
    .background(.black)
}
