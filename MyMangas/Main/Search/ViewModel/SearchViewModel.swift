//
//  SearchViewModel.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 21/7/25.
//
import SwiftUI

@Observable
final class SearchViewModel: MangasListProtocol {
    
    private let repository: ListMangaRepositoryProtocol
    
    var url: URL
    var items: [Manga] = []
    var metadata: MangaMetadata?
    
    var fetchDone: Bool = false
    
    var errorMessage = ""
    
    init(_ url: URL, with repository: ListMangaRepositoryProtocol = ListMangaRepository()) {
        self.url = url
        self.repository = repository
    }
    
    // MARK: SEARCH DATA
    private var params = SearchParams()
    
    
}
// MARK: LOAD
extension SearchViewModel {
    @MainActor
    func load() async {
        do {
            let page = (metadata?.page ?? 0) + 1
            let result = try await repository.search(for: page, with: params)
            metadata = result.metadata
            items.append(contentsOf: result.items)
        } catch {
            errorMessage = error.localizedDescription
        }
        fetchDone = true
    }
    func shouldAskForMore() -> Bool {
        items.count != (metadata?.total ?? -1)
    }
}
// MARK: SEARCH SETTERS
extension SearchViewModel {
    func setSearchParams(title: String = "",
                         authorFirstName: String = "",
                         authorLastName: String = "",
                         genres: [String] = [],
                         demographics: [String] = [],
                         themes: [String] = [])
    {
        refreshSearch()
        params.searchTitle = title.isEmpty ? nil : title
        params.searchAuthorFirstName = authorFirstName.isEmpty ? nil : authorFirstName
        params.searchAuthorLastName = authorLastName.isEmpty ? nil : authorLastName
        params.searchGenres = genres.isEmpty ? nil : genres
        params.searchDemographics = demographics.isEmpty ? nil : demographics
        params.searchThemes = themes.isEmpty ? nil : themes
    }
    
    private func refreshSearch() {
        fetchDone = false
        metadata = nil
        items = []
    }
}
