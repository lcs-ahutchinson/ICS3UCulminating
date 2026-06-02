//
//  GameViewModel.swift
//  ICS3UCulminating
//
//  Created by Gemini on 2026-06-01.
//

import Foundation

// VIEW MODEL
@Observable
class GameViewModel {
    
    // MARK: - Stored properties
    
    // The list of cards that haven't been played yet
    var deck: [Card] = exampleDeck
    
    // The card currently being shown on the screen
    var currentCard: Card?
    
    // The player's score
    var score: Int = 0
    
    // MARK: - Computed properties
    
    // MARK: - Initializers
    init() {
        resetGame()
        drawCard()
    }
    
    // MARK: - Functions
    func resetGame() {
        deck = exampleDeck //resets deck
        deck.shuffle() // shuffles deck
        score = 0 // resets score
    }
    
    func drawCard() {
        // GATE: Check if the deck is NOT empty
        if deck.isEmpty == false {
            // Take the last card from the array and show it
            currentCard = deck.removeLast()
        } else {
            // If the deck is empty, reset the game automatically
            resetGame()
            currentCard = deck.removeLast()
        }
    }
    
    // This function processes the player's guess
    func processGuess(guessWasHigher: Bool) {
        
        // 1. Save the old card's value so we can compare it
        // The ?? 0 is a safety gate in case currentCard is nil
        let oldCardValue: Int = currentCard?.rankValue ?? 0
        
        // 2. Draw the new card from the deck
        drawCard()
        
        // 3. Get the new card's value
        let newCardValue: Int = currentCard?.rankValue ?? 0
        
        // 4. THE BIG LOGIC GATE
        // Check if the guess was correct
        if guessWasHigher == true && newCardValue > oldCardValue {
            
            // Correct! It was higher.
            score = score + 1
            
        } else if guessWasHigher == false && newCardValue < oldCardValue {
            
            // Correct! It was lower.
            score = score + 1
            
        } else {
            
            // Wrong! Game Over.
            // For now, we just reset the score.
            score = 0
            
        }
    }
}
