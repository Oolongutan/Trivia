//
//  ContentView.swift
//  Trivia
//
//  Created by Matt Erdahl on 11/9/25.
//

import SwiftUI

struct ContentView: View {
    
    let categoryOptions: [String] = [
        "General Knowledge", "Entertainment: Books",
        "Entertainment: Video Games", "Mythology", "History", "Geography"
    ]
    
    @State var selectedCat = "General Knowledge"
    
    var body: some View {
        NavigationStack {
            Spacer()
            VStack(spacing : 0) {
                ZStack {
                    Rectangle()
                        .fill(Color.green.opacity(0.3))
                        .frame(maxWidth: .infinity, maxHeight: 150)
                    
                    Text("Choose a category to receive 10 trivia questions in that category:")
                        .padding(.horizontal, 32)
                        .bold()
                }
                Picker("Select a Category", selection: $selectedCat) {
                    ForEach(categoryOptions, id: \.self) { cat in
                        Text(cat).tag(cat)}
                }
                .pickerStyle(.wheel)
                
                NavigationLink(destination: QuestionView(categoryIn: selectedCat)) {
                    Text("Get Questions")
                        .font(.headline)
                        .frame(maxWidth: .infinity, minHeight: 50)
                        .background(Color.blue)
                        .foregroundStyle(.white)
                        .padding(.horizontal)
                }
            }
            .navigationTitle("Categories")
            Spacer()
        }
    }
}

#Preview {
    ContentView()
}
