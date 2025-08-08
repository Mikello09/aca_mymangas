//
//  MangaRepositoryProtocol.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 10/6/25.
//
import Foundation

protocol ListMangaRepositoryProtocol: Sendable {
    
    func getMangas(with url: URL, for page: Int) async throws -> MangaList
    
    func getAuthors() async throws -> [MangaAuthor]
    func getDemographics() async throws -> [String]
    func getGenres() async throws -> [String]
    func getThemes() async throws -> [String]
    
    func search(for page: Int, with params: SearchParams) async throws -> MangaList
}


extension ListMangaRepositoryProtocol {
    func loadJSON<T: Decodable>(from data: Data) throws -> T {
        return try JSONDecoder().decode(T.self, from: data)
    }
}
