import SwiftUI

struct BottomControlsBar: View {
  @Binding var capturePulse: Int

  var body: some View {
    HStack {
      RoundedRectangle(cornerRadius: 6)
        .fill(.gray.opacity(0.4))
        .frame(width: 48, height: 48)
        .overlay(
          RoundedRectangle(cornerRadius: 6)
            .stroke(.white.opacity(0.3), lineWidth: 1)
        )

      Spacer()

      ShutterButton {
        capturePulse += 1
      }

      Spacer()

      Button {
      } label: {
        Image(systemName: "arrow.triangle.2.circlepath.camera.fill")
          .font(.system(size: 22, weight: .medium))
          .foregroundStyle(.white)
          .frame(width: 48, height: 48)
          .background(Circle().fill(Color(white: 0.18)))
      }
    }
    .sensoryFeedback(.impact(weight: .medium), trigger: capturePulse)
  }
}

struct ShutterButton: View {
  var action: () -> Void

  var body: some View {
    Button(action: action) {
      ZStack {
        Circle()
          .stroke(.white, lineWidth: 4)
          .frame(width: 72, height: 72)
        Circle()
          .fill(.white)
          .frame(width: 60, height: 60)
      }
    }
    .buttonStyle(.plain)
  }
}
