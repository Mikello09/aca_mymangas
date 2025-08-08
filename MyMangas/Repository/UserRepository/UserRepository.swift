//
//  UserRepository.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 24/7/25.
//

import Foundation
import SwiftData
import WidgetKit

let APP_TOKEN = "sLGH38NhEJ0_anlIWwhsz1-LarClEohiAHQqayF0FY"

@ModelActor
actor UserRepository: UserRepositoryProtocol, ServiceProtocol {
    
    var session: URLSession = .shared
    
    let defaults = UserDefaults(suiteName: "group.com.mymangas.www")
    
    func createUser(email: String, password: String) async throws {
        let newUser = User(email: email, password: password)
        try await createData(request: .post(.createUser, headers: ["App-Token": APP_TOKEN], params: newUser))
        UserKeychain.save(password, for: .password)
        try await login(email: email)
        updateWidget(with: newUser)
    }
    
    func login(email: String, password: String? = nil) async throws {
        let password = try password ?? UserKeychain.load(.password)
        let newUser = User(email: email, password: password)
        let credentials = try generateAuthentication(email: email, password: password)
        let token: String = try await getString(request: .post(.login, headers: ["App-Token": APP_TOKEN, "Authorization": credentials], params: newUser))
        UserKeychain.save(token, for: .token)
        modelContext.insert(User(email: email))
        try modelContext.save()
        updateWidget(with: newUser)
    }
    
    func renewToken() async throws {
        let token = try UserKeychain.load(.token)
        do {
            let newToken: String = try await getString(request: .post(.renew, headers: ["Authorization": "Bearer \(token)"]))
            UserKeychain.save(newToken, for: .token)
        } catch {
            if let user = try modelContext.fetch(FetchDescriptor<User>()).first {
                modelContext.delete(user)
                try modelContext.save()
            }
        }
    }
    
}

// MARK: MANGAS
extension UserRepository {
    
    func getCollection() async throws {
        let token = try UserKeychain.load(.token)
        let collection: [MangaCollection] = try await getData(request: .get(.collection, headers: ["Authorization": "Bearer \(token)"]))
        if let user = try modelContext.fetch(FetchDescriptor<User>()).first {
            user.collection = collection
            try modelContext.save()
            updateWidget(with: user)
        }
    }
    
    private func updateCollectionManga(_ collectionRequest: UserMangaCollectionRequest) async throws {
        let token = try UserKeychain.load(.token)
        try await createData(request: .post(.collection, headers: ["Authorization": "Bearer \(token)"], params: collectionRequest))
        if let user = try modelContext.fetch(FetchDescriptor<User>()).first {
            user.collection = user.collection.map({ mg in
                var mangaToUpdate = mg
                if mangaToUpdate.manga.id == collectionRequest.manga {
                    mangaToUpdate = MangaCollection(manga: mg.manga, with: collectionRequest)
                }
                return mangaToUpdate
            })
            try modelContext.save()
            updateWidget(with: user)
        } else {
            throw GeneralError.noUserFound
        }
    }
    
    private func addMangaToCollection(_ manga: Manga) async throws {
        let token = try UserKeychain.load(.token)
        let collectionRequest = UserMangaCollectionRequest(manga: manga.id)
        try await createData(request: .post(.collection, headers: ["Authorization": "Bearer \(token)"], params: collectionRequest))
        if let user = try modelContext.fetch(FetchDescriptor<User>()).first {
            user.collection.append(MangaCollection(manga: manga, with: collectionRequest))
            try modelContext.save()
            updateWidget(with: user)
        }
    }
    
    func buyManga(_ manga: Manga) async throws {
        try await addMangaToCollection(manga)
    }
    
    func buyVolume(newVolume: Int, of manga: Manga) async throws {
        if let user = try modelContext.fetch(FetchDescriptor<User>()).first {
            let volumesOwned = user.collection.first(where: { $0.manga.id == manga.id })?.volumesOwned ?? []
            let readingVolume = user.collection.first(where: { $0.manga.id == manga.id })?.readingVolume
            try await updateCollectionManga(UserMangaCollectionRequest(manga: manga.id,
                                                                       completeCollection: manga.volumes == (volumesOwned + [newVolume]).count,
                                                                       volumesOwned: volumesOwned + [newVolume],
                                                                       readingVolume: readingVolume))
        } else {
            throw GeneralError.noUserFound
        }
        
    }
    
    func startReading(_ volume: Int, of manga: Manga) async throws {
        if let user = try modelContext.fetch(FetchDescriptor<User>()).first {
            let volumesOwned = user.collection.first(where: { $0.manga.id == manga.id })?.volumesOwned ?? []
            try await updateCollectionManga(UserMangaCollectionRequest(manga: manga.id,
                                                                       completeCollection: manga.volumes == volumesOwned.count,
                                                                       volumesOwned: volumesOwned,
                                                                       readingVolume: volume))
        } else {
            throw GeneralError.noUserFound
        }
    }
    
    func deleteMangaFromCollection(_ manga: Manga) async throws {
        let token = try UserKeychain.load(.token)
        try await deleteData(request: .delete(.collection.appending(path: "\(manga.id)"), headers: ["Authorization": "Bearer \(token)"]))
        if let user = try modelContext.fetch(FetchDescriptor<User>()).first {
            user.collection.removeAll(where: { $0.manga.id == manga.id })
            try modelContext.save()
            updateWidget(with: user)
        }
    }
    
    func getManga(by id: String) async throws -> Manga {
        let token = try UserKeychain.load(.token)
        let manga: MangaById = try await getData(request: .get(.collection.appending(path: id), headers: ["Authorization": "Bearer \(token)"]))
        return manga.manga
    }
}

// MARK: WIDGET
extension UserRepository {
    func updateWidget(with user: User) {
        do {
            defaults?.set(try JSONEncoder().encode(user), forKey: "user")
            WidgetCenter.shared.reloadTimelines(ofKind: "MyMangasWidget")
        } catch {
            print("Error saving defaults: \(error)")
        }
    }
}
