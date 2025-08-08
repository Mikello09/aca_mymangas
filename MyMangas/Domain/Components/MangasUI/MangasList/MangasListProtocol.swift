//
//  MangasListProtocol.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 21/7/25.
//
import Foundation

protocol MangasListProtocol {
    
    var items: [Manga] { get set }
    var fetchDone: Bool { get set }
    var errorMessage: String { get set }
    
    @MainActor func load() async
    func shouldAskForMore() -> Bool
}

extension MangasListProtocol {
    func shouldAskForMore() -> Bool { return false }
}
