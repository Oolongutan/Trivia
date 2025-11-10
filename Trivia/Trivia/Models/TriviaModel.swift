//
//  TriviaModel.swift
//  Trivia
//
//  Created by Matt Erdahl on 11/9/25.
//

import Foundation

struct TriviaModel : Codable, Identifiable {
    var id : String
    var type : String
    var difficulty : String
    var category : String
    var question : String
    var correct_answer : String
    var incorrect_answers : [String]
    }
