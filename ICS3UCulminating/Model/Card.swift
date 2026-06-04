//
//  Card.swift
//  ICS3UCulminating
//
//  Created by Gemini on 2026-06-01.
//

import SwiftUI

// MODEL
struct Card: Identifiable {
    
    // MARK: - Stored properties
    let id: UUID = UUID()
    
    // The name of the rank (e.g. "Ace", "Two", "King")
    let rankName: String
    
    // The suit of the card (e.g. "Hearts", "Spades")
    let suit: String
    
    // The numerical value for comparison (e.g. 14 for Ace, 13 for King)
    let rankValue: Int
    
    // MARK: - Computed properties
    
    // A gate that returns the correct emoji symbol for the suit
    var suitSymbol: String {
        if suit == "Spades" {
            return "♠️"
        } else if suit == "Hearts" {
            return "❤️"
        } else if suit == "Diamonds" {
            return "♦️"
        } else {
            return "♣️"
        }
    }
    
    // A gate that returns the correct color for the suit
    var suitColor: Color {
        if suit == "Hearts" || suit == "Diamonds" {
            return .red
        } else {
            return .black
        }
    }
    
    // MARK: - Functions
}
// MARK: - Spades
let aceOfSpades = Card(rankName: "Ace", suit: "Spades", rankValue: 14)
let kingOfSpades = Card(rankName: "King", suit: "Spades", rankValue: 13)
let queenOfSpades = Card(rankName: "Queen", suit: "Spades", rankValue: 12)
let jackOfSpades = Card(rankName: "Jack", suit: "Spades", rankValue: 11)
let tenOfSpades = Card(rankName: "Ten", suit: "Spades", rankValue: 10)
let nineOfSpades = Card(rankName: "Nine", suit: "Spades", rankValue: 9)
let eightOfSpades = Card(rankName: "Eight", suit: "Spades", rankValue: 8)
let sevenOfSpades = Card(rankName: "Seven", suit: "Spades", rankValue: 7)
let sixOfSpades = Card(rankName: "Six", suit: "Spades", rankValue: 6)
let fiveOfSpades = Card(rankName: "Five", suit: "Spades", rankValue: 5)
let fourOfSpades = Card(rankName: "Four", suit: "Spades", rankValue: 4)
let threeOfSpades = Card(rankName: "Three", suit: "Spades", rankValue: 3)
let twoOfSpades = Card(rankName: "Two", suit: "Spades", rankValue: 2)

// MARK: - Hearts
let aceOfHearts = Card(rankName: "Ace", suit: "Hearts", rankValue: 14)
let kingOfHearts = Card(rankName: "King", suit: "Hearts", rankValue: 13)
let queenOfHearts = Card(rankName: "Queen", suit: "Hearts", rankValue: 12)
let jackOfHearts = Card(rankName: "Jack", suit: "Hearts", rankValue: 11)
let tenOfHearts = Card(rankName: "Ten", suit: "Hearts", rankValue: 10)
let nineOfHearts = Card(rankName: "Nine", suit: "Hearts", rankValue: 9)
let eightOfHearts = Card(rankName: "Eight", suit: "Hearts", rankValue: 8)
let sevenOfHearts = Card(rankName: "Seven", suit: "Hearts", rankValue: 7)
let sixOfHearts = Card(rankName: "Six", suit: "Hearts", rankValue: 6)
let fiveOfHearts = Card(rankName: "Five", suit: "Hearts", rankValue: 5)
let fourOfHearts = Card(rankName: "Four", suit: "Hearts", rankValue: 4)
let threeOfHearts = Card(rankName: "Three", suit: "Hearts", rankValue: 3)
let twoOfHearts = Card(rankName: "Two", suit: "Hearts", rankValue: 2)

// MARK: - Diamonds
let aceOfDiamonds = Card(rankName: "Ace", suit: "Diamonds", rankValue: 14)
let kingOfDiamonds = Card(rankName: "King", suit: "Diamonds", rankValue: 13)
let queenOfDiamonds = Card(rankName: "Queen", suit: "Diamonds", rankValue: 12)
let jackOfDiamonds = Card(rankName: "Jack", suit: "Diamonds", rankValue: 11)
let tenOfDiamonds = Card(rankName: "Ten", suit: "Diamonds", rankValue: 10)
let nineOfDiamonds = Card(rankName: "Nine", suit: "Diamonds", rankValue: 9)
let eightOfDiamonds = Card(rankName: "Eight", suit: "Diamonds", rankValue: 8)
let sevenOfDiamonds = Card(rankName: "Seven", suit: "Diamonds", rankValue: 7)
let sixOfDiamonds = Card(rankName: "Six", suit: "Diamonds", rankValue: 6)
let fiveOfDiamonds = Card(rankName: "Five", suit: "Diamonds", rankValue: 5)
let fourOfDiamonds = Card(rankName: "Four", suit: "Diamonds", rankValue: 4)
let threeOfDiamonds = Card(rankName: "Three", suit: "Diamonds", rankValue: 3)
let twoOfDiamonds = Card(rankName: "Two", suit: "Diamonds", rankValue: 2)

// MARK: - Clubs
let aceOfClubs = Card(rankName: "Ace", suit: "Clubs", rankValue: 14)
let kingOfClubs = Card(rankName: "King", suit: "Clubs", rankValue: 13)
let queenOfClubs = Card(rankName: "Queen", suit: "Clubs", rankValue: 12)
let jackOfClubs = Card(rankName: "Jack", suit: "Clubs", rankValue: 11)
let tenOfClubs = Card(rankName: "Ten", suit: "Clubs", rankValue: 10)
let nineOfClubs = Card(rankName: "Nine", suit: "Clubs", rankValue: 9)
let eightOfClubs = Card(rankName: "Eight", suit: "Clubs", rankValue: 8)
let sevenOfClubs = Card(rankName: "Seven", suit: "Clubs", rankValue: 7)
let sixOfClubs = Card(rankName: "Six", suit: "Clubs", rankValue: 6)
let fiveOfClubs = Card(rankName: "Five", suit: "Clubs", rankValue: 5)
let fourOfClubs = Card(rankName: "Four", suit: "Clubs", rankValue: 4)
let threeOfClubs = Card(rankName: "Three", suit: "Clubs", rankValue: 3)
let twoOfClubs = Card(rankName: "Two", suit: "Clubs", rankValue: 2)

// MARK: - Entire Deck
let exampleDeck: [Card] = [
    aceOfSpades, kingOfSpades, queenOfSpades, jackOfSpades, tenOfSpades, nineOfSpades, eightOfSpades, sevenOfSpades, sixOfSpades, fiveOfSpades, fourOfSpades, threeOfSpades, twoOfSpades,
    aceOfHearts, kingOfHearts, queenOfHearts, jackOfHearts, tenOfHearts, nineOfHearts, eightOfHearts, sevenOfHearts, sixOfHearts, fiveOfHearts, fourOfHearts, threeOfHearts, twoOfHearts,
    aceOfDiamonds, kingOfDiamonds, queenOfDiamonds, jackOfDiamonds, tenOfDiamonds, nineOfDiamonds, eightOfDiamonds, sevenOfDiamonds, sixOfDiamonds, fiveOfDiamonds, fourOfDiamonds, threeOfDiamonds, twoOfDiamonds,
    aceOfClubs, kingOfClubs, queenOfClubs, jackOfClubs, tenOfClubs, nineOfClubs, eightOfClubs, sevenOfClubs, sixOfClubs, fiveOfClubs, fourOfClubs, threeOfClubs, twoOfClubs
]


