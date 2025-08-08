//
//  MangasListViewModel.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 14/7/25.
//
import SwiftUI

@Observable
final class MangasListDefaultViewModel: MangasListProtocol {
    
    private let repository: ListMangaRepositoryProtocol
    
    var url: URL
    var items: [Manga] = []
    var metadata: MangaMetadata?
    
    var fetchDone = false
    
    var errorMessage = ""
    
    init(_ url: URL, with repository: ListMangaRepositoryProtocol = ListMangaRepository()) {
        self.url = url
        self.repository = repository
    }
    
    
}
// MARK: LOAD
extension MangasListDefaultViewModel {
    @MainActor
    func load() async {
        do {
            let page = (metadata?.page ?? 0) + 1
            let mangasList = try await repository.getMangas(with: url, for: page)
            metadata = mangasList.metadata
            items.append(contentsOf: mangasList.items)
        } catch {
            errorMessage = error.localizedDescription
        }
        fetchDone = true
    }
    
    func shouldAskForMore() -> Bool {
        items.count != (metadata?.total ?? -1)
    }
}
