//
//  URL.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 14/7/25.
//

import Foundation

extension URL {
    private static let baseURL = URL(string: "https://mymanga-acacademy-5607149ebe3d.herokuapp.com/")!
}
// MARK: LIST URLs
extension URL {
    static let allMangas = baseURL.appending(path: "list/mangas")
    static let bestMangas = baseURL.appending(path: "list/bestMangas")
    static let authors = baseURL.appending(path: "list/authors")
    static let demographics = baseURL.appending(path: "list/demographics")
    static let genres = baseURL.appending(path: "list/genres")
    static let themes = baseURL.appending(path: "list/themes")
    static func mangasByAuthor(_ authorID: String) -> URL { baseURL.appending(path: "list/mangaByAuthor/\(authorID)") }
    static func mangasByDemographics(_ demographic: String) -> URL { baseURL.appending(path: "list/mangaByDemographic/\(demographic)") }
    static func mangasByGenre(_ genre: String) -> URL { baseURL.appending(path: "list/mangaByGenre/\(genre)") }
    static func mangasByTheme(_ theme: String) -> URL { baseURL.appending(path: "list/mangaByTheme/\(theme)") }
    
}
// MARK: SEARCH URLs
extension URL {
    static let search = baseURL.appending(path: "search/manga")
}

// MARK: USER URLs
extension URL {
    static let createUser = baseURL.appending(path: "users")
    static let login = baseURL.appending(path: "users/login")
    static let renew = baseURL.appending(path: "users/renew")
    static let collection = baseURL.appending(path: "/collection/manga")
}
