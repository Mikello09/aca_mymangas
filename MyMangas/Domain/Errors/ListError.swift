//
//  ListingErrors.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 25/6/25.
//

//struct ListError {
//    var type: ListErrorType
//    var message: String
//}

enum ListError: Error {
    case bestMangas(String)
    case mangas(String)
    case authors(String)
    case genres(String)
    case demographics(String)
    case themes(String)
    
    var message: String {
        switch self {
        case .bestMangas(let message): return message
        case .mangas(let message): return message
        case .authors(let message): return message
        case .genres(let message): return message
        case .demographics(let message): return message
        case .themes(let message): return message
        }
    }
}
