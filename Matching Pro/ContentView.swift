import SwiftUI
struct ContentView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color.pink
                    .ignoresSafeArea()
                VStack {
                    Text("Matching pro")
                        .bold()
                        .font(.system(size: 50))
                    Text("By Gio and Cam")
                        .padding(.bottom, 180)
                    NavigationLink(destination: Game()) {
                        Text("Play")
                            .font(.system(size: 70))
                            .bold()
                            .padding(.bottom, 50)
                            .foregroundColor(.primary)
                    }
                    NavigationLink(destination: HowToPlay()) {
                        Text("How to play")
                            .font(.system(size: 50))
                            .bold()
                            .foregroundColor(.primary)
                    }
                    Spacer()
                }
            }
        }
    }
}
#Preview {
    ContentView()
}
