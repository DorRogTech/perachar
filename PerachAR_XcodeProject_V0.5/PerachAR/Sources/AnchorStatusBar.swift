
import SwiftUI

struct AnchorStatusBar: View {
    enum Mode { case ok, warn, error }
    var mode: Mode
    var text: String
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: iconName)
            Text(text).bold()
            Spacer()
        }
        .padding(8)
        .foregroundColor(.white)
        .background(backgroundColor)
    }
    private var iconName: String {
        switch mode {
        case .ok: return "lock.fill"
        case .warn: return "exclamationmark.triangle.fill"
        case .error: return "xmark.octagon.fill"
        }
    }
    private var backgroundColor: Color {
        switch mode {
        case .ok: return Color.green
        case .warn: return Color.orange
        case .error: return Color.red
        }
    }
}
