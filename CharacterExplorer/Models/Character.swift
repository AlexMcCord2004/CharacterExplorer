//
//  Character.swift
//  CharacterExplorer
//
//  Created by Alex McCord on 4/5/26.
//

import Foundation

struct APIResponse: Codable {
    let results: [Character]
}

struct Character: Codable, Identifiable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let gender: String
    let image: String
    let origin: NamedResource
    let location: NamedResource
}

struct NamedResource: Codable {
    let name: String
}
