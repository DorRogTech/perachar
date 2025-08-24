
import SwiftUI

struct SettingsView: View {
    @AppStorage("scaleLock") var scaleLock: Bool = true
    @AppStorage("globalDimOpacity") var globalDimOpacity: Double = 0.4
    var body: some View {
        Form {
            Section("Display") {
                Toggle("Scale Lock 1:1", isOn: $scaleLock)
                HStack {
                    Text("Global DIM opacity")
                    Slider(value: $globalDimOpacity, in: 0...1)
                    Text(String(format: "%.0f%%", globalDimOpacity*100))
                }
            }
            Section("About") {
                Text("PerachAR • MVP V0.5")
            }
        }
        .navigationTitle("Settings")
    }
}
