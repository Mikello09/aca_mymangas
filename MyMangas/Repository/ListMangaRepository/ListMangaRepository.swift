//
//  MangaRepository.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 10/6/25.
//

import Foundation

actor ListMangaRepository: ListMangaRepositoryProtocol, ServiceProtocol {
    
    var session: URLSession = .shared
    
    static let preview: ListMangaRepositoryProtocol = PreviewMangaRepository()
    
    let bestURL: URL = URL(string: "https://mymanga-acacademy-5607149ebe3d.herokuapp.com/list/bestMangas")!
    let listURL: URL = URL(string: "https://mymanga-acacademy-5607149ebe3d.herokuapp.com/list/mangas")!
    
    let PAGE_SIZE: Int = 30
    
    func getMangas(with url: URL, for page: Int) async throws -> MangaList {
        try await getData(request: .get(url.appending(queryItems: [URLQueryItem(name: "page", value: "\(page)"), URLQueryItem(name: "per", value: "\(PAGE_SIZE)")])))
    }
    
    func getAuthors() async throws -> [MangaAuthor] {
        try await getData(request: .get(.authors))
    }
    
    func getDemographics() async throws -> [String] {
        try await getData(request: .get(.demographics))
    }
    
    func getGenres() async throws -> [String] {
        try await getData(request: .get(.genres))
    }
    
    func getThemes() async throws -> [String] {
        try await getData(request: .get(.themes))
    }
    
    func search(for page: Int, with params: SearchParams) async throws -> MangaList {
        try await getData(request: .post(.search.appending(queryItems: [URLQueryItem(name: "page", value: "\(page)"), URLQueryItem(name: "per", value: "\(PAGE_SIZE)")]), params: params))
    }
    
    
}
// MARK: MOCK
actor PreviewMangaRepository: ListMangaRepositoryProtocol {
    func getMangas(with url: URL, for page: Int) async throws -> MangaList {
        let mockMangas = Bundle.main.url(forResource: "MockListManga", withExtension: "json")!
        let mockMangasData = try Data(contentsOf: mockMangas)
        return try loadJSON(from: mockMangasData)
    }
    
    func getAuthors() async throws -> [MangaAuthor] {
        let mockAuthorsList = Bundle.main.url(forResource: "MockAuthorsList", withExtension: "json")!
        let mockAuthorsListData = try Data(contentsOf: mockAuthorsList)
        return try loadJSON(from: mockAuthorsListData)
    }
    
    func getDemographics() async throws -> [String] {
        let mockDemographicsList = Bundle.main.url(forResource: "MockDemographicsList", withExtension: "json")!
        let mockDemographicsListData = try Data(contentsOf: mockDemographicsList)
        return try loadJSON(from: mockDemographicsListData)
    }
    
    func getGenres() async throws -> [String] {
        let mockGenresList = Bundle.main.url(forResource: "MockGenreList", withExtension: "json")!
        let mockGenresListData = try Data(contentsOf: mockGenresList)
        return try loadJSON(from: mockGenresListData)
    }
    
    func getThemes() async throws -> [String] {
        let mockThemesList = Bundle.main.url(forResource: "MockThemesList", withExtension: "json")!
        let mockThemesListData = try Data(contentsOf: mockThemesList)
        return try loadJSON(from: mockThemesListData)
    }
    
    func search(for page: Int, with params: SearchParams) async throws -> MangaList {
        let mockSearch = Bundle.main.url(forResource: "MockSearch", withExtension: "json")!
        let mockSearchData = try Data(contentsOf: mockSearch)
        return try loadJSON(from: mockSearchData)
    }
    
}
