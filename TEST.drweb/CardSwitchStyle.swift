import SwiftUI

struct CardSwitchStyle: ToggleStyle {
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func makeBody(configuration: Configuration) -> some View {
        Button {
            configuration.isOn.toggle()
        } label: {
            Capsule()
                .fill(configuration.isOn ? DesignTokens.Colors.backgroundBrandActive : DesignTokens.Colors.neutral400)
                .overlay {
                    Circle()
                        .fill(DesignTokens.Colors.backgroundLightBase)
                        .frame(width: 13, height: 13)
                        .shadow(color: .black.opacity(0.12), radius: 0.25, y: 0.2)
                        .keyframeAnimator(initialValue: CGFloat(1), trigger: configuration.isOn) { [reduceMotion] knob, scale in
                            knob.scaleEffect(reduceMotion ? 1 : scale)
                        } keyframes: { _ in
                            CubicKeyframe(CGFloat(18) / 14, duration: 0.09)
                            CubicKeyframe(CGFloat(1), duration: 0.09)
                        }
                        .offset(x: configuration.isOn ? 9.5 : -9.5)
                }
                .frame(width: 37, height: 17)
                .animation(reduceMotion ? nil : .easeInOut(duration: 0.18), value: configuration.isOn)
        }
        .buttonStyle(.plain)
        .pointerStyle(isEnabled ? .link : nil)
        .accessibilityRepresentation {
            Toggle(isOn: configuration.$isOn) { configuration.label }
                .toggleStyle(.switch)
        }
    }
}
