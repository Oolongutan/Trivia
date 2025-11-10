//
//  QuestionView.swift
//  Trivia
//
//  Created by Matt Erdahl on 11/9/25.
//

import SwiftUI

struct QuestionView: View {
    
    var categoryIn : String
    @EnvironmentObject var trivia : TriviaViewModel
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        
        ScrollView {
            Text("Good Luck!")
                .font(.headline)
                .padding()
            
            ForEach(trivia.triviaResults) {result in
                Text(result.question)
                    .bold()
                
                LazyVGrid(columns: columns, spacing: 10) {
                    NavigationLink(destination: AnswerView(result: result, correct: true)) {
                        Text(result.correct_answer)
                    }
                    NavigationLink(destination: AnswerView(result: result, correct: false)) {
                        ForEach(result.incorrect_answers, id: \.self) {answer in
                            Text(answer)
                        }
                    }
                }
            }
        }
            .task {
                await trivia.fetchTriviaResults(categoryIn: categoryIn)
            }
    }
}

#Preview {
    QuestionView(categoryIn: "General Knowledge")
    .environmentObject(TriviaViewModel())
}
