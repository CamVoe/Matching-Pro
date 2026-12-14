import SwiftUI
struct ContentView: View {
    var body: some View {
        NavigationStack { // allows for the navigationlinks to work
            ZStack { // ZStack allows for the text and buttons to layer over the pink background
                Color.pink
                    .ignoresSafeArea() // allows the pink background to go to the very bottom and top of the screen
                VStack {
                    Text("Matching pro")
                        .bold()
                        .font(.system(size: 50))
                    Text("By Gio and Cam")
                        .padding(.bottom, 180) // applies padding but only to the bottom of the text
                    NavigationLink(destination: Game()) { // text that acts as a button, will open a page to the game
                        Text("Play")
                            .font(.system(size: 70))
                            .bold()
                            .padding(.bottom, 50)
                            .foregroundColor(.primary) // keeps the color black
                    }
                    NavigationLink(destination: HowToPlay()) { // same thing as the Game but for how to play
                        Text("How to play")
                            .font(.system(size: 50))
                            .bold()
                            .foregroundColor(.primary)
                    }
                    Spacer() // pushes everything to the top
                }
            }
        }
    }
}
#Preview {
    ContentView()
}
