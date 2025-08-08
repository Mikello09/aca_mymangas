//
//  MangaDetailViewModel.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 3/8/25.
//

import SwiftUI

@Observable
final class MangaDetailViewModel {
    
    var repository: UserRepository
    init(with repository: UserRepository) {
        self.repository = repository
    }
    
    @MainActor
    func buyManga(_ manga: Manga) async throws {
        try await repository.buyManga(manga)
    }
    
    @MainActor
    func buyVolume(_ volume: Int, of manga: Manga) async throws {
        try await repository.buyVolume(newVolume: volume, of: manga)
    }
    
    @MainActor
    func startReading(_ volume: Int, of manga: Manga) async throws {
        try await repository.startReading(volume, of: manga)
    }
    
    @MainActor
    func deleteMangaFromCollection(_ manga: Manga) async throws {
        try await repository.deleteMangaFromCollection(manga)
    }
}
