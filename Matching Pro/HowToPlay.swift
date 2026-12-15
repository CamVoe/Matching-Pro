import SwiftUI
struct HowToPlay: View {
    var body: some View {
        ZStack {
            Color.pink
                .ignoresSafeArea()
            VStack {
                Text("How to play")
                    .font(.system(size:75))
                    .padding()
                Text("A matching card game is a memory game where the player tries to find pairs of identical cards At the beginning of the game all the cards are shuffled and placed face down The player selects two cards to flip over If the cards matchd they stay face up. If they do not match they flip back over and the player tries again. The goal is to remember where each card is located and match all the pairs in as few attempts as possible. Once all the cards are matched the player wins the game")
                    .font(.system(size: 28))
                    .multilineTextAlignment(.center) // makes the text go to the middle of the screen
                    .bold()
            } // simple how to play screen explaing how to play the matching game
        }
    }
}
#Preview {
    ContentView()
}
