import Foundation

enum CameraMode: String, CaseIterable, Identifiable {
  case timeLapse = "TIME-LAPSE"
  case slo = "SLO-MO"
  case video = "VIDEO"
  case photo = "PHOTO"
  case portrait = "PORTRAIT"
  case pano = "PANO"

  var id: String { rawValue }
  var title: String { rawValue }
}

enum FlashMode: String, CaseIterable {
  case auto, on, off

  var symbol: String {
    switch self {
    case .auto: "bolt.badge.a.fill"
    case .on:   "bolt.fill"
    case .off:  "bolt.slash.fill"
    }
  }

  var next: FlashMode {
    switch self {
    case .auto: .on
    case .on:   .off
    case .off:  .auto
    }
  }
}

enum ZoomLevel: String, CaseIterable, Identifiable {
  case half = "0.5"
  case x1 = "1"
  case x3 = "3"

  var id: String { rawValue }

  var compactTitle: String {
    switch self {
    case .half: ".5"
    case .x1:   "1"
    case .x3:   "3"
    }
  }

  var expandedTitle: String {
    switch self {
    case .half: ".5x"
    case .x1:   "1x"
    case .x3:   "3x"
    }
  }
}
