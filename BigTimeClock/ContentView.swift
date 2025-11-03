import SwiftUI

struct ContentView: View {
    @State private var currentTime = Date()

    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Black background
                Color.black
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    // Time display
                    Text(timeString)
                        .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.25, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .minimumScaleFactor(0.5)
                        .lineLimit(1)

                    // Optional: smaller seconds display
                    Text(secondsString)
                        .font(.system(size: min(geometry.size.width, geometry.size.height) * 0.15, weight: .light, design: .rounded))
                        .foregroundColor(.gray)
                        .padding(.top, 20)
                }
                .padding()
            }
        }
        .onReceive(timer) { _ in
            currentTime = Date()
        }
        .statusBar(hidden: true)
        .persistentSystemOverlays(.hidden)
    }

    var timeString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: currentTime)
    }

    var secondsString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "ss"
        return formatter.string(from: currentTime)
    }
}

#Preview {
    ContentView()
}
