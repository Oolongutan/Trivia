//
//  TriviaApp.swift
//  Trivia
//
//  Created by Matt Erdahl on 11/9/25.
//

import SwiftUI

@main
struct TriviaApp: App {
    
    @StateObject var trivia = TriviaViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(trivia)
        }
    }
}
