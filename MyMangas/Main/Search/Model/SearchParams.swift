//
//  SearchModel.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 21/7/25.
//

struct SearchParams: Codable {
    var searchTitle: String?
    var searchAuthorFirstName: String?
    var searchAuthorLastName: String?
    var searchGenres: [String]?
    var searchThemes: [String]?
    var searchDemographics: [String]?
    var searchContains = true
}
