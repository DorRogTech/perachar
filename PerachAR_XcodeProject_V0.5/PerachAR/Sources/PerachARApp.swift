
import SwiftUI

@main
struct PerachARApp: App {
    @StateObject var gnss = GNSSManager()
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(gnss)
        }
    }
}
