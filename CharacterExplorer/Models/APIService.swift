//
//  APIService.swift
//  CharacterExplorer
//
//  Created by Alex McCord on 4/5/26.
//

import Foundation

class APIService {
    func fetchCharacters() async throws -> [Character] {
        guard let url = URL(string: "https://rickandmortyapi.com/api/character") else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared.data(from: url)
        let decoded = try JSONDecoder().decode(APIResponse.self, from: data)
        return decoded.results
    }
}
