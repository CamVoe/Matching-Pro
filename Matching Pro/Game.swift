import SwiftUI
struct Game: View {
    @State private var player1Score = 0
    @State private var player2Score = 0
    @State private var isPlayer1Turn = true
    @State private var randomCardNumbers = [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9]
    @State private var isCardFaceUp = Array(repeating: false, count: 18)
    var body: some View {
        ZStack {
            Color.pink
                .ignoresSafeArea()
            VStack {
                HStack {
                    Text("Player 1: \(player1Score)")
                    Spacer()
                    Text("Player 2: \(player2Score)")
                }
                .font(.system(size: 20))
                .bold()
                .padding(.top, 10)
                .padding(.horizontal, 30)
                LazyVGrid(columns: Array(repeating: GridItem(.fixed(100), spacing: 12), count: 3), spacing: 12) {
                    ForEach(randomCardNumbers.indices, id: \.self) { index in
                        ZStack {
                            if isCardFaceUp[index] {
                                Color.white
                                Text("\(randomCardNumbers[index])")
                                    .font(.largeTitle)
                                    .bold()
                                    .foregroundColor(.pink)
                                }
                            else {
                                Color.green
                                    .font(.largeTitle)
                                    .bold()
                                    .foregroundColor(.white)
                            }
                        }
                        .frame(width: 100, height: 120)
                        .cornerRadius(30)
                        .onTapGesture {
                            isCardFaceUp[index].toggle()
                        }
                    }
                }
                .padding(.horizontal)
            }
        }
        .onAppear {
            randomizeCards()
        }
    }
    func randomizeCards() {
        randomCardNumbers.shuffle()
        isCardFaceUp = Array(repeating: false, count: 18)
    }
}

#Preview {
    Game()
}
