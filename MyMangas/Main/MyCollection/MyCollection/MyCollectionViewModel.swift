//
//  MyCollectionViewModel.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 25/7/25.
//

import SwiftUI

@Observable
final class MyCollectionViewModel {
    
    // LIST
    var section: MyCollectionSections = .reading
    @MainActor var collection: [MangaCollection] = [] { didSet { Task { await load() } }}
    var items: [Manga] = []
    var errorMessage = ""
    
    
    var repository: UserRepository
    init(with repository: UserRepository) {
        self.repository = repository
    }
    
    var fetchDone = false
    
    @MainActor
    func getCollection() async throws {
        try await repository.getCollection()
        fetchDone = true
    }
    
}

// MARK: MANGAS LIST PROTOCOL {
extension MyCollectionViewModel: MangasListProtocol {
    
    @MainActor
    func load() async {
        switch section {
        case .pending: items = collection.filter({ !$0.completeCollection }).compactMap(\.manga)
        case .completed: items = collection.filter({ $0.completeCollection }).compactMap(\.manga)
        case .reading: items = collection.filter({ $0.readingVolume != nil }).compactMap(\.manga)
        }
    }
    
}
