import SwiftUI

struct Viewfinder: View {
  var body: some View {
    GeometryReader { proxy in
      let width = proxy.size.width
      let height = width * 4 / 3

      ZStack {
        LinearGradient(
          colors: [
            Color(red: 0.45, green: 0.55, blue: 0.75),
            Color(red: 0.85, green: 0.65, blue: 0.45),
            Color(red: 0.55, green: 0.40, blue: 0.30)
          ],
          startPoint: .top,
          endPoint: .bottom
        )
        .frame(width: width, height: height)
      }
      .frame(width: width, height: height)
    }
    .aspectRatio(3.0 / 4.0, contentMode: .fit)
  }
}
