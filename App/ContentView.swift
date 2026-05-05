import SwiftUI

struct ContentView: View {
  @State private var selectedMode: CameraMode = .photo
  @State private var flashOn = false
  @State private var liveOn = true
  @State private var capturePulse = 0

  var body: some View {
    ZStack {
      Color.black.ignoresSafeArea()

      VStack(spacing: 0) {
        TopControlsBar(flashOn: $flashOn, liveOn: $liveOn)
          .padding(.horizontal, 20)
          .padding(.top, 8)

        Viewfinder()
          .padding(.top, 12)

        Spacer(minLength: 0)

        ModePicker(selected: $selectedMode)
          .padding(.bottom, 18)

        BottomControlsBar(capturePulse: $capturePulse)
          .padding(.horizontal, 30)
          .padding(.bottom, 8)
      }
    }
  }
}

enum CameraMode: String, CaseIterable, Identifiable {
  case timeLapse = "TIME-LAPSE"
  case slo = "SLO-MO"
  case video = "VIDEO"
  case photo = "PHOTO"
  case portrait = "PORTRAIT"
  case pano = "PANO"

  var id: String { rawValue }
}
