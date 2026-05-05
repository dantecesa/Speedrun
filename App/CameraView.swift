import SwiftUI

struct CameraView: View {
  @State private var mode: CameraMode = .photo
  @State private var flash: FlashMode = .auto
  @State private var isFrontCamera = false
  @State private var zoom: ZoomLevel = .x1
  @State private var captureTrigger = 0

  var body: some View {
    ZStack {
      Color.black.ignoresSafeArea()

      VStack(spacing: 0) {
        topBar
        Spacer(minLength: 0)
        viewfinder
        Spacer(minLength: 0)
        bottomControls
      }
    }
    .sensoryFeedback(.impact(weight: .medium), trigger: captureTrigger)
  }

  private var topBar: some View {
    HStack {
      Button {
        flash = flash.next
      } label: {
        Image(systemName: flash.symbol)
          .font(.title3)
          .frame(width: 36, height: 36)
          .foregroundStyle(flash == .off ? .white : .yellow)
      }
      Spacer()
      Image(systemName: "chevron.up")
        .font(.caption)
        .foregroundStyle(.white)
      Spacer()
      Button {} label: {
        Image(systemName: "livephoto")
          .font(.title3)
          .frame(width: 36, height: 36)
          .foregroundStyle(.white)
      }
    }
    .padding(.horizontal)
    .padding(.top, 8)
  }

  private var viewfinder: some View {
    GeometryReader { proxy in
      ZStack {
        LinearGradient(
          colors: [Color(red: 0.18, green: 0.22, blue: 0.32),
                   Color(red: 0.05, green: 0.07, blue: 0.12)],
          startPoint: .top,
          endPoint: .bottom
        )

        VStack {
          Spacer()
          zoomChips
            .padding(.bottom, 18)
        }
      }
      .frame(width: proxy.size.width, height: proxy.size.width * 4.0 / 3.0)
      .clipped()
      .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    }
  }

  private var zoomChips: some View {
    HStack(spacing: 12) {
      ForEach(ZoomLevel.allCases) { level in
        Button {
          zoom = level
        } label: {
          Text(zoom == level ? level.expandedTitle : level.compactTitle)
            .font(.system(size: zoom == level ? 13 : 12, weight: .semibold))
            .foregroundStyle(zoom == level ? .yellow : .white)
            .frame(width: 36, height: 36)
            .background(Circle().fill(.black.opacity(0.45)))
        }
      }
    }
    .padding(.horizontal, 12)
    .padding(.vertical, 6)
    .background(Capsule().fill(.black.opacity(0.25)))
  }

  private var bottomControls: some View {
    VStack(spacing: 18) {
      modePicker
      shutterRow
    }
    .padding(.bottom, 24)
  }

  private var modePicker: some View {
    HStack(spacing: 24) {
      ForEach(CameraMode.allCases) { item in
        Text(item.title)
          .font(.system(size: 13, weight: .semibold))
          .foregroundStyle(item == mode ? .yellow : .white)
          .onTapGesture {
            withAnimation(.snappy) { mode = item }
          }
      }
    }
  }

  private var shutterRow: some View {
    HStack {
      thumbnailWell
      Spacer()
      shutterButton
      Spacer()
      flipButton
    }
    .padding(.horizontal, 32)
  }

  private var thumbnailWell: some View {
    RoundedRectangle(cornerRadius: 6)
      .fill(.gray.opacity(0.4))
      .frame(width: 44, height: 44)
      .overlay(
        RoundedRectangle(cornerRadius: 6).stroke(.white.opacity(0.4), lineWidth: 1)
      )
  }

  private var shutterButton: some View {
    Button {
      captureTrigger &+= 1
    } label: {
      ZStack {
        Circle().stroke(.white, lineWidth: 4).frame(width: 72, height: 72)
        Circle().fill(.white).frame(width: 60, height: 60)
      }
    }
    .buttonStyle(.plain)
  }

  private var flipButton: some View {
    Button {
      withAnimation(.snappy) { isFrontCamera.toggle() }
    } label: {
      Image(systemName: "arrow.triangle.2.circlepath.camera.fill")
        .font(.title3)
        .foregroundStyle(.white)
        .frame(width: 44, height: 44)
        .background(Circle().fill(.gray.opacity(0.35)))
    }
  }
}
