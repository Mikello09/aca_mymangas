//
//  LibraryViewModel.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 11/6/25.
//

import SwiftUI

@Observable
final class LibraryViewModel {
    
    private let repository: ListMangaRepositoryProtocol
    // MARK: LISTS
    var bestMangas: [Manga] = []
    var mangas: [Manga] = []
    var authors: [MangaAuthor] = []
    var demographics: [String] = []
    var genres: [String] = []
    var themes: [String] = []
    
    init(with repository: ListMangaRepositoryProtocol = ListMangaRepository()) {
        self.repository = repository
    }
    
    @MainActor
    func loadMangas(type: LibrarySection) -> Task<[Manga], Error> {
        let task = Task {
            do {
                let mangasList = try await repository.getMangas(with: type.getUrl(), for: 1)
                mangas = mangasList.items
                return mangas
            } catch {
                throw ListError.mangas(error.localizedDescription)
            }
        }
        return task
    }
    
    @MainActor
    func loadAuthors() -> Task<[MangaAuthor], Error> {
        let task = Task {
            do {
                authors = try await repository.getAuthors()
                return authors
            } catch {
                throw ListError.authors(error.localizedDescription)
            }
        }
        return task
    }
    
    @MainActor
    func loadDemographics() -> Task<[String], Error> {
        let task = Task {
            do {
                demographics = try await repository.getDemographics()
                return demographics
            } catch {
                throw ListError.demographics(error.localizedDescription)
            }
        }
        return task
    }
    
    @MainActor
    func loadGenres() -> Task<[String], Error> {
        let task = Task {
            do {
                genres = try await repository.getGenres()
                return genres
            } catch {
                throw ListError.genres(error.localizedDescription)
            }
        }
        return task
    }
    
    @MainActor
    func loadThemes() -> Task<[String], Error> {
        let task = Task {
            do {
                themes = try await repository.getThemes()
                return themes
            } catch {
                throw ListError.themes(error.localizedDescription)
            }
        }
        return task
    }
}

// MARK: MANGAS LIST
extension LibraryViewModel {
    @MainActor
    func getMangasList() async throws {
        
    }
}
