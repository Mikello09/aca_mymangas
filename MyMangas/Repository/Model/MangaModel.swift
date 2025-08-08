//
//  MangaModel.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 10/6/25.
//

import Foundation

struct MangaList: Codable {
    var metadata: MangaMetadata
    var items: [Manga]
}

struct Manga: Codable, Identifiable, Hashable {
    let score: Double?
    let synopsis: String?
    let titleEnglish: String?
    let id: Int
    let genres: [MangaGenre]?
    let volumes: Int?
    let title: String?
    let startDate: String?
    let endDate: String?
    let chapters: Int?
    let themes: [MangaTheme]?
    let url: URL?
    let demographics: [MangaDemographic]?
    let authors: [MangaAuthor]?
    let background: String?
    let titleJapanese: String?
    let mainPicture: URL?
    let status: String?
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.score = try container.decodeIfPresent(Double.self, forKey: .score)
        self.synopsis = try container.decodeIfPresent(String.self, forKey: .synopsis)
        self.titleEnglish = try container.decodeIfPresent(String.self, forKey: .titleEnglish)
        self.id = try container.decode(Int.self, forKey: .id)
        self.genres = try container.decodeIfPresent([MangaGenre].self, forKey: .genres)
        self.volumes = try container.decodeIfPresent(Int.self, forKey: .volumes)
        self.title = try container.decodeIfPresent(String.self, forKey: .title)
        self.startDate = try container.decodeIfPresent(String.self, forKey: .startDate)
        self.endDate = try container.decodeIfPresent(String.self, forKey: .endDate)
        self.chapters = try container.decodeIfPresent(Int.self, forKey: .chapters)
        self.themes = try container.decodeIfPresent([MangaTheme].self, forKey: .themes)
        if let urlString = try container.decodeIfPresent(String.self, forKey: .url) {
            self.url = urlString.toURL()
        } else {
            self.url = nil
        }
        self.demographics = try container.decodeIfPresent([MangaDemographic].self, forKey: .demographics)
        self.authors = try container.decodeIfPresent([MangaAuthor].self, forKey: .authors)
        self.background = try container.decodeIfPresent(String.self, forKey: .background)
        self.titleJapanese = try container.decodeIfPresent(String.self, forKey: .titleJapanese)
        if let mainPictureString = try? container.decodeIfPresent(String.self, forKey: .mainPicture) {
            self.mainPicture = mainPictureString.toURL()
        } else {
            self.mainPicture = nil
        }
        self.status = try container.decodeIfPresent(String.self, forKey: .status)
    }
    
    static func == (lhs: Manga, rhs: Manga) -> Bool {
        return lhs.id == rhs.id
    }
    
    public func hash(into hasher: inout Hasher) {
        return hasher.combine(id)
    }
}

struct MangaGenre: Codable, Identifiable {
    let id: UUID
    let genre: String
}

struct MangaTheme: Codable, Identifiable {
    let id: UUID
    let theme: String
}

struct MangaDemographic: Codable, Identifiable {
    let id: UUID
    let demographic: String
}

struct MangaAuthor: Codable, Hashable, Identifiable {
    let id: UUID
    let role: String
    let lastName: String
    let firstName: String
}

struct MangaMetadata: Codable {
    let total: Int
    let page: Int
    let per: Int
}

enum MangaClasification: CaseIterable {
    case author
    case demographic
    case genre
    case theme
}

struct MangaById: Codable {
    var manga: Manga
}
