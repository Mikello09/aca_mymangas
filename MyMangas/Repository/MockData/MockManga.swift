//
//  MockManga.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 15/7/25.
//
import Foundation

var mockManga: Manga {
    let mangaListURL = Bundle.main.url(forResource: "MockListManga", withExtension: "json")!
    return (try! JSONDecoder().decode(MangaList.self, from: Data(contentsOf: mangaListURL))).items.first!
}
