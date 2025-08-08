//
//  ImageViewModel.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 25/6/25.
//

import SwiftUI

@Observable
final class ImageViewModel {
    var image: UIImage?
    
    @MainActor
    func getImage(for url: URL) async {
        do {
            image = try await ImageRepository.shared.image(for: url)
        } catch {
            print("Error generating image: \(error.localizedDescription)")
        }
    }
    
}
