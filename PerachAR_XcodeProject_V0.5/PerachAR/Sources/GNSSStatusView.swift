
import SwiftUI

struct GNSSStatusView: View {
    @EnvironmentObject var gnss: GNSSManager
    var body: some View {
        Form {
            Section("Status") {
                HStack { Text("Fix"); Spacer(); Text(gnss.fix.rawValue.uppercased()) }
                HStack { Text("hAcc (m)"); Spacer(); Text(String(format: "%.2f", gnss.hAcc)) }
                HStack { Text("vAcc (m)"); Spacer(); Text(String(format: "%.2f", gnss.vAcc)) }
            }
            Section("Tips") {
                Text("For RTK FIX: connect your receiver with NTRIP (via vendor app), keep open sky, hold antenna vertical.")
            }
        }
        .navigationTitle("GNSS")
    }
}
