import SwiftUI

struct TopControlsBar: View {
  @Binding var flashOn: Bool
  @Binding var liveOn: Bool

  var body: some View {
    HStack {
      iconButton(systemName: flashOn ? "bolt.fill" : "bolt.slash.fill") {
        flashOn.toggle()
      }
      Spacer()
      iconButton(systemName: "livephoto") {
        liveOn.toggle()
      }
      .foregroundStyle(liveOn ? .yellow : .white)
      Spacer()
      Text("RAW")
        .font(.system(size: 13, weight: .semibold))
        .foregroundStyle(.white)
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .overlay(
          RoundedRectangle(cornerRadius: 4)
            .stroke(.white, lineWidth: 1.2)
        )
      Spacer()
      iconButton(systemName: "timer") {}
      Spacer()
      iconButton(systemName: "camera.filters") {}
      Spacer()
      iconButton(systemName: "chevron.up") {}
    }
    .frame(height: 32)
  }

  private func iconButton(systemName: String, action: @escaping () -> Void) -> some View {
    Button(action: action) {
      Image(systemName: systemName)
        .font(.system(size: 17, weight: .medium))
        .frame(width: 32, height: 32)
    }
    .foregroundStyle(.white)
  }
}
