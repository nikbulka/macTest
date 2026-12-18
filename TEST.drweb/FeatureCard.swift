import SwiftUI

struct FeatureCard: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    enum Accessory {
        case none
        case leadingTop(Image? = nil)
        case leading(Image? = nil, toggle: Binding<Bool>? = nil, artworkSize: CGFloat? = nil)
        case disclosure(action: () -> Void)
    }

    let title: LocalizedStringKey
    var subtitle: LocalizedStringKey?
    var accessory: Accessory = .none
    var formattedSubtitle: Text?
    var minimumHeight: CGFloat?

    private var isSwitchedOff: Bool {
        guard case .leading(_, let toggle, _) = accessory else { return false }
        return toggle?.wrappedValue == false
    }

    var body: some View {
        Group {
            switch accessory {
            case .none:
                copy
            case .leadingTop(let image):
                VStack(alignment: .leading, spacing: 12) {
                    icon(image, size: .large)
                    copy
                }
            case .leading(let image, let toggle, let artworkSize):
                HStack(alignment: .top, spacing: 12) {
                    if let image, let toggle {
                        ZStack {
                            icon(image, size: .small, artworkSize: artworkSize)
                                .id(toggle.wrappedValue)
                                .transition(.opacity)
                        }
                        .animation(
                            reduceMotion ? nil : .easeInOut(duration: 0.18),
                            value: toggle.wrappedValue
                        )
                    } else {
                        icon(image, size: toggle == nil ? .medium : .small, artworkSize: artworkSize)
                    }
                    copy
                    if let toggle {
                        Toggle(isOn: toggle) {
                            Text(title)
                        }
                        .labelsHidden()
                        .toggleStyle(CardSwitchStyle())
                        .padding(.leading, 10)
                    }
                }
            case .disclosure(let action):
                Button(action: action) {
                    VStack(alignment: .leading, spacing: 4) {
                        HStack(spacing: 12) {
                            headline
                            Image(systemName: "chevron.right")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundStyle(DesignTokens.Colors.iconTextPrimaryDark)
                                .accessibilityHidden(true)
                        }
                        subtitleText
                    }
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .pointerStyle(.link)
            }
        }
        .padding(.horizontal, 12)
        .padding(.top, 12)
        .padding(.bottom, 16)
        .frame(minHeight: minimumHeight, maxHeight: minimumHeight == nil ? nil : .infinity, alignment: .topLeading)
        .background {
            RoundedRectangle(cornerRadius: 8)
                .fill(
                    isSwitchedOff ? DesignTokens.Colors.backgroundLightDisabled
                        : DesignTokens.Colors.backgroundLightBase
                )
                .animation(reduceMotion ? nil : .easeInOut(duration: 0.18), value: isSwitchedOff)
                .shadow(color: .black.opacity(0.06), radius: 5.3, x: 2, y: 1)
        }
    }

    private var copy: some View {
        VStack(alignment: .leading, spacing: 4) {
            headline
            subtitleText
        }
    }

    private var headline: some View {
        DesignTokens.Typography.title2Emphasized.apply(to: Text(title))
            .foregroundStyle(
                isSwitchedOff ? DesignTokens.Colors.iconTextDisabledDark : DesignTokens.Colors.iconTextPrimaryDark
            )
            .frame(maxWidth: .infinity, alignment: .leading)
            .fixedSize(horizontal: false, vertical: true)
    }

    @ViewBuilder
    private var subtitleText: some View {
        if let text = formattedSubtitle ?? subtitle.map({ Text($0) }) {
            DesignTokens.Typography.bodyRegular.apply(to: text)
                .foregroundStyle(
                    isSwitchedOff ? DesignTokens.Colors.iconTextDisabledDark : DesignTokens.Colors.iconTextSecondaryHintDark
                )
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    @ViewBuilder
    private func icon(_ image: Image?, size: DefaultCardIcon.Size, artworkSize: CGFloat? = nil) -> some View {
        if let image {
            let frameSize = CGFloat(size.rawValue)
            let artworkSize = artworkSize ?? frameSize / 2
            image
                .resizable()
                .scaledToFit()
                .frame(width: artworkSize, height: artworkSize)
                .frame(width: frameSize, height: frameSize)
                .accessibilityHidden(true)
        } else {
            DefaultCardIcon(size: size)
        }
    }
}

private struct FeatureCardPreview: View {
    @State private var isEnabled = true

    private let title: LocalizedStringKey = "Card title"
    private let subtitle: LocalizedStringKey = "Lorem ipsum dolor sit amet, consectetur elit adipiscing, sed do eiusm tem dolor."

    var body: some View {
        VStack(spacing: 20) {
            FeatureCard(title: title, subtitle: subtitle)
            FeatureCard(title: title, subtitle: subtitle, accessory: .leadingTop())
            FeatureCard(title: title, subtitle: subtitle, accessory: .leading())
            FeatureCard(title: title, subtitle: subtitle, accessory: .leading(toggle: $isEnabled))
            FeatureCard(title: title, accessory: .disclosure {})
            FeatureCard(title: title, subtitle: subtitle, accessory: .disclosure {})
        }
        .frame(width: 327)
        .padding(32)
        .background(DesignTokens.Colors.backgroundLightPrimary)
    }
}

#Preview {
    FeatureCardPreview()
}
