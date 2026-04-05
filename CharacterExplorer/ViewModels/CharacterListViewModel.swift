//
//  CharacterListViewModel.swift
//  CharacterExplorer
//
//  Created by Alex McCord on 4/5/26.
//
import Combine
import Foundation

@MainActor
class CharacterListViewModel: ObservableObject {
    @Published var characters: [Character] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let apiService = APIService()

    func loadCharacters() async {
        isLoading = true
        errorMessage = nil

        do {
            characters = try await apiService.fetchCharacters()
        } catch {
            errorMessage = "Failed to load characters: \(error.localizedDescription)"
        }

        isLoading = false
    }
}
