import SwiftUI
struct Game: View {
    @State private var player1Score = 0
    @State private var player2Score = 0
    @State private var moves = ["", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""]
    @State private var randomCardNumbers = [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9]
    @State private var card1 = 0
    @State private var card2 = 0
    @State private var card3 = 0
    @State private var card4 = 0
    @State private var card5 = 0
    @State private var card6 = 0
    @State private var card7 = 0
    @State private var card8 = 0
    @State private var card9 = 0
    @State private var card10 = 0
    @State private var card11 = 0
    @State private var card12 = 0
    @State private var card13 = 0
    @State private var card14 = 0
    @State private var card15 = 0
    @State private var card16 = 0
    @State private var card17 = 0
    @State private var card18 = 0
    var body: some View {
        ZStack {
            Color.pink
                .ignoresSafeArea()
            VStack {
                Text("\(player1Score)")
                LazyVGrid(columns: Array(repeating: GridItem(.fixed(120)), count: 3)) {
                    ForEach(0..<18, id: \.self) { index in
                        ZStack {
                            Color.green
                            Color.white.opacity(moves[index] == "" ? 1 : 0)
                            Text(moves[index])
                                .font(.largeTitle)
                                .foregroundColor(.white)
                        }
                        .frame(width: 100, height: 120)
                        .cornerRadius(30)
                        .onTapGesture {
                            withAnimation {
                                if moves[index] == "" {
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
#Preview {
    Game()
}
