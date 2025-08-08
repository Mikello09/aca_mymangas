//
//  GeneralError.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 24/7/25.
//

enum GeneralError: Error {
    case noValueInKeychain
    case invalidCredentials
    case noUserFound
    
    var message: String {
        switch self {
        case .noValueInKeychain: return "No value found in keychain"
        case .invalidCredentials: return "Invalid credentials"
        case .noUserFound: return "No user found"
        }
    }
}
