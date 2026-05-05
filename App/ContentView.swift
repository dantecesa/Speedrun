import SwiftUI

struct ContentView: View {
  @State private var selectedMode: CameraMode = .photo
  @State private var flashOn = false
  @State private var liveOn = true

  var body: some View {
    ZStack {
      Color.black.ignoresSafeArea()

      VStack(spacing: 0) {
        topBar
        viewfinder
        bottomControls
      }
    }
  }

  private var topBar: some View {
    HStack {
      Button {
        flashOn.toggle()
      } label: {
        Image(systemName: flashOn ? "bolt.fill" : "bolt.slash.fill")
          .font(.system(size: 18, weight: .semibold))
          .foregroundStyle(flashOn ? .yellow : .white)
          .frame(width: 36, height: 36)
      }
      .accessibilityLabel("Flash")

      Spacer()

      Button {
        liveOn.toggle()
      } label: {
        Image(systemName: liveOn ? "livephoto" : "livephoto.slash")
          .font(.system(size: 20, weight: .semibold))
          .foregroundStyle(liveOn ? .yellow : .white)
          .frame(width: 36, height: 36)
      }
      .accessibilityLabel("Live Photo")
    }
    .padding(.horizontal, 20)
    .padding(.vertical, 8)
    .background(Color.black)
  }

  private var viewfinder: some View {
    ZStack(alignment: .bottom) {
      LinearGradient(
        colors: [Color(red: 0.35, green: 0.45, blue: 0.55),
                 Color(red: 0.15, green: 0.2, blue: 0.3)],
        startPoint: .top,
        endPoint: .bottom
      )

      VStack {
        Spacer()
        zoomControls
          .padding(.bottom, 12)
      }
    }
    .clipped()
  }

  private var zoomControls: some View {
    HStack(spacing: 12) {
      ForEach([("0.5", 0.5), ("1×", 1.0), ("2", 2.0)], id: \.0) { item in
        Text(item.0)
          .font(.system(size: 12, weight: .semibold))
          .foregroundStyle(item.1 == 1.0 ? .yellow : .white)
          .frame(width: 32, height: 32)
          .background(
            Circle()
              .fill(Color.black.opacity(0.5))
          )
      }
    }
  }

  private var bottomControls: some View {
    VStack(spacing: 18) {
      modePicker
      shutterRow
    }
    .padding(.top, 14)
    .padding(.bottom, 24)
    .background(Color.black)
  }

  private var modePicker: some View {
    GeometryReader { geo in
      HStack(spacing: 22) {
        ForEach(CameraMode.allCases) { mode in
          Text(mode.title)
            .font(.system(size: 13, weight: .semibold))
            .foregroundStyle(mode == selectedMode ? .yellow : .white)
            .textCase(.uppercase)
            .onTapGesture {
              withAnimation(.snappy) { selectedMode = mode }
            }
        }
      }
      .frame(width: geo.size.width, alignment: .center)
    }
    .frame(height: 22)
  }

  private var shutterRow: some View {
    HStack {
      thumbnail
      Spacer()
      shutter
      Spacer()
      flipButton
    }
    .padding(.horizontal, 32)
  }

  private var thumbnail: some View {
    RoundedRectangle(cornerRadius: 6)
      .fill(
        LinearGradient(
          colors: [.orange, .pink, .purple],
          startPoint: .topLeading,
          endPoint: .bottomTrailing
        )
      )
      .frame(width: 44, height: 44)
      .overlay(
        RoundedRectangle(cornerRadius: 6)
          .stroke(Color.white.opacity(0.3), lineWidth: 1)
      )
  }

  private var shutter: some View {
    ZStack {
      Circle()
        .stroke(Color.white, lineWidth: 4)
        .frame(width: 72, height: 72)
      Circle()
        .fill(Color.white)
        .frame(width: 60, height: 60)
    }
  }

  private var flipButton: some View {
    Button {} label: {
      Image(systemName: "arrow.triangle.2.circlepath.camera.fill")
        .font(.system(size: 22, weight: .semibold))
        .foregroundStyle(.white)
        .frame(width: 44, height: 44)
        .background(Circle().fill(Color(white: 0.18)))
    }
    .accessibilityLabel("Flip Camera")
  }
}

enum CameraMode: String, CaseIterable, Identifiable {
  case timeLapse, slo_mo, video, photo, portrait, pano

  var id: String { rawValue }

  var title: String {
    switch self {
    case .timeLapse: return "Time-Lapse"
    case .slo_mo: return "Slo-Mo"
    case .video: return "Video"
    case .photo: return "Photo"
    case .portrait: return "Portrait"
    case .pano: return "Pano"
    }
  }
}
