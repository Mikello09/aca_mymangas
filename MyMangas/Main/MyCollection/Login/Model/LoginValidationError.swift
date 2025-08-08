//
//  LoginValidationError.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 6/8/25.
//

enum LoginValidationError {
    case email
    case password
    
    var title: String {
        switch self {
        case .email: return "Wrong email format"
        case .password: return "Passwor should be at least 8 characters"
        }
    }
}
