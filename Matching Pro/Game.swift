import SwiftUI
struct Game: View {
    @State private var player1Score = 0
    @State private var player2Score = 0
    @State private var isPlayer1Turn = true
    @State private var randomCardNumbers = [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9]
    @State private var firstCardIndex: Int? = nil
    @State private var secondCardIndex: Int? = nil
    @State private var isCardMatched = Array(repeating: false, count: 18)
    @State private var gameOver = false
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
                if gameOver {
                    Text("Game Over!")
                        .font(.largeTitle)
                        .bold()
                        .padding(.top, 150)

                    if player1Score > player2Score {
                        Text("Player 1 Wins!")
                            .font(.title)
                            .bold()
                            .padding()
                    }
                    else {
                        Text("Player 2 Wins!")
                            .font(.title)
                            .bold()
                            .padding()
                    }
                    Button("Play Again") {
                        randomizeCards()
                    }
                    .font(.title)
                    .bold()
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.green)
                    .cornerRadius(15)
                }
                else if isPlayer1Turn {
                    Text("Player 1's Turn")
                        .bold()
                }
                else {
                    Text("Player 2's Turn")
                        .bold()
                }
                LazyVGrid(columns: Array(repeating: GridItem(.fixed(100), spacing: 12), count: 3), spacing: 12) {
                    ForEach(randomCardNumbers.indices, id: \.self) { index in
                        ZStack {
                            if isCardMatched[index] {
                                Color.clear
                            }
                            else if index == firstCardIndex || index == secondCardIndex {
                                Color.white
                                Text("\(randomCardNumbers[index])")
                                    .font(.largeTitle)
                                    .bold()
                                    .foregroundColor(.pink)
                                    .rotation3DEffect(
                                        .degrees(180),
                                        axis: (x: 0, y: 1, z: 0)
                                    )
                            }
                            else {
                                Color.green
                            }
                        }
                        .frame(width: 100, height: 120)
                        .cornerRadius(30)
                        .rotation3DEffect(
                            .degrees(cardRotation(index: index)),
                            axis: (x: 0, y: 1, z: 0)
                        )
                        .onTapGesture {
                            tapCard(index: index)
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 60)
            }
        }
        .onAppear {
            randomizeCards()
        }
    }
    func tapCard(index: Int) {
        if gameOver || secondCardIndex != nil || isCardMatched[index] || index == firstCardIndex {
            return
        }
        withAnimation {
            if firstCardIndex == nil {
                firstCardIndex = index
            }
            else {
                secondCardIndex = index
            }
        }
        if secondCardIndex != nil {
            Task {
                try? await Task.sleep(for: .seconds(0.5))
                withAnimation {
                    if let first = firstCardIndex {
                        if let second = secondCardIndex {
                            if randomCardNumbers[first] == randomCardNumbers[second] {
                                isCardMatched[first] = true
                                isCardMatched[second] = true
                                if isPlayer1Turn {
                                    player1Score += 1
                                }
                                else {
                                    player2Score += 1
                                }
                            }
                            else {
                                isPlayer1Turn.toggle()
                            }
                        }
                    }
                    firstCardIndex = nil
                    secondCardIndex = nil
                    if player1Score + player2Score == 9 {
                        gameOver = true
                    }
                }
            }
        }
    }
    func randomizeCards() {
        randomCardNumbers.shuffle()
        isCardMatched = Array(repeating: false, count: 18)
        firstCardIndex = nil
        secondCardIndex = nil
        isPlayer1Turn = true
        player1Score = 0
        player2Score = 0
        gameOver = false
    }
    func cardRotation(index: Int) -> Double {
        if index == firstCardIndex || index == secondCardIndex {
            return 180
        }
        else {
            return 0
        }
    }
}
#Preview {
    ContentView()
}
