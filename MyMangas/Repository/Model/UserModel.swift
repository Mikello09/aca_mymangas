//
//  UserModel.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 24/7/25.
//

import SwiftData
import Foundation

@Model
class User: Codable  {
    var email: String
    var password: String?
    var collection: [MangaCollection] = []
    
    public init(email: String, password: String? = nil, collection: [MangaCollection] = []) {
        self.email = email
        self.password = password
        self.collection = collection
    }
    
    // MARK: - Codable
        enum CodingKeys: String, CodingKey {
            case email
            case password
            case collection
        }

        required convenience init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            let email = try container.decode(String.self, forKey: .email)
            let password = try container.decodeIfPresent(String.self, forKey: .password)
            let collection = (try? container.decodeIfPresent([MangaCollection].self, forKey: .collection)) ?? []
            self.init(email: email, password: password, collection: collection)
        }

        func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(email, forKey: .email)
            try container.encodeIfPresent(password, forKey: .password)
            try container.encodeIfPresent(collection, forKey: .collection)
        }
    
    func hasManga(_ manga: Manga) -> Bool {
        return collection.contains(where: { $0.manga.id == manga.id })
    }
    
    func hasVolume(_ volume: Int, of manga: Manga) -> Bool {
        return collection.contains(where: { $0.manga.id == manga.id && $0.volumesOwned.contains(volume) })
    }
    
    func isReadingVolume(_ volume: Int, of manga: Manga) -> Bool {
        return collection.contains(where: { $0.manga.id == manga.id && $0.readingVolume == volume })
    }
    
    func isCompleteCollection(_ manga: Manga) -> Bool {
        return collection.contains(where: { $0.manga.id == manga.id && $0.completeCollection })
    }
}

struct MangaCollection: Codable, Hashable {

    var volumesOwned: [Int]
    var completeCollection: Bool
    var readingVolume: Int?
    var manga: Manga
    
    init(manga: Manga, with collectionRequest: UserMangaCollectionRequest) {
        self.manga = manga
        self.volumesOwned = collectionRequest.volumesOwned
        self.completeCollection = collectionRequest.completeCollection
        self.readingVolume = collectionRequest.readingVolume
    }
}

struct UserMangaCollectionRequest: Codable {
    var manga: Int
    var completeCollection: Bool = false
    var volumesOwned: [Int] = []
    var readingVolume: Int?
}

// MARK: USER TYPE
enum UserType {
    case new
    case old
}
