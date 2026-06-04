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
    
    // The card that was shown BEFORE the current one
    var previousCard: Card?
    
    // The player's score
    var score: Int = 0
    
    // A message to show the player the result of their last guess
    var feedback: String = ""
    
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
        feedback = "Guess higher or lower!" // Reset feedback message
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
        
        // 1. Save the old card as the "previous" card
        previousCard = currentCard
        
        // 2. Save the old card's info so we can describe it in feedback
        let oldCardName: String = previousCard?.rankName ?? "Unknown"
        let oldCardValue: Int = previousCard?.rankValue ?? 0
        
        // 3. Draw the new card from the deck
        drawCard()
        
        // 4. Get the new card's info
        let newCardName: String = currentCard?.rankName ?? "Unknown"
        let newCardSuit: String = currentCard?.suit ?? "Unknown"
        let newCardValue: Int = currentCard?.rankValue ?? 0
        
        //        // 5. THE BIG LOGIC GATE
        //        // Check if the guess was correct
        //        if guessWasHigher == true && newCardValue > oldCardValue {
        //
        //            // Correct! It was higher.
        //            score = score + 1
        //            feedback = "Correct! The \(newCardName) of \(newCardSuit) is higher than the \(oldCardName)."
        //
        //        } else if guessWasHigher == false && newCardValue < oldCardValue {
        //
        //            // Correct! It was lower.
        //            score = score + 1
        //            feedback = "Correct! The \(newCardName) of \(newCardSuit) is lower than the \(oldCardName)."
        //
        //        } else if newCardValue == oldCardValue {
        //
        //            // It was a tie!
        //            feedback = "It's a tie! Both were \(newCardName)s. No points."
        //
        //        } else {
        //
        //            // Wrong! Game Over.
        //            score = 0
        //            feedback = "Wrong! The \(newCardName) of \(newCardSuit) was not what you guessed."
        //
        //        }
        //    }
        //}
        
        // 4. THE BIG LOGIC GATE
        if guessWasHigher == true && newCardValue > oldCardValue {
            // Correct Higher
            score = score + 1
            feedback = "Correct! The \(newCardName) is higher than the \(oldCardName)."
            
        } else if guessWasHigher == false && newCardValue < oldCardValue {
            // Correct Lower
            score = score + 1
            feedback = "Correct! The \(newCardName) is lower than the \(oldCardName)."
            
        } else if newCardValue == oldCardValue {
            // Tie
            feedback = "It's a tie! Both were \(newCardName)s. No points."
            
        } else if guessWasHigher == true {
            // WRONG - You guessed higher, but it was actually lower
            score = 0
            feedback = "Wrong! You guessed higher, but the \(newCardName) is actually lower."
            
        } else {
            // WRONG - You guessed lower, but it was actually higher
            score = 0
            feedback = "Wrong! You guess"
        }
    }
}
