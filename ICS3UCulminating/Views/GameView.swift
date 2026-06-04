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
            HStack(spacing: 20) {
                
                // Show Previous Card if it exists
                if let prev = viewModel.previousCard {
                    VStack {
                        Text("Was:")
                            .font(.caption)
                        Text(prev.rankName)
                            .font(.headline)
                        Text(prev.suit)
                            .font(.caption)
                    }
                    .padding()
                    .background(Color.red.opacity(0.05))
                    .cornerRadius(10)
                }
                
                if let card = viewModel.currentCard {
                    VStack {
                        Text(card.rankName)
                            .font(.system(size: 60, weight: .bold))
                        Text("of")
                            .font(.title3)
                        Text(card.suit)
                            .font(.title)
                    }
                    .padding()
                    .frame(minWidth: 150)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(20)
                } else {
                    Text("No card drawn yet")
                }
            }
            
            Spacer()
            
            // Result Feedback
            // We give this a fixed height so the buttons don't move when the text changes
            VStack {
                Text(viewModel.feedback)
                    .font(.headline)
                    .multilineTextAlignment(.center)
                    .padding()
                    .foregroundColor(viewModel.feedback.contains("Correct") ? .green : .primary)
            }
            .frame(height: 80) // This keeps the layout stable
            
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
