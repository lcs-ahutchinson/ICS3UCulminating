//
//  GameView.swift
//  ICS3UCulminating
//
//  Created by Gemini on 2026-06-01.
//

import SwiftUI

// VIEW
struct GameView: View {
    
    // MARK: - Stored properties
    
    // Access the "Brain" of the game
    @State var viewModel: GameViewModel = GameViewModel()
    
    // MARK: - Computed properties
    var body: some View {
        VStack(spacing: 40) {
            
            // Score Display
            Text("Score: \(viewModel.score)")
                .font(.largeTitle)
            
            Spacer()
            
            // Card Display Gate
            // If there is a current card, show it. If not, show a message.
            if let card = viewModel.currentCard {
                VStack {
                    Text(card.rankName)
                        .font(.system(size: 80, weight: .bold))
                    Text("of")
                        .font(.title)
                    Text(card.suit)
                        .font(.largeTitle)
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(20)
            } else {
                Text("No card drawn yet")
            }
            
            Spacer()
            
            // Buttons
            HStack(spacing: 50) {
                
                // Lower Button
                Button(action: {
                    viewModel.processGuess(guessWasHigher: false)
                }) {
                    VStack {
                        Image(systemName: "arrow.down.circle.fill")
                            .resizable()
                            .frame(width: 60, height: 60)
                        Text("Lower")
                            .fontWeight(.bold)
                    }
                }
                .foregroundColor(.red)
                
                // Higher Button
                Button(action: {
                    viewModel.processGuess(guessWasHigher: true)
                }) {
                    VStack {
                        Image(systemName: "arrow.up.circle.fill")
                            .resizable()
                            .frame(width: 60, height: 60)
                        Text("Higher")
                            .fontWeight(.bold)
                    }
                }
                .foregroundColor(.green)
            }
            
            // Reset Button
            Button("Reset Game") {
                viewModel.resetGame()
                viewModel.drawCard()
            }
            .padding(.top, 20)
            
        }
        .padding()
    }
}

#Preview {
    GameView()
}
