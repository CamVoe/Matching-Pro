import SwiftUI

struct Game: View {

    /****************************************
     * Variables used for the matching game
     ****************************************/

    // Keeps track of each player's score
    @State private var player1Score = 0
    @State private var player2Score = 0

    // Keeps track of whose turn it is
    @State private var isPlayer1Turn = true

    // Creates 18 cards with 9 matching pairs
    @State private var randomCardNumbers = [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9]

    // Keeps track of the two cards selected
    @State private var firstCardIndex: Int? = nil
    @State private var secondCardIndex: Int? = nil
    // the Int? means that the variable does not always have to be assigned to anything
    
    // Keeps track of which cards have been matched
    @State private var isCardMatched = Array(repeating: false, count: 18)

    // Checks if the game is over
    @State private var gameOver = false

    var body: some View {
        ZStack {

            // Creates the pink background
            Color.pink
                .ignoresSafeArea()

            VStack {

                /****************************************
                 * Displays both players' scores
                 ****************************************/

                HStack {
                    Text("Player 1: \(player1Score)")
                    Spacer()
                    Text("Player 2: \(player2Score)")
                }
                .font(.system(size: 20))
                .bold()
                .padding(.top, 10)
                .padding(.horizontal, 30)

                /****************************************
                 * Displays the winner when the game ends
                 ****************************************/

                if gameOver {
                    Text("Game Over!")
                        .font(.largeTitle)
                        .bold()
                        .padding(.top, 150)

                    // Checks if Player 1 has the higher score
                    if player1Score > player2Score {
                        Text("Player 1 Wins!")
                            .font(.title)
                            .bold()
                            .padding()
                    }

                    // Displays Player 2 as the winner
                    else {
                        Text("Player 2 Wins!")
                            .font(.title)
                            .bold()
                            .padding()
                    }

                    /****************************************
                     * Allows the players to restart the game
                     ****************************************/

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

                /****************************************
                 * Displays whose turn it is
                 ****************************************/

                else if isPlayer1Turn {
                    Text("Player 1's Turn")
                        .bold()
                }
                else {
                    Text("Player 2's Turn")
                        .bold()
                }

                /****************************************
                 * Creates the grid of 18 cards
                 ****************************************/

                LazyVGrid(columns: Array(repeating: GridItem(.fixed(100), spacing: 12), count: 3), spacing: 12) {

                    // Goes through every card in the array
                    ForEach(randomCardNumbers.indices, id: \.self) { index in

                        ZStack {

                            // Makes the card disappear when matched
                            if isCardMatched[index] {
                                Color.clear
                            }

                            // Shows the number when a card is selected
                            else if index == firstCardIndex || index == secondCardIndex {
                                Color.white

                                Text("\(randomCardNumbers[index])")
                                    .font(.largeTitle)
                                    .bold()
                                    .foregroundColor(.pink)

                                    // Keeps the number facing the correct way
                                    .rotation3DEffect(
                                        .degrees(180),
                                        axis: (x: 0, y: 1, z: 0)
                                    )
                            }

                            // Shows the green side of an unselected card
                            else {
                                Color.green
                            }
                        }

                        // Sets the size and shape of each card
                        .frame(width: 100, height: 120)
                        .cornerRadius(30)

                        // Creates the card flipping effect
                        .rotation3DEffect(
                            .degrees(cardRotation(index: index)),
                            axis: (x: 0, y: 1, z: 0)
                        )

                        // Allows the player to select a card by tapping it
                        .onTapGesture {
                            tapCard(index: index)
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 60) // adds padding to the sides and bottom only
            }
        }
        .onAppear {
            randomizeCards() // when the cards appear it runs the randomizeCards function
        }
    }
    func tapCard(index: Int) {
        if gameOver || secondCardIndex != nil || isCardMatched[index] || index == firstCardIndex {
            return
        }
        withAnimation {
            if firstCardIndex == nil { // checks if the first index card is flipped
                firstCardIndex = index
            }
            else {
                secondCardIndex = index
            }
        }
        if secondCardIndex != nil {
            Task {
                try? await Task.sleep(for: .seconds(0.5)) // keeps the cards flipped over so the number faces up for .5s. The code waits without freezing everything else
                withAnimation {
                    if let first = firstCardIndex {
                        if let second = secondCardIndex {
                            if randomCardNumbers[first] == randomCardNumbers[second] { // checks if the two flipped cards match
                                isCardMatched[first] = true
                                isCardMatched[second] = true
                                if isPlayer1Turn {
                                    player1Score += 1
                                }
                                else {
                                    player2Score += 1
                                } // adds the +1 score depending on whos turn it is
                            }
                            else {
                                isPlayer1Turn.toggle() // changes whos turn it is
                            }
                        }
                    }
                    firstCardIndex = nil
                    secondCardIndex = nil // resets the flipped card variabl
                    if player1Score + player2Score == 9 { // checks if all the cards are flipped (18 cards = 9 pairs = 9 total points per game)
                        gameOver = true
                    }
                }
            }
        }
    }
    func randomizeCards() { // function randomizes the cards but it also doubles as a full reset function
        randomCardNumbers.shuffle()
        isCardMatched = Array(repeating: false, count: 18)
        firstCardIndex = nil
        secondCardIndex = nil
        isPlayer1Turn = true
        player1Score = 0
        player2Score = 0
        gameOver = false
    }
    func cardRotation(index: Int) -> Double { // flips the card 180 degrees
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
