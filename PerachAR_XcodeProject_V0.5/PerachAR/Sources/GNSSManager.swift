
import Foundation
import CoreLocation

enum GNSSFix: String { case none, single, dgps, float, fixed }

final class GNSSManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    @Published var fix: GNSSFix = .none
    @Published var lastLocation: CLLocation?
    @Published var hAcc: Double = .infinity
    @Published var vAcc: Double = .infinity
    private let lm = CLLocationManager()

    override init() {
        super.init()
        lm.delegate = self
        lm.desiredAccuracy = kCLLocationAccuracyBestForNavigation
        lm.requestWhenInUseAuthorization()
        lm.startUpdatingLocation()
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let loc = locations.last else { return }
        lastLocation = loc
        hAcc = loc.horizontalAccuracy
        vAcc = loc.verticalAccuracy
        if hAcc.isFinite {
            if hAcc <= 0.3 { fix = .fixed }
            else if hAcc <= 0.8 { fix = .float }
            else if hAcc <= 3.0 { fix = .dgps }
            else { fix = .single }
        } else { fix = .none }
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("CL error: \(error)")
        fix = .none
    }
}
