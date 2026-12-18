import SwiftUI

struct DefaultCardIcon: View {
    enum Size: Int {
        case small = 32
        case medium = 40
        case large = 48
    }

    let size: Size

    var body: some View {
        let diameter = CGFloat(size.rawValue)
        Image("DefaultCardIcon\(size.rawValue)")
            .resizable()
            .scaledToFit()
            .frame(width: diameter, height: diameter)
            .accessibilityHidden(true)
    }
}
