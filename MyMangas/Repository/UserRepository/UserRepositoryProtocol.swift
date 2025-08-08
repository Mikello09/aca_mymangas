//
//  UserRepositoryProtocol.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 24/7/25.
//

import Foundation

protocol UserRepositoryProtocol {
    func createUser(email: String, password: String) async throws
    func login(email: String, password: String?) async throws
    func renewToken() async throws
    // MANGAS
    func getCollection() async throws
    func buyManga(_ manga: Manga) async throws
    func buyVolume(newVolume: Int, of manga: Manga) async throws
    func startReading(_ volume: Int, of manga: Manga) async throws
    func deleteMangaFromCollection(_ manga: Manga) async throws
}
