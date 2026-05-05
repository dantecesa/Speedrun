import SwiftUI

struct ModePicker: View {
  @Binding var selected: CameraMode

  private let itemWidth: CGFloat = 80

  var body: some View {
    GeometryReader { proxy in
      let centerX = proxy.size.width / 2

      ScrollViewReader { reader in
        ScrollView(.horizontal, showsIndicators: false) {
          HStack(spacing: 0) {
            ForEach(CameraMode.allCases) { mode in
              Button {
                withAnimation(.snappy) {
                  selected = mode
                  reader.scrollTo(mode.id, anchor: .center)
                }
              } label: {
                Text(mode.rawValue)
                  .font(.system(size: 12, weight: .semibold))
                  .foregroundStyle(mode == selected ? .yellow : .white)
                  .frame(width: itemWidth)
              }
              .id(mode.id)
            }
          }
          .padding(.horizontal, centerX - itemWidth / 2)
        }
        .onAppear {
          reader.scrollTo(selected.id, anchor: .center)
        }
      }
    }
    .frame(height: 32)
  }
}
