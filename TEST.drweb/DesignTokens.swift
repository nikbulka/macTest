import AppKit
import SwiftUI

// Figma: https://www.figma.com/design/zcZMsv8jAbCNhcRvlkMPI0/?node-id=2369-1434
enum DesignTokens {
    enum Colors {
        // Colors
        static let baseWhite = adaptive(light: 0xFFFFFF, dark: 0x000000)
        static let green50 = adaptive(light: 0xF4F9EC, dark: 0x000000)
        static let orange50 = adaptive(light: 0xFFFDEA, dark: 0x000000)
        static let neutral50 = adaptive(light: 0xFBFBFB, dark: 0x000000)
        static let red50 = adaptive(light: 0xFFF2F1, dark: 0x000000)
        static let red100 = adaptive(light: 0xFFE1DF, dark: 0xFFFFFF)
        static let red200 = adaptive(light: 0xFFC8C5, dark: 0xFFFFFF)
        static let red300 = adaptive(light: 0xFFA29D, dark: 0xFFFFFF)
        static let red400 = adaptive(light: 0xFF6C64, dark: 0xFFFFFF)
        static let red500 = adaptive(light: 0xFF3B30, dark: 0xFFFFFF)
        static let red600 = adaptive(light: 0xA5170F, dark: 0xFFFFFF)
        static let red700 = adaptive(light: 0x881A14, dark: 0xFFFFFF)
        static let baseBlack = adaptive(light: 0x000000, dark: 0xFFFFFF)
        static let green100 = adaptive(light: 0xE6F1D6, dark: 0xFFFFFF)
        static let green200 = adaptive(light: 0xB0D18D, dark: 0xFFFFFF)
        static let green300 = adaptive(light: 0x91C05B, dark: 0xFFFFFF)
        static let green400 = adaptive(light: 0x7CB242, dark: 0xFFFFFF)
        static let green500 = adaptive(light: 0x72A43C, dark: 0xFFFFFF)
        static let green600 = adaptive(light: 0x689537, dark: 0xFFFFFF)
        static let green700 = adaptive(light: 0x597D30, dark: 0xFFFFFF)
        static let green800 = adaptive(light: 0x395123, dark: 0xFFFFFF)
        static let green900 = adaptive(light: 0x324522, dark: 0xFFFFFF)
        static let orange100 = adaptive(light: 0xFFF9C5, dark: 0xFFFFFF)
        static let orange200 = adaptive(light: 0xFFF286, dark: 0xFFFFFF)
        static let orange300 = adaptive(light: 0xFFE547, dark: 0xFFFFFF)
        static let orange400 = adaptive(light: 0xFFD41D, dark: 0xFFFFFF)
        static let orange500 = adaptive(light: 0xFCB302, dark: 0xFFFFFF)
        static let orange600 = adaptive(light: 0xE08A00, dark: 0xFFFFFF)
        static let orange700 = adaptive(light: 0xBA6103, dark: 0xFFFFFF)
        static let orange800 = adaptive(light: 0x974A09, dark: 0xFFFFFF)
        static let orange900 = adaptive(light: 0x7C3D0B, dark: 0xFFFFFF)
        static let neutral80 = adaptive(light: 0xE9E9E9, dark: 0xFFFFFF)
        static let neutral100 = adaptive(light: 0xF3F3F3, dark: 0xFFFFFF)
        static let neutral200 = adaptive(light: 0xD4D4D4, dark: 0xFFFFFF)
        static let neutral300 = adaptive(light: 0xBFBFBF, dark: 0xFFFFFF)
        static let neutral400 = adaptive(light: 0xAAAAAA, dark: 0xFFFFFF)
        static let neutral500 = adaptive(light: 0x787878, dark: 0xFFFFFF)
        static let neutral600 = adaptive(light: 0x5D5D5D, dark: 0xFFFFFF)
        static let neutral700 = adaptive(light: 0x4F4F4F, dark: 0xFFFFFF)
        static let neutral800 = adaptive(light: 0x454545, dark: 0xFFFFFF)
        static let neutral900 = adaptive(light: 0x2B3235, dark: 0xFFFFFF)
        static let neutral950 = adaptive(light: 0x262626, dark: 0xFFFFFF)
        static let neutral0 = srgb(0xFFFFFF)
        static let neutral150 = adaptive(light: 0xE5E5E5, dark: 0xFFFFFF)

        // Semantic Colors
        static let iconTextPrimaryDark = neutral950
        static let iconTextSecondaryHintDark = neutral600
        static let iconTextDisabledDark = neutral400
        static let backgroundLightPrimary = neutral50
        static let backgroundLightSecondary = neutral100
        static let backgroundLightTertiary = neutral150
        static let backgroundLightBase = baseWhite
        static let backgroundLightDisabled = neutral80
        static let backgroundBrandDefault = green50
        static let backgroundAlertDefault = orange50
        static let backgroundErrorDefault = red50
        static let backgroundDarkDefault = neutral900
        static let backgroundDarkSecondary = neutral600
        static let iconTextWhite = baseWhite
        static let iconTextHintWhite = neutral50
        static let iconTextTertiaryWhite = neutral200
        static let iconTextTertiaryDark = neutral500
        static let iconTextBrand = green500
        static let link = iconTextBrand
        static let iconTextBrandDisabled = green100
        static let iconTextError = red500
        static let iconTextErrorDisabled = red100
        static let iconTextAlert = orange500
        static let iconTextAlertDisabled = orange100
        static let backgroundBrandActive = green500
        static let iconTextDisabledWhite = neutral500
        static let color = srgb(0xFFFFFF)

        private static func srgb(_ hex: UInt32) -> Color {
            Color(nsColor: DesignTokens.srgb(hex))
        }

        private static func adaptive(light: UInt32, dark: UInt32) -> Color {
            Color(nsColor: NSColor(name: nil) { appearance in
                let match = appearance.bestMatch(from: [.aqua, .darkAqua])
                return DesignTokens.srgb(match == .darkAqua ? dark : light)
            })
        }
    }

    struct TextStyle {
        let font: Font
        let lineHeight: CGFloat
        let letterSpacing: CGFloat

        func apply(to text: Text) -> Text {
            text.font(font).tracking(letterSpacing)
        }
    }

    enum Typography {
        static let largeTitleRegular = TextStyle(
            font: .system(size: 32), lineHeight: 38, letterSpacing: 0
        )

        static let largeTitleEmphasized = TextStyle(
            font: .system(size: 32, weight: .semibold), lineHeight: 38, letterSpacing: 0
        )

        static let largeTitleBold = TextStyle(
            font: .system(size: 32, weight: .bold), lineHeight: 38, letterSpacing: 0
        )

        static let title1Regular = TextStyle(
            font: .system(size: 22), lineHeight: 26, letterSpacing: 0
        )

        static let title1Emphasized = TextStyle(
            font: .system(size: 22, weight: .semibold), lineHeight: 26, letterSpacing: 0
        )

        static let title2Regular = TextStyle(
            font: .system(size: 17), lineHeight: 22, letterSpacing: 0
        )

        static let title2Emphasized = TextStyle(
            font: .system(size: 17, weight: .semibold), lineHeight: 22, letterSpacing: -0.34
        )

        static let title3Regular = TextStyle(
            font: .system(size: 14), lineHeight: 19, letterSpacing: 0
        )

        static let title3Emphasized = TextStyle(
            font: .system(size: 14, weight: .semibold), lineHeight: 19, letterSpacing: 0
        )

        static let headlineSemibold = TextStyle(
            font: .system(size: 13, weight: .semibold), lineHeight: 16, letterSpacing: -0.13
        )

        static let headlineMedium = TextStyle(
            font: .system(size: 13, weight: .medium), lineHeight: 16, letterSpacing: -0.091
        )

        static let bodyRegular = TextStyle(
            font: .system(size: 13), lineHeight: 16, letterSpacing: -0.091
        )

        static let bodyEmphasized = TextStyle(
            font: .system(size: 13, weight: .semibold), lineHeight: 16, letterSpacing: 0
        )

        static let calloutRegular = TextStyle(
            font: .system(size: 12), lineHeight: 15, letterSpacing: 0
        )

        static let calloutEmphasized = TextStyle(
            font: .system(size: 12, weight: .semibold), lineHeight: 15, letterSpacing: 0
        )

        static let caption1Regular = TextStyle(
            font: .system(size: 10), lineHeight: 13, letterSpacing: 0
        )

        static let caption1Emphasized = TextStyle(
            font: .system(size: 10, weight: .medium), lineHeight: 13, letterSpacing: 0
        )

        static let caption2Medium = TextStyle(
            font: .system(size: 10, weight: .medium), lineHeight: 13, letterSpacing: 0
        )

        static let caption2Emphasized = TextStyle(
            font: .system(size: 10, weight: .semibold), lineHeight: 13, letterSpacing: 0
        )

        static let subheadlineRegular = TextStyle(
            font: .system(size: 11), lineHeight: 14, letterSpacing: 0
        )

        static let subheadlineEmphasized = TextStyle(
            font: .system(size: 11, weight: .semibold), lineHeight: 14, letterSpacing: 0
        )
    }

    struct GradientStyle {
        enum Kind {
            case linear
            case radial
        }

        let kind: Kind
        let stops: [Gradient.Stop]
        // Figma's transform in normalized paint coordinates.
        let transform: CGAffineTransform
    }

    enum PaintStyles {
        static let grayLinear = GradientStyle(
            kind: .linear,
            stops: [
                .init(color: Color(nsColor: srgb(0xE6E6E6)), location: 0),
                .init(color: Color(nsColor: srgb(0xABABAB)), location: 0.84075999),
                .init(color: Color(nsColor: srgb(0xD0D0D0)), location: 1)
            ],
            transform: CGAffineTransform(
                a: 0.64359856, b: -0.30449831, c: 0.30449831, d: 0.28604385,
                tx: 0.0366782, ty: 0.5041523
            )
        )

        static let greenRadial = GradientStyle(
            kind: .radial,
            stops: [
                .init(color: Color(nsColor: srgb(0x97E40C)), location: 0),
                .init(color: Color(nsColor: srgb(0x52910B)), location: 0.56520087),
                .init(color: Color(nsColor: srgb(0x75D50D)), location: 1)
            ],
            transform: CGAffineTransform(
                a: 0.15717945, b: -0.15871578, c: 0.15871578, d: 0.20188825,
                tx: 0.56081545, ty: 0.47693598
            )
        )

        static let redRadial = GradientStyle(
            kind: .radial,
            stops: [
                .init(color: Color(nsColor: srgb(0xFF8875)), location: 0),
                .init(color: Color(nsColor: srgb(0xE01D19)), location: 0.56520087),
                .init(color: Color(nsColor: srgb(0xD50D0D)), location: 1)
            ],
            transform: CGAffineTransform(
                a: 0.15717945, b: -0.15871578, c: 0.15871578, d: 0.20188825,
                tx: 0.56081545, ty: 0.47693598
            )
        )
    }

    private static func srgb(_ hex: UInt32) -> NSColor {
        NSColor(
            srgbRed: CGFloat((hex >> 16) & 0xFF) / 255,
            green: CGFloat((hex >> 8) & 0xFF) / 255,
            blue: CGFloat(hex & 0xFF) / 255,
            alpha: 1
        )
    }
}
