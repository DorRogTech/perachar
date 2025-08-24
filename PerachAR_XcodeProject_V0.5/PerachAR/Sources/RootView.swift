
import SwiftUI

struct RootView: View {
    var body: some View {
        NavigationView {
            List {
                NavigationLink(destination: ARHostView()) {
                    Label("AR Viewer", systemImage: "arkit")
                }
                NavigationLink(destination: GNSSStatusView()) {
                    Label("GNSS Status", systemImage: "antenna.radiowaves.left.and.right")
                }
                NavigationLink(destination: SettingsView()) {
                    Label("Settings", systemImage: "gearshape")
                }
            }
            .navigationTitle("PerachAR")
        }
    }
}
