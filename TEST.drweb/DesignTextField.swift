import SwiftUI

struct DesignTextField: View {
    let title: LocalizedStringKey
    @Binding var text: String

    @Environment(\.isEnabled) private var isEnabled
    @FocusState private var isFocused: Bool

    var body: some View {
        let showsFocus = isEnabled && isFocused
        let shape = RoundedRectangle(cornerRadius: 5)

        HStack(spacing: 4) {
            TextField(
                title,
                text: $text,
                prompt: showsFocus ? Text(verbatim: "") : Text(title).foregroundColor(
                    isEnabled ? DesignTokens.Colors.iconTextTertiaryWhite : DesignTokens.Colors.iconTextDisabledDark
                )
            )
            .textFieldStyle(.plain)
            .focused($isFocused)
            .font(DesignTokens.Typography.bodyRegular.font)
            .foregroundStyle(
                isEnabled ? DesignTokens.Colors.iconTextPrimaryDark : DesignTokens.Colors.iconTextDisabledDark
            )
            .tint(DesignTokens.Colors.iconTextBrand)
            .focusEffectDisabled()

            if showsFocus {
                Button {
                    text = ""
                    isFocused = true
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(DesignTokens.Typography.bodyRegular.font)
                        .foregroundStyle(
                            text.isEmpty ? DesignTokens.Colors.iconTextDisabledDark : DesignTokens.Colors.iconTextTertiaryDark
                        )
                        .frame(width: 16, height: 16)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .disabled(text.isEmpty)
                .pointerStyle(text.isEmpty ? nil : .link)
                .accessibilityLabel("Очистить поле")
            }
        }
        .padding(.leading, 7)
        .padding(.trailing, showsFocus ? 3 : 7)
        .frame(height: 22)
        .background {
            shape.fill(isEnabled ? DesignTokens.Colors.backgroundLightBase : DesignTokens.Colors.backgroundLightDisabled)
                .shadow(color: .black.opacity(isEnabled ? 0.3 : 0), radius: 1.25, y: 0.5)
        }
        .overlay {
            shape.strokeBorder(.black.opacity(0.05), lineWidth: 0.5)
                .allowsHitTesting(false)
        }
        .background {
            if showsFocus {
                shape.inset(by: -3)
                    .fill(DesignTokens.Colors.green400.opacity(0.5))
                    .allowsHitTesting(false)
            }
        }
    }
}

#Preview {
    @Previewable @State var empty = ""
    @Previewable @State var filled = "Some text"

    VStack(spacing: 16) {
        DesignTextField(title: "Placeholder", text: $empty)
        DesignTextField(title: "Placeholder", text: $filled)
        DesignTextField(title: "Placeholder", text: .constant(""))
            .disabled(true)
    }
    .frame(width: 206)
    .padding(20)
}
