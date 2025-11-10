//
//  AnswerView.swift
//  Trivia
//
//  Created by Matt Erdahl on 11/9/25.
//

import SwiftUI

struct AnswerView: View {
    
    var result : TriviaModel
    var correct : Bool
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 15) {
                Text(result.question)
                    .font(.largeTitle)
                Spacer()
                
                if (correct) {
                    ZStack {
                        Rectangle()
                            .fill(Color.green.opacity(0.3))
                            .frame(maxWidth: .infinity, maxHeight: 150)
                        VStack {
                            Text("You answered correctly!")
                                .padding(.horizontal)
                                .bold()
                            Text(result.correct_answer)
                                .padding(.horizontal)
                        }
                    }
                    Spacer()
                    Text("Incorrect Answers:")
                        .padding(.horizontal)
                        .bold()
                    ForEach(result.incorrect_answers, id: \.self) {answer in
                        Text(answer)
                            .padding(.horizontal)
                    }
                } else {
                    ZStack {
                        Rectangle()
                            .fill(Color.red.opacity(0.3))
                            .frame(maxWidth: .infinity, maxHeight: 150)
                        VStack {
                            Text("Good try, the correct answer is:")
                                .padding(.horizontal)
                                .bold()
                            Text(result.correct_answer)
                                .padding(.horizontal)
                        }
                    }
                    Spacer()
                    Text("Incorrect Answers:")
                        .padding(.horizontal)
                        .bold()
                    ForEach(result.incorrect_answers, id: \.self) {answer in
                        Text(answer)
                            .padding(.horizontal)
                    }
                }
            }
        }
    }
}

#Preview {
    AnswerView(result: TriviaModel(
        id: "1",
        type: "multiple",
        difficulty : "hard",
        category : "General Knowledge",
        question : "The Quadrangularis Reversum is best described as which of the following?",
        correct_answer : "A percussion instrument",
        incorrect_answers : ["A building in Oxford University", "A chess move", "A geometric theorem"]), correct: true
    )
}
