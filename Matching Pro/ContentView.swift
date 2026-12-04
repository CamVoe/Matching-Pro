import SwiftUI
struct ContentView: View {
    var body: some View {
        ZStack {
            Color.pink
                .ignoresSafeArea()
            VStack {
                Text("Matching pro")
                    .bold()
                    .font(.system(size: 50))
                Text("By Gio and Cam")
                    .padding(.bottom, 180)
                Text("Play")
                    .font(.system(size: 70))
                    .bold()
                    .padding(.bottom, 50)
                    .onTapGesture {
                    }
                Text("How to play")
                    .font(.system(size: 50))
                    .bold()
                Spacer()
            }
        }
    }
}
#Preview {
    ContentView()
}
