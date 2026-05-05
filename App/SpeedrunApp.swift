import SwiftUI

@main
struct SpeedrunApp: App {
  var body: some Scene {
    WindowGroup {
      CameraView()
        .preferredColorScheme(.dark)
        .statusBarHidden()
    }
  }
}
