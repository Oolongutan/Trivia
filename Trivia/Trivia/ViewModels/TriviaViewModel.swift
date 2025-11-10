//
//  TriviaViewModel.swift
//  Trivia
//
//  Created by user944782 on 11/9/25.
//

import Foundation
internal import Combine

class TriviaViewModel : ObservableObject {
    @Published var triviaResults : [TriviaModel] = []
    @Published var isLoading = false
    
    @MainActor
    func fetchTriviaResults(categoryIn: String) async {
        self.isLoading = true
        self.triviaResults.removeAll()
        let baseUrl = "https://opentdb.com/api.php"
        
        guard var components = URLComponents(string : baseUrl) else {return}
        components.queryItems = [
            URLQueryItem(name: "amount", value: "10"),
            URLQueryItem(name: "category", value: categoryIn),
            URLQueryItem(name: "type", value: "multiple")
        ]
        
        guard let url = components.url else {return}
        
        do {
            let (results, _) = try await URLSession.shared.data(from: url)
            let response = try JSONDecoder().decode(TriviaAPIResponse.self, from: results)
            
            self.triviaResults = response.results
            self.isLoading = false
        } catch {
            print(error)
            self.isLoading = false
        }
    }
    
    struct TriviaAPIResponse : Codable {
        let results : [TriviaModel]
    }
}
