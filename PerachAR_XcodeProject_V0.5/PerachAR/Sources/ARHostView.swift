
import SwiftUI
import RealityKit
import ARKit

struct ARHostView: View {
    @EnvironmentObject var gnss: GNSSManager

    private var statusMode: AnchorStatusBar.Mode {
        switch gnss.fix {
        case .fixed: return .ok
        case .float, .dgps, .single: return .warn
        case .none: return .error
        }
    }
    private var statusText: String {
        switch gnss.fix {
        case .fixed: return "Anchored • RTK FIX • EPSG:2039"
        case .float: return "Anchoring… • Float"
        case .dgps: return "Anchoring… • DGPS"
        case .single: return "Anchoring…"
        case .none: return "Not Anchored • Check GNSS"
        }
    }

    var body: some View {
        ZStack(alignment: .top) {
            ARViewContainer().ignoresSafeArea()
            AnchorStatusBar(mode: statusMode, text: statusText)
                .padding(.top, 8).padding(.horizontal, 8)
        }
        .navigationTitle("AR Viewer")
    }
}

struct ARViewContainer: UIViewRepresentable {
    func makeUIView(context: Context) -> ARView {
        let view = ARView(frame: .zero)
        if ARGeoTrackingConfiguration.isSupported {
            let config = ARGeoTrackingConfiguration()
            config.planeDetection = [.horizontal, .vertical]
            config.sceneReconstruction = .mesh
            view.session.run(config)
        } else {
            let config = ARWorldTrackingConfiguration()
            config.sceneReconstruction = .mesh
            view.session.run(config)
        }
        return view
    }
    func updateUIView(_ uiView: ARView, context: Context) {}
}
