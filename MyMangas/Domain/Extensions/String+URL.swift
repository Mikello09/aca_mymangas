//
//  String+URL.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 25/6/25.
//
import Foundation

extension String {
    func toURL() -> URL? {
        let trimmed = self.trimmingCharacters(in: .whitespacesAndNewlines).trimmingCharacters(in: CharacterSet(charactersIn: "\""))
        return URL(string: trimmed)
    }
}
