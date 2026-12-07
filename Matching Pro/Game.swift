import SwiftUI
struct Game: View {
    @State var player1Score = 0
    @State var player2Score = 0
    @State private var moves = ["", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""]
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
