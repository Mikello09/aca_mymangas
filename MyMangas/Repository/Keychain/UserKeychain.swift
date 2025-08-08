//
//  UserKeychain.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 24/7/25.
//

import Security
import Foundation

enum UserKeychainData: String {
    case password
    case token
}

final class UserKeychain {
    static func save(_ value: String, for type: UserKeychainData) {
        let data = value.data(using: .utf8)!

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: type.rawValue,
            kSecAttrService as String: "com.ilovepdf.www.MyMangas"
        ]

        let attributesToUpdate: [String: Any] = [
            kSecValueData as String: data
        ]

        let status = SecItemUpdate(query as CFDictionary, attributesToUpdate as CFDictionary)

        if status == errSecItemNotFound {
            // Item doesn't exist, add it
            var newItem = query
            newItem[kSecValueData as String] = data
            SecItemAdd(newItem as CFDictionary, nil)
        } else if status != errSecSuccess {
            print("Failed to update keychain item: \(status)")
        }
    }
    
    static func load(_ type: UserKeychainData) throws -> String {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: type.rawValue,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne,
            kSecAttrService as String: "com.ilovepdf.www.MyMangas"
        ]
            
        var dataTypeRef: AnyObject? = nil
        let status = SecItemCopyMatching(query as CFDictionary, &dataTypeRef)
        
        guard status == errSecSuccess,
              let data = dataTypeRef as? Data,
              let value = String(data: data, encoding: .utf8) else {
            throw(GeneralError.noValueInKeychain)
        }
        return value
    }
}
